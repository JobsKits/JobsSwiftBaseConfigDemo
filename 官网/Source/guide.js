import { chapters as english } from '../Data/engineering.en.json'
import { $, $$, btn, icon, t, tr, zh, src, esc, copy } from './common.js'
import { pods as records, rubric } from '../Data/pods.json'
import { catalog } from './catalog.js'
import { groups } from '../Data/routes.json'
import { chapters as articles } from '../Data/engineering.json'
import { graph, showGraph } from './graph.js'
import { charts, refreshCharts, figure } from './charts.js'
export { refreshCharts }
const pods = catalog(records, graph)
export const count = pods.filter((x) => !x.external).length
const components = Math.round((pods.reduce((sum, p) => sum + p.score, 0) / count) * 0.25)
const criteria = [
  [
    'pods',
    components,
    25,
    '取自研组件静态评分的平均值，按 25% 折算并四舍五入。',
    'Mean of the custom Pod scores, scaled to 25 and rounded.',
  ],
  [
    'architecture',
    18,
    20,
    'App、Widget、共享层和本地包边界清楚。动态 Podspec 表达式需要人工复核，跨端集成增加配置成本。',
    'Separate App, Widget and shared targets. Dynamic podspec expressions require review and cross-platform setup adds work.',
  ],
  [
    'lab',
    19,
    20,
    '19 组示例覆盖原生控件、存储、网络、传感器和混合开发。Unity 仅真机可用。',
    '19 groups span UIKit, storage, networking, sensors and hybrid integration. Unity needs a physical device.',
  ],
  [
    'tests',
    16,
    20,
    '已有组件稳定性测试、宿主测试与 UI 巡检。部分历史巡检路径已改变，仍需核验真机能力。',
    'Component, host and UI tests exist. Some route paths have changed. Device capabilities still need physical testing.',
  ],
  [
    'workflow',
    13,
    15,
    '依赖声明与安装钩子分离，CI 有构建产物。完整流程依赖多个 SDK 和外部资源。',
    'Separate dependency declarations and hooks, plus CI artifacts. The full workflow depends on several SDKs and external resources.',
  ],
]
export const score = criteria.reduce((sum, a) => sum + a[1], 0)
export const chapters = [
  ['pods', 'Box'],
  ['graph', 'Network'],
  ['architecture', 'Layers'],
  ['podfile', 'FileCode2'],
  ['workflow', 'Workflow'],
  ['scripts', 'Terminal'],
  ['build', 'Boxes'],
  ['tests', 'TestTubeDiagonal'],
  ['git', 'GitBranch'],
  ['review', 'ChartNoAxesColumn'],
]
let keyword = '',
  category = '',
  sort = 'name',
  scripts = '',
  selected = 'JobsSwiftDSL'
const local = (p) => (zh() ? p : p.en)
const codeBlock = (code, lang = '') =>
  `<div class="snippet"><div>${lang}${btn('copy', 'Copy', t('copy'))}</div><pre><code>${esc(code)}</code></pre></div>`
const field = (name, value, hint) =>
  `<label class="field">${icon('Search', 17)}<input type="search" id="${name}" aria-label="${hint}" placeholder="${hint}" value="${esc(value)}"></label>`
