import { $, esc, icon, t, src, tr, btn, save, read, goLab } from './common.js'
import { mountPhone } from './scene.js'
import { homeSettings } from './home.js'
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
import { activate } from './simulate.js'
export const entries = groups.flatMap((g) => g.entries.map((e) => ({ ...e, group: g.title })))
const extra = screens.filter((s) => !entries.some((e) => e.id === s.id))
const all = [...entries, ...extra]
const rootId = 'RootListVC'
let query = '',
  group = -1,
  playground,
  current,
  selected = []
const lab = $('#lab')
const time = () => new Date().toTimeString().slice(0, 8)
function tick() {
  document.querySelectorAll('.now').forEach((el) => (el.textContent = time()))
}
setInterval(() => {
  if (!document.hidden) tick()
}, 1000)
const demoLink = (e) => `<a href="#lab/${e.id}"><span>${esc(e.title)}</span>${icon('ChevronRight', 16)}</a>`
function matchesDemo(entry, title, needle) {
  if ([entry.title, entry.id].some((s) => s.toLowerCase().includes(needle))) return true
  // Swift 的数据库副标题未写入路由表。
  if (title !== '数据库') return false
  const native = ['JobsCoreDataDemoVC', 'JobsMobileDBDemoVC'].includes(entry.id)
  return (native ? '原生数据库' : '第三方数据库').includes(needle)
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
export function initLab() {
  const device = $('#device')
  lab.innerHTML = `<div class="lab-bar"><h2 id="lab-title">${icon('Smartphone', 22)}${t('lab')}</h2><div>
  ${btn('back', 'ArrowLeft', t('back'))}${btn('home', 'Home', t('home'))}${btn('labreset', 'RotateCcw', t('reset'))}</div></div>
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
  if (device) {
    $('#device').replaceWith(device)
    device.setAttribute('aria-label', t('rotate'))
    menu()
    describe(all.find((item) => item.id === current))
  } else {
    playground = phoneSession($('#device'), true)
    openLab(rootId)
  }
  lab.onclick = (e) => {
    const act = e.target.closest('[data-act]')?.dataset.act
    if (act === 'back') playground.back()
    if (act === 'home') goLab(rootId)
    if (act === 'labreset') playground.reset()
    if (act === 'prev' || act === 'next') {
      const list = selected.length ? selected : all
      const i = list.findIndex((item) => item.id === current)
      goLab(list[(i + (act === 'next' ? 1 : -1) + list.length) % list.length].id)
    }
    if (act === 'hints') $('#device').classList.toggle('hints')
  }
}
// Keep navigation history, live controls and teardown local to the phone being operated.
function phoneSession(root, expanded) {
  const directory = { expanded: new Set(), offset: 0 }
  let active, search, mounted, dispose, returningFromDemo = false, stack = []
  function homeList(screen) {
    const list = screen.querySelector('.ios-list')
    const needle = search?.value.trim().toLowerCase()
    const { expanded } = search || directory
    list.innerHTML = groups.map(({ title, entries }, i) => {
      if (needle && !title.toLowerCase().includes(needle))
        entries = entries.filter((entry) => matchesDemo(entry, title, needle))
      if (!entries.length) return ''
      const open = expanded.has(i)
      return `<section class="ios-group"><button data-group="${i}" aria-expanded="${open}"><b>${i + 1}</b>
        <div>${esc(title)}（${entries.length}）<small>${entries.length} Demo · ${open ? '点击收起' : '点击展开'}</small></div>${icon('ChevronRight', 20)}</button>
        ${open ? entries.map(demoLink).join('') : ''}</section>`
    }).join('') || '<p>' + t('noMatch') + '</p>'
  }
  function renderHome(screen) {
    closeMenu(screen)
    screen.querySelector('.ios-search').hidden = !search
    const input = screen.querySelector('.ios-search input')
    const value = search?.value || ''
    if (input.value !== value) input.value = value
    homeList(screen)
    screen.querySelector('.ios-list').scrollTop = (search || directory).offset
  }
  function closeMenu(screen) {
    const popup = screen.querySelector('.ios-pop')
    if (!popup) return false
    popup.remove()
    screen.querySelector('[data-act="more"]').setAttribute('aria-expanded', 'false')
    return true
  }
  function dismissHome(screen) {
    if (!closeMenu(screen)) {
      if (!search) return false
      search = null
      renderHome(screen)
    }
    screen.querySelector('[data-act="more"]').focus({ preventScroll: true })
    return true
  }
  function screenNode() {
    const el = document.createElement('div')
    el.className = 'screen'
    return el
  }
  function homeScreen() {
    const screen = screenNode()
    screen.innerHTML = `<div class="status"><b>9:41</b><i></i><span>▴▴ ${icon('Wifi', 18)}${icon('BatteryFull', 23)}</span></div>
     <div class="ios-surface"><div class="ios-header">${btn('drawer', 'List', '侧栏')}<b>🚖 功能实验室<small>JobsSwiftBaseConfigDemo</small></b>${btn('more', 'Ellipsis', '菜单')}</div>
     <div class="ios-search" hidden><input type="search" placeholder="搜索 Demo" aria-label="搜索 Demo"><button data-act="cancel-search">取消</button></div>
     <div class="ios-list"></div>
     <button class="ios-clock" aria-label="当前时间，拖动移动，点按打开世界时钟">当前时间<strong class="now">${time()}</strong></button>
     <a class="ios-fuse" href="#lab/JobsCountdownLayerDemoVC">按</a><a class="ios-spin" href="#lab/JobsImageRotationDemoVC">↻</a></div>`
    const list = screen.querySelector('.ios-list')
    const input = screen.querySelector('.ios-search input')
    const more = screen.querySelector('[data-act="more"]')
    more.setAttribute('aria-expanded', 'false')
    renderHome(screen)
    // 手机接入 CSS3D 场景后才有可恢复的滚动范围。
    const offset = (search || directory).offset
    if (offset) requestAnimationFrame(() => (list.scrollTop = offset))
    function applyFold() {
      returningFromDemo = false
      const state = search || directory
      state.offset = list.scrollTop
      renderHome(screen)
    }
    input.oninput = () => {
      search.value = input.value
      search.expanded = new Set(input.value.trim() ? groups.keys() : [0])
      search.offset = 0
      renderHome(screen)
    }
    screen.onkeydown = (e) => {
      if (e.key === 'Escape' && !e.isComposing && dismissHome(screen)) e.preventDefault()
    }
    screen.onclick = (e) => {
      const target = e.target.closest('button,a')
      const act = target?.dataset.act
      const popup = screen.querySelector('.ios-pop')
      if (popup) {
        const inside = popup.contains(e.target)
        dismissHome(screen)
        if (!inside) {
          e.preventDefault()
          return
        }
      }
      if (target?.dataset.group != null) {
        const i = +target.dataset.group
        const { expanded } = search || directory
        if (expanded.has(i)) expanded.delete(i)
        else expanded.add(i)
        applyFold()
        if (!e.detail) list.querySelector(`[data-group="${i}"]`).focus({ preventScroll: true })
      }
      if (act === 'more') {
        const items = '<button data-act="find">搜索</button><button data-act="expand">' +
          (directory.expanded.size ? '全部收缩' : '全部展开') +
          '</button><a href="#lab/RootListSettingsVC">设置</a>'
        // 与滚动列表共享变换层，避免 CSS3D 投影下点击穿透菜单。
        list.parentElement.insertAdjacentHTML('beforeend', `<div class="ios-pop">${items}</div>`)
        more.setAttribute('aria-expanded', 'true')
        screen.querySelector('.ios-pop button').focus({ preventScroll: true })
      }
      if (act === 'expand') {
        directory.expanded = directory.expanded.size ? new Set() : new Set(groups.keys())
        applyFold()
      }
      if (act === 'find') {
        directory.offset = list.scrollTop
        search = { value: '', expanded: new Set([0]), offset: 0 }
        renderHome(screen)
        input.focus({ preventScroll: true })
      }
      if (act === 'cancel-search') dismissHome(screen)
    }
    return screen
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
    if (id === 'RootListSettingsVC') homeSettings(el)
    dispose = activate(el, entry, links, handlers.get(id))
    return el
  }
  function show(id, returning = false) {
    const item = all.find((x) => x.id === id) || extra.find((x) => x.id === rootId)
    if (active === item.id) return
    if (active === rootId) {
      const state = search || directory
      state.offset = root.querySelector('.ios-list').scrollTop
      returningFromDemo = entries.includes(item)
    }
    dispose?.()
    dispose = null
    if (item.id === rootId) {
      if (returningFromDemo && !search && read('collapse', 'true') === 'true') {
        directory.expanded.clear()
        if (read('returnToTop', 'true') === 'true') directory.offset = 0
      }
      returningFromDemo = false
      stack = []
    } else if (!returning && active) stack.push(active)
    active = item.id
    root.dataset.demo = active
    if (entries.includes(item))
      save(
        'recent',
        JSON.stringify(
          [
            active,
            ...recent()
              .map((e) => e.id)
              .filter((i) => i !== active),
          ].slice(0, 30),
        ),
      )
    const next = drawScreen(item, screens.find((s) => s.id === active))
    if (mounted) mounted.show(next)
    else mounted = mountPhone(root, next, expanded)
    if (expanded) {
      current = active
      lab.dataset.demo = current
      root.classList.remove('hints')
      menu()
      describe(item)
    }
  }
  function back() {
    if (active === rootId && dismissHome(root.querySelector('.screen'))) return
    const id = stack.pop() || rootId
    if (expanded) history.replaceState(null, '', '#lab/' + id)
    show(id, true)
  }
  return { show, back, reset: () => mounted.reset() }
}

export function initStage() {
  const root = $('#stage')
  const phone = phoneSession(root, false)
  root.addEventListener('demo', (event) => phone.show(event.detail))
  root.addEventListener('click', (event) => {
    if (event.defaultPrevented) return
    const link = event.target.closest('a[href^="#lab/"]')
    if (link) {
      event.preventDefault()
      phone.show(link.hash.slice(5))
    } else if (event.target.closest('[data-act="back"]')) phone.back()
  })
  phone.show(rootId)
  return phone
}

export function openLab(id) {
  playground.show(id)
}

function describe(item) {
  const shot = screens.find((s) => s.id === item.id)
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
          '点左上角或从左缘右滑打开抽屉。拖动浮钟可贴边，轻点查看世界时钟，长按隐藏。',
          'Tap the top left or swipe from the left edge. Drag the clock to dock, tap for world time or hold to hide.',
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
