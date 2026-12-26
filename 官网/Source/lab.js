import { $, esc, icon, t, src, tr, btn, save, read } from './common.js'
import { mountPhone } from './scene.js'
import { groups, path } from '../Data/routes.json'
import { screens } from '../Data/screens.json'
import { special, specialIds } from './special.js'
import { widget, widgetIds } from './widgets.js'
import { interactiveModule, moduleIds } from './modules.js'
import { example, exampleIds } from './examples.js'
import { offline, offlineIds } from './offline.js'
const handlers = new Map()
for (const [ids, run] of [
  [specialIds, special],
  [widgetIds, widget],
  [moduleIds, interactiveModule],
  [exampleIds, example],
  [offlineIds, offline],
]) {
  for (const id of ids) {
    if (handlers.has(id)) console.error('Duplicate demo', id)
    handlers.set(id, run)
  }
}
import { activate, cleanup } from './simulate.js'
export const entries = groups.flatMap((g) => g.entries.map((e) => ({ ...e, group: g.title })))
const extra = screens.filter((s) => !entries.some((e) => e.id === s.id))
const all = [...entries, ...extra]
const rootId = 'RootListVC'
let query = '',
  group = -1,
  mounted,
  lastHash = '',
  current,
  selected = [],
  expanded = new Set(),
  offset = 0,
  stack = []
const dialog = $('#lab')
const time = () => new Date().toTimeString().slice(0, 8)
function tick() {
  document.querySelectorAll('.now').forEach((el) => (el.textContent = time()))
}
setInterval(() => {
  if (!document.hidden) tick()
}, 1000)
const demoLink = (e) => `<a href="#lab/${e.id}"><span>${esc(e.title)}</span>${icon('ChevronRight', 16)}</a>`
function homeList(screen, filter = '') {
  const list = screen.querySelector('.ios-list')
  if (filter) {
    list.innerHTML =
      entries
        .filter((e) => (e.title + e.id).toLowerCase().includes(filter.toLowerCase()))
        .map(demoLink)
        .join('') || '<p>' + t('noMatch') + '</p>'
    return
  }
  list.innerHTML = groups
    .map(
      (
        { title, entries },
        i,
      ) => `<section class="ios-group"><button data-group="${i}" aria-expanded="${expanded.has(i)}"><b>${i + 1}</b>
    <div>${esc(title)}（${entries.length}）<small>${entries.length} Demo · ${expanded.has(i) ? '点击收起' : '点击展开'}</small></div>${icon('ChevronRight', 20)}</button>
    ${expanded.has(i) ? entries.map(demoLink).join('') : ''}</section>`,
    )
    .join('')
}
function screenNode() {
  const el = document.createElement('div')
  el.className = 'screen'
  return el
}
export function homeScreen(hero = false) {
  const screen = screenNode()
  screen.innerHTML = `<div class="status"><b>9:41</b><i></i><span>▴▴ ${icon('Wifi', 18)}${icon('BatteryFull', 23)}</span></div>
   <div class="ios-header">${btn('drawer', 'List', '侧栏')}<b>🚖 功能实验室<small>JobsSwiftBaseConfigDemo</small></b>${btn('more', 'Ellipsis', '菜单')}</div>
   <div class="ios-list"></div>
   <a class="ios-clock" href="#lab/RootWorldClockVC">当前时间<strong class="now">${time()}</strong></a>
   <a class="ios-fuse" href="#lab/JobsCountdownLayerDemoVC">按</a><a class="ios-spin" href="#lab/JobsImageRotationDemoVC">↻</a>`
  homeList(screen)
  const clock = screen.querySelector('.ios-clock')
  let drag,
    block = false
  clock.style.touchAction = 'none'
  clock.onpointerdown = (e) => {
    e.stopPropagation()
    const bounds = screen.getBoundingClientRect()
    drag = {
      x: e.clientX,
      y: e.clientY,
      left: clock.offsetLeft,
      top: clock.offsetTop,
      scale: 874 / bounds.height,
    }
    block = false
    clock.setPointerCapture(e.pointerId)
  }
  clock.onpointermove = (e) => {
    if (!drag) return
    const dx = (e.clientX - drag.x) * drag.scale,
      dy = (e.clientY - drag.y) * drag.scale
    if (Math.hypot(dx, dy) > 6) block = true
    if (!block) return
    clock.style.left = Math.max(12, Math.min(276, drag.left + dx)) + 'px'
    clock.style.top = Math.max(105, Math.min(705, drag.top + dy)) + 'px'
  }
  clock.onpointerup = clock.onpointercancel = () => {
    if (block) clock.style.left = clock.offsetLeft < 140 ? '15px' : '273px'
    drag = null
  }
  clock.onclick = (e) => {
    if (block) {
      block = false
      e.preventDefault()
      e.stopPropagation()
    }
  }
  const list = screen.querySelector('.ios-list')
  if (!hero) requestAnimationFrame(() => (list.scrollTop = offset))
  screen.onclick = (e) => {
    const target = e.target.closest('button,a')
    const act = target?.dataset.act
    const popup = screen.querySelector('.ios-pop')
    if (popup && !e.target.matches('input')) popup.remove()
    if (target?.dataset.group != null) {
      const i = +target.dataset.group
      if (hero) {
        expanded = new Set([i])
        offset = list.scrollTop
        location.hash = 'lab'
        return
      }
      if (expanded.has(i)) expanded.delete(i)
      else expanded.add(i)
      homeList(screen)
      list.children[i].scrollIntoView({ block: 'nearest' })
    }
    if (act === 'more' || act === 'drawer') {
      const items =
        act === 'more'
          ? '<button data-act="find">搜索</button><button data-act="expand">' +
            (expanded.size === groups.length ? '全部收缩' : '全部展开') +
            '</button><a href="#lab/RootListSettingsVC">设置</a>'
          : '<a href="#lab/RootRecentDemosVC">最近使用</a><a href="#lab/RootWorldClockVC">世界时钟</a><a href="#lab/MessageListDemoVC">消息</a><a href="#lab/JobsMeCenterVC">我的</a>'
      screen.insertAdjacentHTML('beforeend', `<div class="ios-pop ${act}">${items}</div>`)
    }
    if (act === 'expand') {
      expanded = expanded.size === groups.length ? new Set() : new Set(groups.keys())
      homeList(screen)
      if (hero) location.hash = 'lab'
    }
    if (act === 'find') {
      const input = document.createElement('input')
      input.className = 'ios-pop'
      input.placeholder = '搜索 Demo'
      input.type = 'search'
      input.oninput = () => homeList(screen, input.value)
      input.onblur = () => {
        input.remove()
        if (!input.value) homeList(screen)
      }
      screen.append(input)
      input.focus()
    }
    if (target?.hash?.startsWith('#lab')) offset = list.scrollTop
    if (hero && !target && !e.target.matches('input')) location.hash = 'lab'
  }
  return screen
}

