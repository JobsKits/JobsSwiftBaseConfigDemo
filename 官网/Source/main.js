import { $, $$, read, save, t, icon, esc, external, repo, btn, localize, locales, lang } from './common.js'
import { waves } from './scene.js'
import { initStage, openLab, initLab, entries } from './lab.js'
import { renderArticle, chapters, count, score, refreshCharts } from './guide.js'
import { groups } from '../Data/routes.json'
const dark = matchMedia('(prefers-color-scheme:dark)')
const header = $('#global')
const modes = { day: 'Sun', night: 'Moon', auto: 'Monitor' }
const theme = () => (Object.hasOwn(modes, read('theme')) ? read('theme') : 'auto')
const language = () => (Object.hasOwn(locales, read('language')) ? read('language') : 'auto')
function paint() {
  const mode = theme()
  document.documentElement.dataset.theme = mode === 'auto' ? (dark.matches ? 'night' : 'day') : mode
}
paint()
dark.addEventListener('change', () => {
  paint()
  refreshCharts()
})
waves()
$('#apple').innerHTML = icon('Apple', 17)
const stage = initStage()
const nav = ['home', 'lab', 'pods', 'graph', 'docs', 'review']
const label = (id) => (id === 'pods' ? 'JobsByPods' : t(id))
let current = 'pods', slug, mode
const navGroup = (id) => (nav.includes(id) ? id : 'docs')
function menus() {
  const options = (key, choices, selected, symbol) => `<div class="choose">
    <button aria-label="${t(key)}" title="${t(key)}" aria-expanded="false" aria-controls="${key}" data-pick="${key}">${icon(symbol, 20)}${icon('ChevronDown', 13)}</button>
    <div class="choices" id="${key}" inert>${choices.map(([id, label]) => `<button data-choice="${key}" value="${id}" aria-pressed="${id === selected}">${label}${id === selected ? icon('Check', 16) : ''}</button>`).join('')}</div>
  </div>`
  $('#settings').innerHTML =
    external(repo, icon('Github', 21) + '<span>GitHub</span>', 'gh') +
    '<i></i>' +
    options(
      'theme',
      Object.entries(modes).map(([k, v]) => [k, icon(v) + t(k)]),
      theme(),
      modes[theme()],
    ) +
    options(
      'language',
      [['auto', icon('Globe') + t('auto')], ...Object.entries(locales).map(([k, v]) => [k, v[0]])],
      language(),
      'Languages',
    )
}
function chrome() {
  $('#nav').innerHTML = nav.map((k) => `<a href="#${k}" data-nav="${k}">${label(k)}</a>`).join('')
  $('#lead').textContent = locales[lang][2].replace('{n}', entries.length)
  $('.actions').innerHTML =
    `<a href="#lab" class="primary">${icon('Play', 19)}${t('try')}</a>` +
    external(repo, icon('Github', 20) + t('source') + icon('ArrowUpRight', 16), 'secondary')
  $('#rotate').innerHTML = btn('reset', 'Rotate3d', t('reset'), t('rotate'))
  $('#stats').innerHTML = [
    ['lab', 'Smartphone', entries.length, 'demos'],
    ['pods', 'Box', count, 'pods'],
    ['lab', 'Layers3', groups.length, 'groups'],
    ['review', 'ChartNoAxesColumn', score, 'score'],
  ]
    .map(
      ([id, symbol, n, type]) =>
        `<a href="#${id}"><i>${icon(symbol, 29)}</i><div><strong>${n}${id === 'review' ? '<small> / 100</small>' : ''}</strong><span>${t(type)}</span></div></a>`,
    )
    .join('')
  $('#toc').innerHTML = chapters
    .map(([key, symbol]) => `<a data-section="${key}" href="#${key}">${icon(symbol)}${label(key)}</a>`)
    .join('')
  $('#credits').innerHTML =
    external(repo, 'GitHub ↗') +
    external(repo + '/actions/workflows/website-pages.yml', 'Pages ↗') +
    '<a href="./licenses.txt" target="_blank" rel="noopener">Licenses</a>'
  $('#jump').innerHTML = btn('up', 'ArrowUp', t('home')) + btn('down', 'ArrowDown', t('next'))
  menus()
  initLab()
  update()
}
function dismiss() {
  $$('.choose > button').forEach((el) => el.setAttribute('aria-expanded', 'false'))
  $$('.choices').forEach((el) => (el.inert = true))
}
function changeLang() {
  localize()
  chrome()
  route(false)
}
window.addEventListener('languagechange', () => {
  if (language() === 'auto') changeLang()
})
document.addEventListener('keydown', (e) => {
  const active = $('.choose [aria-expanded="true"]')
  if (e.key === 'Escape' && active) {
    dismiss()
    active.focus()
  }
  if (active && ['ArrowDown', 'ArrowUp'].includes(e.key)) {
    e.preventDefault()
    const items = [...active.nextElementSibling.children]
    const i = items.indexOf(document.activeElement)
    items[(i + (e.key === 'ArrowDown' ? 1 : i < 0 ? 0 : -1) + items.length) % items.length].focus()
  }
})
document.addEventListener('focusin', (e) => {
  if (!e.target.closest('.choose')) dismiss()
})
document.addEventListener('click', (e) => {
  const target = e.target.closest('a,button')
  const open = target?.getAttribute('aria-expanded') === 'true'
  dismiss()
  if (!target || e.defaultPrevented) return
  const { pick, choice, act } = target.dataset
  if (pick && !open) {
    target.setAttribute('aria-expanded', 'true')
    target.nextElementSibling.inert = false
  }
  if (choice) {
    save(choice, target.value)
    if (choice === 'theme') {
      paint()
      menus()
      refreshCharts()
    } else changeLang()
    $(`[data-pick="${choice}"]`).focus({ preventScroll: true })
  }
  if (act === 'reset') stage.reset()
  if (act === 'up') window.scrollTo(0, 0)
  if (act === 'down') window.scrollTo(0, document.body.scrollHeight)
  if (target.getAttribute('href') === location.hash && location.hash) {
    e.preventDefault()
    route()
  }
})
function reveal(item) {
  if (!item) return
  const strip = item.parentElement
  if (strip.scrollWidth > strip.clientWidth)
    strip.scrollLeft = item.offsetLeft - (strip.clientWidth - item.offsetWidth) / 2
}
function update() {
  const atEnd = scrollY + innerHeight >= document.documentElement.scrollHeight - 2
  $('#jump').hidden = document.documentElement.scrollHeight <= innerHeight + 1
  $('[data-act="up"]').disabled = scrollY <= 1
  $('[data-act="down"]').disabled = atEnd
  const lab = $('#lab').getBoundingClientRect()
  const line = header.offsetHeight + 100
  const active = lab.top > line ? 'home' : lab.bottom > line ? 'lab' : navGroup(current)
  if ($('#nav .active')?.dataset.nav !== active) {
    $$('#nav a').forEach((a) => a.classList.toggle('active', a.dataset.nav === active))
    reveal($('#nav .active'))
  }
}
function route(scroll = true) {
  const [key, name, view] = location.hash.slice(1).split('/')
  const reading = key && key !== 'home' && key !== 'lab'
  if (key === 'lab' && name) openLab(name)
  if (reading) {
    current = chapters.some(([id]) => id === key) ? key : key === 'docs' ? 'architecture' : 'pods'
    slug = name
    mode = view
  }
  if (reading || !scroll || !$('#article').children.length) {
    renderArticle(current, slug, mode)
    $$('#toc a').forEach((a) => a.classList.toggle('active', a.dataset.section === current))
    reveal($('#toc .active'))
  }
  if (scroll) {
    if (!key || key === 'home') window.scrollTo(0, 0)
    else $(reading ? '#library' : '#lab').scrollIntoView()
  }
  update()
}
window.addEventListener('hashchange', () => route())
window.addEventListener('scroll', update, { passive: true })
window.addEventListener('resize', update)
chrome()
route()