function head(title, intro) {
  return `<h2>${esc(title)}</h2><p class="deck">${esc(intro)}</p>`
}
function meter(name, n, max, desc = '') {
  return `<div class="meter"><b>${esc(name)}</b><span>${n} / ${max}</span><progress value="${n}" max="${max}"></progress>${desc ? '<p>' + esc(desc) + '</p>' : ''}</div>`
}
function review() {
  return (
    head(
      t('review'),
      tr(
        '基于工程结构、示例入口、测试记录和接入成本的人工评估。分数代表当前样本的工程复用价值，不代表线上稳定性或测试通过率。',
        'An editorial assessment of reuse based on source, integrations and recorded checks. This score does not measure production stability.',
      ),
    ) +
    `<div class="score-line"><strong>${score}</strong><span>/ 100</span></div>` +
    criteria
      .map(([id, n, max, cn, en]) => `<a href="#${id}">${meter(t(id), n, max, tr(cn, en))}</a>`)
      .join('') +
    `<p class="note">${tr('优先改进项包括刷新巡检源码映射、核对动态 Podspec 声明、补充 Unity 和硬件真机回归记录。', 'Priorities include refreshing route paths, checking dynamic podspecs and documenting device checks.')}</p>`
  )
}
function directory() {
  const items = pods.filter(
    (p) =>
      (!category || p.category === category) &&
      [p.name, p.summary, p.en.summary, p.category, p.en.category, ...p.features]
        .join(' ')
        .toLowerCase()
        .includes(keyword.trim().toLowerCase()),
  )
  if (sort === 'score') items.sort((a, b) => (b.score ?? -1) - (a.score ?? -1))
  $('#matches').textContent = items.length + ' / ' + pods.length
  $('#podlist').innerHTML = items.length
    ? items
        .map(
          (p) =>
            `<a class="${selected === p.name ? 'active' : ''}" href="#pods/${p.name}"><span>${esc(p.name)}</span><b>${p.score ?? '—'}</b></a>`,
        )
        .join('')
    : `<p>${t('noMatch')}</p>`
  if (!items.some((p) => p.name === selected)) selected = items[0]?.name
  podInfo()
}
function podInfo() {
  const p = pods.find((item) => item.name === selected)
  $$('#podlist a').forEach((a) => a.classList.toggle('active', a.hash === '#pods/' + selected))
  if (!p) {
    $('#podinfo').innerHTML = btn('clearPods', 'RotateCcw', t('reset'), t('reset'))
    return
  }
  const view = local(p)
  const related = groups
    .flatMap((g) => g.entries)
    .filter((e) => e.modules?.includes(p.module))
    .slice(0, 4)
  $('#podinfo').innerHTML =
    `<div class="pod-main"><div><small>${esc(view.category)} · v${esc(p.version)} · iOS ${esc(p.ios)}+</small>
    <h3>${esc(p.name)}</h3></div>${p.score !== null ? '<div class="badge">' + p.score + '<small> / 100</small></div>' : ''}</div>
    <p>${esc(view.summary)}</p><ul>${view.features.map((line) => '<li>' + esc(line) + '</li>').join('')}</ul>
    <h4>${tr('接入方式', 'Integration')}</h4><p>${esc(view.usage)}</p>
    ${codeBlock(p.code, 'Podfile.deps')}${p.module ? codeBlock('import ' + p.module, 'Swift') : ''}
    <div class="links">${src(p.folder, tr('组件目录', 'Directory'), true)}${src(p.spec, 'Podspec')}${src(p.example, tr('使用示例', 'Example'))}</div>
    <h4>${tr('直接依赖', 'Dependencies')} · ${p.dependencies.length}</h4>
    <div class="links">${p.dependencies.map((n) => `<a href="#graph/${n}">${esc(n)}</a>`).join('')}<a href="#graph/${p.name}">${t('graph')} →</a></div>
    ${related.length ? `<h4>${t('lab')}</h4><div class="links">${related.map((e) => `<a href="#lab/${e.id}">${esc(e.title)}</a>`).join('')}</div>` : ''}
    ${
      p.external
        ? '<p class="note">' +
          tr('第三方手工托管，不计入自研评分。', 'Vendored third-party library, excluded from scoring.') +
          '</p>'
        : `<h4>${t('score')} · ${p.score} / 100</h4>
    <p>${p.evidence.hostImports} ${tr('份宿主文件直接导入', 'host imports')} · ${p.tests} ${tr('个测试方法声明', 'test methods')}</p>
    <details><summary>${tr('查看评分依据', 'Scoring method')}</summary>
    ${rubric.map((r) => meter(local(r).name, p.breakdown[r.name], r.max, local(r).rule)).join('')}</details>`
    }`
}
function showPods(root, slug) {
  if (slug && pods.some((p) => p.name === slug)) {
    if (!$('[href="#pods/' + slug + '"]')) {
      keyword = ''
      category = ''
    }
    selected = slug
  }
  const old = $('#podlist')?.scrollTop
  root.innerHTML =
    head(
      'JobsByPods',
      tr(
        '按功能查找 ' +
          count +
          ' 个自研组件和两个手工托管的第三方库。评分依据为源码和依赖声明，测试数量按方法声明统计。',
        'Explore ' +
          count +
          ' custom Pods and two vendored libraries. Scores use source evidence. Test counts refer to method declarations.',
      ),
    ) +
    `<div class="catalog"><section class="podmenu">${field('podquery', keyword, tr('搜索组件或功能', 'Search components'))}
   <div class="filters"><select id="cat" aria-label="${t('groups')}"><option value="">${t('all')}</option>${[...new Map(pods.map((p) => [p.category, local(p).category]))].map(([v, label]) => `<option value="${esc(v)}">${esc(label)}</option>`).join('')}</select>
   <button id="sort"></button><small id="matches"></small></div><div id="podlist"></div></section><div id="podinfo"></div></div>`
  $('#podquery').oninput = (e) => {
    keyword = e.target.value
    directory()
  }
  $('#cat').value = category
  $('#cat').onchange = (e) => {
    category = e.target.value
    directory()
  }
  const sortText = () => ($('#sort').textContent = sort === 'name' ? 'A–Z' : tr('分数 ↓', 'Score ↓'))
  $('#sort').onclick = () => {
    sort = sort === 'name' ? 'score' : 'name'
    sortText()
    directory()
  }
  sortText()
  directory()
  const list = $('#podlist')
  const active = $('#podlist a.active')
  if (old) list.scrollTop = old
  if (
    active &&
    (active.offsetTop < list.scrollTop ||
      active.offsetTop + active.offsetHeight > list.scrollTop + list.clientHeight)
  )
    list.scrollTop = active.offsetTop
}
function section(data, index) {
  return `<section class="topic"><h3>${esc(data.title)}</h3><p>${esc(data.text)}</p>
    ${data.code ? codeBlock(data.code) : ''}${data.diagram ? figure(data.diagram, index) : ''}
    ${data.items?.length ? `<div class="records">${data.items.map((i) => `<div class="record"><b>${esc(i.name)}</b><div>${esc(i.detail)}${i.path ? '<br>' + src(i.path) : ''}</div></div>`).join('')}</div>` : ''}</section>`
}
function engineering(root, id, slug) {
  const data = (zh() ? articles : english).find((d) => d.id === id)
  if (!data) return
  let list = data.sections
  let lead = head(t(id), data.intro)
  if (id === 'workflow') {
    const quick = slug === 'quick'
    lead += `<div class="tabs" role="tablist">${['full', 'quick'].map((type, i) => `<a role="tab" aria-selected="${quick === !!i}" href="#workflow/${type}">${t(type)}</a>`).join('')}</div>`
    list = [list[Number(quick)], ...list.slice(2)]
  }
  if (id === 'scripts')
    lead +=
      field('scriptquery', scripts, tr('搜索文件名、路径或职责', 'Search files and paths')) +
      '<p id="scriptcount"></p>'
  root.innerHTML = lead + list.map(section).join('')
  if (id === 'scripts') {
    const filter = () => {
      let n = 0
      for (const section of $$('.topic')) {
        const rows = Array.from(section.querySelectorAll('.record'))
        for (const row of rows) {
          row.hidden = !row.textContent.toLowerCase().includes(scripts.trim().toLowerCase())
          if (!row.hidden) n++
        }
        section.hidden = !!rows.length && rows.every((r) => r.hidden)
      }
      $('#scriptcount').textContent = n ? n + ' / ' + $$('.record').length : t('noMatch')
    }
    $('#scriptquery').oninput = (e) => {
      scripts = e.target.value
      filter()
    }
    filter()
  }
  charts()
}
export function renderArticle(id, slug, mode) {
  const root = $('#article')
  for (const chart of $$('.chart')) chart.cleanup?.()
  if (id === 'pods') showPods(root, slug)
  else if (id === 'graph') showGraph(root, slug, mode)
  else if (id === 'review') root.innerHTML = review()
  else engineering(root, id, slug)
}
document.addEventListener('click', (e) => {
  const button = e.target.closest('[data-act]')
  if (button?.dataset.act === 'copy') copy(button.closest('.snippet').querySelector('code').textContent)
  if (button?.dataset.act === 'clearPods') {
    keyword = ''
    category = ''
    showPods($('#article'))
  }
})