function recent() {
  try {
    return JSON.parse(read('recent', '[]'))
      .map((id) => all.find((e) => e.id === id))
      .filter(Boolean)
  } catch {
    return []
  }
}
function menu() {
  const results = $('#route-results')
  const needle = query.trim().toLowerCase()
  const items = group === -1 ? [...extra, ...entries] : group === -2 ? extra : groups[group].entries
  selected = items.filter((e) =>
    (e.title + ' ' + e.id + ' ' + (e.group || '') + ' ' + (e.modules || []).join(' '))
      .toLowerCase()
      .includes(needle),
  )
  results.innerHTML =
    selected
      .map(
        (e) =>
          `<a href="#lab/${e.id}" class="${e.id === current ? 'active' : ''}">${esc(e.title)}<small>${esc(e.id)}</small></a>`,
      )
      .join('') || '<p>' + t('noMatch') + '</p>'
  const link = results.querySelector('.active')
  if (link) {
    results.scrollTop = link.offsetTop - 65
    results.scrollLeft = link.offsetLeft - 15
  }
  $('#results-total').textContent = selected.length
}
function back() {
  const previous = stack.pop() || rootId
  if (previous === rootId && read('collapse', 'true') === 'true') {
    offset = 0
    expanded.clear()
  }
  switchTo(previous, true)
}
function switchTo(id, replace = false) {
  if (replace) {
    history.replaceState(null, '', '#lab/' + id)
    current = null
    openLab(id)
  } else location.hash = 'lab/' + id
}
function restore() {
  cleanup()
  mounted?.destroy()
  mounted = null
}
function drawScreen(entry, shot) {
  const { id } = entry
  if (id === rootId) return homeScreen()
  const el = screenNode()
  const links = shot?.links || []
  const button = (l, i) =>
    `<${l.action === 'slider' ? 'input type="range" min="0" max="100" value="0"' : 'button'} class="hot" aria-label="${esc(l.label)}" title="${esc(l.label)}" data-hot="${i}" style="left:${100 * l.x}%;top:${100 * l.y}%;width:${100 * l.w}%;height:${100 * l.h}%;">${l.action === 'slider' ? '' : '</button>'}`
  if (id === 'RootRecentDemosVC') {
    el.innerHTML =
      '<h3>最近使用</h3><div class="ios-list">' +
      (recent().map(demoLink).join('') || '<p>暂无记录</p>') +
      '</div>'
  } else if (shot) {
    el.innerHTML = `<img class="shot" src="./${esc(shot.image)}" alt="${esc(entry.title)}" draggable="false">${links.map(button).join('')}`
  } else {
    if (!offlineIds.includes(id)) throw Error('Missing screen ' + id)
  }
  el.insertAdjacentHTML(
    'beforeend',
    `<button data-act="back" class="ios-back" aria-label="${t('back')}">${!shot || id === 'RootRecentDemosVC' ? icon('ChevronLeft', 26) : ''}</button>`,
  )
  activate(el, entry, links, handlers.get(id))
  return el
}
function init() {
  lastHash = read('previous', '#home')
  dialog.innerHTML = `<div class="lab-bar"><h2>${icon('Smartphone', 22)}${t('lab')}</h2><div>
  ${btn('back', 'ArrowLeft', t('back'))}${btn('home', 'Home', t('home'))}${btn('labreset', 'RotateCcw', t('reset'))}${btn('close', 'X', t('close'))}</div></div>
  <div class="lab-content"><div class="route-picker">
    <label class="field">${icon('Search')}<input type="search" id="route-search" value="${esc(query)}" aria-label="${t('search')}" placeholder="${t('search')} Demo"><small id="results-total"></small></label>
    <select id="route-group" aria-label="${t('groups')}"><option value="-1">${t('all')}</option><option value="-2">${tr('导航与二级页面', 'Navigation and subpages')}</option>${groups.map((g, i) => `<option value="${i}">${i + 1}. ${esc(g.title)}</option>`).join('')}</select>
    <div id="route-results"></div></div>
    <div id="device"></div><section id="experience"></section>
  </div>`
  $('#route-search').oninput = (e) => {
    query = e.target.value
    menu()
  }
  $('#route-group').value = group
  $('#route-group').onchange = (e) => {
    group = +e.target.value
    menu()
  }
  dialog.showModal()
  dialog.oncancel = (e) => {
    e.preventDefault()
    exit()
  }
  dialog.onclick = (e) => {
    const act = e.target.closest('[data-act]')?.dataset.act
    if (act === 'back') back()
    if (act === 'home') switchTo(rootId)
    if (act === 'labreset') mounted.reset()
    if (act === 'close' || e.target === dialog) exit()
    if (act === 'prev' || act === 'next') {
      const list = selected.length ? selected : all
      const i = list.findIndex((item) => item.id === current)
      switchTo(list[(i + (act === 'next' ? 1 : -1) + list.length) % list.length].id)
    }
    if (act === 'hints') $('#device').classList.toggle('hints')
  }
}
function exit() {
  history.replaceState(null, '', lastHash.startsWith('#lab') ? '#home' : lastHash)
  closeLab()
  window.dispatchEvent(new Event('scroll'))
}
export function closeLab() {
  if (!dialog.open) return
  restore()
  dialog.close()
  dialog.replaceChildren()
  current = null
  stack = []
}
export function openLab(id) {
  if (!dialog.open) init()
  restore()
  const item = all.find((x) => x.id === id) || extra.find((x) => x.id === rootId)
  const shot = screens.find((s) => s.id === item.id)
  if (current === rootId) offset = $('#device .ios-list')?.scrollTop ?? offset
  if (item.id === rootId && read('collapse', 'true') === 'true' && (current || stack.length)) {
    expanded.clear()
    offset = 0
  }
  if (current && current !== item.id) stack.push(current)
  current = item.id
  if (entries.includes(item))
    save(
      'recent',
      JSON.stringify(
        [
          current,
          ...recent()
            .map((e) => e.id)
            .filter((i) => i !== current),
        ].slice(0, 30),
      ),
    )
  menu()
  $('#device').classList.remove('hints')
  mounted = mountPhone($('#device'), drawScreen(item, shot), true)
  const specific = handlers.has(current)
  const usable = (shot?.links || []).filter(
    (l) => !['open'].includes(l.action) || all.some((x) => x.id === l.id),
  )
  const mode =
    current === rootId || current === 'RootRecentDemosVC'
      ? tr('交互复刻', 'Interactive replica')
      : !shot
        ? tr('网页模拟', 'Web simulation')
        : specific || usable.length
          ? tr('模拟器实屏 · 局部交互', 'Simulator · Interactive areas')
          : tr('模拟器实屏 · 只读', 'Simulator · View only')
  const hint = !shot
    ? tr(
        '此处使用本地示例，不访问相机、外部站点或真实服务。',
        'Offline sample. Camera, external sites and services are not accessed.',
      )
    : current === rootId
      ? tr(
          '点按分组展开列表，试试时钟、右上角搜索和设置。',
          'Open a group, tap the clock or search from the top right.',
        )
      : specific
        ? tr(
            '在屏幕中操作控件。网页模拟不调用设备服务。',
            'Use the screen controls. Device calls are simulated.',
          )
        : usable.map((l) => esc(l.label)).join(' · ')
  $('#experience').innerHTML =
    `<small>${esc(item.group)}</small><h3>${esc(item.title)}</h3><p class="mode">${mode}</p><p>${hint}</p>
    ${(usable.length || specific) && current !== rootId ? btn('hints', 'MousePointerClick', t('details'), tr('显示触控区', 'Touch areas')) : ''}
    <div class="lab-pager">${btn('prev', 'ChevronLeft', t('prev'))}${btn('next', 'ChevronRight', t('next'))}</div>
    ${src(item.path || path, t('source'))}
    <p class="subtle">${tr('实屏取自 iPhone 17 Pro 模拟器。浏览器仅模拟标注的操作。', 'iPhone 17 Pro simulator captures. Only marked actions are simulated.')}</p>`
}
