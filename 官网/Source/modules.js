import { icon, read, save, goLab } from './common.js'
import './modules.css'

const demos = {
  JobsMicroApplicationDemoVC: bridge,
  JobsMultiSessionDemoVC: sessions,
  JobsMPaaSDemoVC: platform,
  JobsPWADemoVC: offline,
  JobsAppDoorDemoVC: door,
  JobsMobileDBDemoVC: database,
  JobsSwiftSearcherDemoVC: searcher,
  JobsInteractiveLabelDemoVC: labels,
  UILabelScrollingDemoVC: scrolling,
  JobsLabelBehaviorDemoVC: behaviors,
  FSPopoverDemoVC: popovers,
  PicLoadDemoVC: pics,
  BRPickerDemoVC: picker,
  GKPhotoBrowserByUIKitDemoVC: moments,
  GKPhotoBrowserByTextureSwiftSupportDemoVC: moments,
  ComponentKitLikeKitchenSinkVC: kitchen,
  LunarDemoVC: lunar,
  XLSXDemoVC: documentSamples,
  PDFDemoVC: documentSamples,
  PromiseKitDemoVC: promises,
  LottieDemoVC: lottie,
  SkeletonViewDemoVC: skeleton,
  SwiftEntryKitDemoVC: entries,
  LiveChatDemoVC: liveChat,
  FlutterDemoVC: flutter,
  BMPlayerDemoVC: player,
}
export const moduleIds = Object.keys(demos)

const fixtureKey = 'lab.modules.'
const motion = () => !matchMedia('(prefers-reduced-motion:reduce)').matches
const load = (key, initial) => {
  try {
    return JSON.parse(read(fixtureKey + key, 'null')) ?? initial
  } catch {
    return initial
  }
}
const store = (key, value) => save(fixtureKey + key, JSON.stringify(value))

// Keep the original 402 × 874 point coordinate space, including in scrollable lessons.
export function interactiveModule(root, id) {
  if (!Object.hasOwn(demos, id)) return () => {}
  root.querySelectorAll('.hot').forEach((el) => el.remove())
  const layer = document.createElement('div')
  layer.className = 'jm-module'
  root.append(layer)
  let canvas = layer
  const cleanups = []
  function create(tag, parent, cls = '', text = '') {
    const el = document.createElement(tag)
    el.className = cls
    el.textContent = text
    if (tag === 'button') el.type = 'button'
    parent.append(el)
    return el
  }
  function box(tag, x, y, w, h, cls = '', text = '', parent = canvas) {
    const el = create(tag, parent, 'jm-box ' + cls, text)
    Object.assign(el.style, { left: x + 'px', top: y + 'px', width: w + 'px', height: h + 'px' })
    return el
  }
  function hit(x, y, w, h, label, fn) {
    const el = box('button', x, y, w, h, 'jm-hit')
    el.setAttribute('aria-label', label)
    el.onclick = fn
    return el
  }
  function rows(y, labels, callbacks) {
    return labels.map((label, i) => hit(16, y + i * 54, 370, 44, label, callbacks[i]))
  }
  function field(x, y, w, h, label, placeholder, cls = '') {
    const el = box('input', x, y, w, h, 'jm-field ' + cls)
    el.setAttribute('aria-label', label)
    el.placeholder = placeholder
    el.autocomplete = 'off'
    el.spellcheck = false
    el.maxLength = 140
    return el
  }
  function scroll(height, background = '#fff') {
    const viewport = box('div', 0, 100, 402, 774, 'jm-viewport')
    viewport.style.background = background
    canvas = box('div', 0, -100, 402, height, 'jm-canvas', '', viewport)
    const shot = root.querySelector('.shot')?.cloneNode()
    if (shot) {
      shot.alt = ''
      shot.className = 'jm-backdrop'
      canvas.append(shot)
    }
    return viewport
  }
  function alert(title, message, confirm, verb = '确定') {
    layer.querySelector('.jm-modal')?.remove()
    const modal = box('div', 0, 0, 402, 874, 'jm-modal', '', layer)
    modal.role = 'alertdialog'
    const pane = create('div', modal, 'jm-alert')
    create('b', pane, '', title)
    create('div', pane, '', message)
    if (confirm) create('button', pane, '', '取消').onclick = () => modal.remove()
    const accept = create('button', pane, confirm ? 'jm-red' : '', verb)
    accept.onclick = () => {
      modal.remove()
      confirm?.()
    }
    accept.focus({ preventScroll: true })
  }
  function log(y, h, parent = canvas) {
    const out = box('output', 16, y, 370, h, 'jm-log', '', parent)
    out.role = 'status'
    const lines = []
    return (message) => {
      lines.unshift(message)
      lines.length = Math.min(lines.length, 12)
      out.textContent = lines.join('\n\n')
      out.scrollTop = 0
    }
  }
  const teardown = (fn) => cleanups.push(fn)
  function later(fn, ms) {
    const timer = setTimeout(fn, ms)
    teardown(() => clearTimeout(timer))
    return timer
  }
  function toast(text) {
    layer.querySelector('.jm-toast')?.remove()
    const out = box('output', 34, 635, 334, 66, 'jm-toast', text, layer)
    later(() => out.remove(), 2200)
  }
  function sheet(title, height = 440) {
    const overlay = box('div', 0, 0, 402, 874, 'jm-overlay', '', layer)
    const panel = box('div', 0, 874 - height, 402, height, 'jm-sheet', '', overlay)
    const nav = create('div', panel, 'jm-heading')
    create('b', nav, '', title)
    create('button', nav, '', '关闭').onclick = () => overlay.remove()
    overlay.onclick = (e) => {
      if (e.target === overlay) overlay.remove()
    }
    if (motion())
      panel.animate([{ transform: 'translateY(100%)' }, { transform: 'translateY(0)' }], {
        duration: 270,
        easing: 'ease-out',
      })
    return { panel, overlay, nav }
  }
  demos[id]({
    id,
    root,
    layer,
    create,
    box,
    hit,
    rows,
    field,
    scroll,
    alert,
    log,
    teardown,
    later,
    toast,
    sheet,
  })
  return () => {
    cleanups.forEach((fn) => fn())
    layer.getAnimations({ subtree: true }).forEach((anim) => anim.cancel())
    layer.remove()
  }
}

function bridge({ box, hit, rows, field, scroll, log }) {
  const viewport = scroll(1156)
  const panel = box('div', 16, 683, 370, 222, 'jm-web')
  panel.innerHTML = '<b>教学微应用 · v2</b><p>网页渲染 UI，Swift 提供白名单能力。</p>'
  const draft = field(32, 778, 219, 46, '微应用草稿', '输入 1–140 字')
  draft.value = '来自微应用的草稿'
  const status = box('output', 32, 835, 337, 62, 'jm-result')
  const record = log(915, 180)
  const receive = (message, saved = false) => {
    status.textContent = message
    record(message)
    viewport.scrollTop = saved ? 275 : 124
  }
  function submit() {
    const value = draft.value.trim()
    if (!value || [...value].length > 140) return invalid()
    panel.dataset.draft = value
    receive('Bridge 成功：草稿已写入 microapp 命名空间。', true)
  }
  const invalid = () => receive('已拒绝：草稿必须为 1–140 字文本。')
  const saveDraft = hit(263, 778, 91, 46, '保存草稿', submit)
  saveDraft.textContent = '保存草稿'
  saveDraft.classList.add('jm-outlined')
  draft.onkeydown = (e) => {
    if (e.key === 'Enter' && !e.isComposing) submit()
  }
  rows(
    467,
    ['读取宿主信息', '测试拒绝：越权读取通讯录', '提交错误草稿参数', '重新加载业务包'],
    [
      () => receive('Bridge 成功：Swift 宿主 / 教学微应用 v1 / iOS 网页模拟'),
      () => receive('已拒绝 Bridge：exportContacts 不在能力白名单。'),
      invalid,
      () => {
        draft.value = panel.dataset.draft ?? '来自微应用的草稿'
        receive('微应用加载完成，已启用本地包来源校验。')
      },
    ],
  )
  status.textContent = '等待宿主调用'
  record('本地模拟 · 允许 getHostInfo / saveDraft 两项能力。')
}

function sessions({ box, rows, scroll, log }) {
  scroll(1036)
  let current = 'A'
  const web = {}
  const counters = { A: load('count.A', 0), B: load('count.B', 0) }
  const status = box('output', 15, 180, 372, 70, 'jm-counter')
  const panel = box('div', 16, 579, 370, 220, 'jm-web')
  const record = log(809, 170)
  function render(action) {
    status.textContent = action + '\n账户：' + current + '\n原生计数：' + counters[current]
    const message = current in web ? '账号 ' + current + ' 的 Web 草稿计数：' + web[current] : '暂无 Web 草稿'
    panel.innerHTML =
      '<b>当前账号 ' +
      current +
      '</b><p>每个账号使用自己的 WKWebsiteDataStore。请通过原生按钮写入或读取。</p><p></p>'
    panel.lastChild.textContent = message
    record(status.textContent + '\n' + message)
  }
  function change(delta) {
    const n = counters[current] + delta
    if (!Number.isSafeInteger(n)) return render('计数已到达边界。')
    counters[current] = web[current] = n
    store('count.' + current, n)
    render(delta > 0 ? '已写入 +1' : '已写入 −1')
  }
  rows(
    255,
    [
      '切换到账户 A',
      '切换到账户 B',
      '写入当前账户 +1',
      '写入当前账户 −1',
      '读取当前账户',
      '退出当前账号并清空其数据',
    ],
    [
      () => {
        current = 'A'
        render('已切换账户')
      },
      () => {
        current = 'B'
        render('已切换账户')
      },
      () => change(1),
      () => change(-1),
      () => render('已读取当前账户'),
      () => {
        counters[current] = 0
        delete web[current]
        store('count.' + current, 0)
        render('已退出并清空当前账户')
      },
    ],
  )
  render('当前账户数据')
}

let signedIn = false
function platform({ box, rows, log }) {
  const record = log(626, 181)
  const description = box('div', 18, 400, 366, 214, 'jm-description')
  const original =
    '宿主 App\n↓ JobsMiniPlatformAdapter\n鉴权 / 注册目录 / 离线包 / 路由\n↓\nWKWebView + 白名单 Bridge'
  const render = () => {
    const title = signedIn ? '退出教学账号' : '登录教学账号'
    login.textContent = title
    login.setAttribute('aria-label', title)
    description.textContent = original
  }
  function open(registered) {
    if (!signedIn) return record('已拒绝打开：请先登录教学账号。')
    if (!registered) return record('已拒绝打开：appId 未注册。')
    goLab('JobsMicroApplicationDemoVC', description)
  }
  const [login] = rows(
    180,
    ['登录教学账号', '读取注册目录与本地包', '打开已注册微应用', '测试拒绝：未注册 appId'],
    [
      () => {
        signedIn = !signedIn
        render()
        record(signedIn ? '教学账号登录成功，仅创建本地演示身份。' : '教学账号已退出，后续打开需要重新登录。')
      },
      () => {
        description.textContent =
          'appId: jobs.learning.microapp\n版本: 1.0.0\n入口: microapp.html\n发布来源: App 内置资源\n\n官网使用本地交互模拟。'
        record('目录加载成功，1 个已注册应用。')
      },
      () => open(true),
      () => open(false),
    ],
  )
  login.classList.add('jm-filled')
  render()
  record(signedIn ? '教学账号已登录。' : '本地适配器已装配，当前未登录。')
}

function offline({ box, hit, rows, field, log }) {
  let count = 0
  let connected = false
  const record = log(626, 181)
  const address = field(25, 405, 285, 43, 'PWA 地址', 'https://你的域名/pwa/index.html', 'jm-url')
  const page = box('div', 16, 454, 370, 162, 'jm-web jm-offline')
  page.innerHTML =
    '<b>Jobs 离线学习包 · v2</b><p>内置包可离线加载。官网仅在本地演示 SW / Cache 状态。</p><button type="button">离线交互 +1</button> <output>0</output>'
  const value = page.querySelector('output')
  page.querySelector('button').onclick = () => {
    value.textContent = ++count
  }
  function reload(message, remote = false) {
    connected = remote
    count = 0
    value.textContent = '0'
    page.querySelector('b').textContent = remote ? 'HTTPS PWA · 本地模拟' : 'Jobs 离线学习包 · v2'
    record(message)
  }
  function open() {
    let url
    try {
      url = new URL(address.value.trim())
    } catch {
      /* display validation below */
    }
    if (url?.protocol !== 'https:' || !url.hostname || url.username || url.password) {
      return record('请输入有效 HTTPS PWA 地址，不接受账号密码、file 或自定义 scheme。')
    }
    reload('本地模拟 HTTPS 页面 · ' + url.hostname + '\n未访问该地址，未安装 Service Worker。', true)
  }
  hit(312, 399, 73, 52, '打开', open)
  address.onkeydown = (e) => {
    if (e.key === 'Enter' && !e.isComposing) open()
  }
  const initial = 'Native 离线包：从 App Bundle 加载，不依赖网络，不注册 Service Worker。'
  rows(
    180,
    ['打开或重载本地包', '查看 SW / Cache 状态', '普通刷新当前页面', '清空练习缓存并恢复内置包'],
    [
      () => reload(initial),
      () =>
        record(
          connected
            ? '模拟 HTTPS 容器\nSW · 已注册（模拟）\nCache · index.html / manifest.webmanifest / sw.js'
            : '模拟 App Bundle\nfile:// · SW 未注册\nCache · 0 个网页缓存',
        ),
      () => reload('普通刷新完成，页面计数已重置。', connected),
      () => {
        address.value = ''
        reload('练习容器缓存已清空，App 内置资源仍保留。')
      },
    ],
  )
  record(initial)
}

function database({ box, create, hit, scroll, alert }) {
  const paper = '#f2f2f7'
  const viewport = scroll(900, paper)
  const tabs = box('div', 36, 156, 330, 32, 'jm-switch')
  tabs.innerHTML = '<button>A</button><button>B</button>'
  const totals = box('output', 36, 258, 330, 45, 'jm-totals')
  const status = box('output', 72, 311, 298, 40, 'jm-db-status')
  const page = box('div', 16, 840, 370, 100, 'jm-db-page')
  let account = 'A',
    index = 0,
    snapshot
  const titles = [
    '生成 1,000 条消息',
    '离线发送一条',
    '重开数据库',
    '重复确认两次',
    '验证事务回滚',
    '独立压测 10,000 条',
    '重置当前账号',
  ]
  const steps = titles.map((label, i) => hit(16, 417 + 52.3 * i, 370, 51, label, () => execute(i)))
  for (const i of [0, 1, 3]) {
    steps[i].classList.add('jm-db-command')
    create('span', steps[i], '', titles[i])
  }
  function readAccount() {
    const current = load('db.' + account, 0)
    // Only four fixed sample states are persisted. The browser never opens the app database.
    return [0, 1000, 1001, 1002].includes(current) ? current : 0
  }
  function render(message) {
    const count = Math.min(snapshot, 1001)
    totals.textContent =
      '消息总数 ' + count + ' · 待发 ' + Number(snapshot === 1001) + ' · 已发送 ' + Number(snapshot === 1002)
    status.textContent = '网页模拟 · ' + message
    for (const b of tabs.children) b.setAttribute('aria-pressed', String(b.textContent === account))
    steps[0].disabled = !!count
    steps[1].disabled = count !== 1000
    steps[3].disabled = count !== 1001
    if (!count) {
      page.style.height = '58px'
      page.textContent = '没有消息，请先生成样例。'
      return
    }
    const pages = Math.ceil(count / 50)
    const rows = Array.from({ length: Math.min(50, count - index * 50) }, (_, i) => {
      const n = count - index * 50 - i
      const state = n === 1001 ? (snapshot === 1001 ? '待发' : '已发送') : '历史消息'
      return (
        '<div><span>' +
        (n === 1001 ? '离线消息' : '消息') +
        ' #' +
        n +
        '</span><small>' +
        state +
        '</small></div>'
      )
    })
    page.style.height = 'auto'
    page.innerHTML =
      '<div><button>上一页</button><b>' +
      (index + 1) +
      ' / ' +
      pages +
      '</b><button>下一页</button></div>' +
      rows.join('')
    page.querySelectorAll('button').forEach((b, i) => {
      b.disabled = i ? index + 1 >= pages : !index
      b.onclick = () => {
        index += i ? 1 : -1
        render('消息分页')
      }
    })
  }
  function execute(action) {
    index = 0
    if (action === 6)
      return alert(
        '重置当前账号 · ' + account,
        '只清空当前测试账号的消息与待发队列。',
        () => {
          snapshot = 0
          store('db.' + account, 0)
          render('当前账号已重置')
        },
        '重置',
      )
    if (action === 5) {
      const start = performance.now()
      const sample = new Map()
      for (let n = 1; n <= 10000; n++) sample.set(n, '消息 #' + n)
      return render('内存写入 ' + sample.size + ' 条 · ' + (performance.now() - start).toFixed(2) + ' ms')
    }
    if (action === 4) {
      const before = snapshot
      // Reject a duplicate key and discard the staged write before persisting.
      const staged = new Set()
      const insert = (id) => {
        if (staged.has(id)) return false
        staged.add(id)
        snapshot++
        return true
      }
      insert(before + 1)
      if (!insert(before + 1)) snapshot = before
      return render(snapshot === readAccount() ? '重复键已回滚 · 账号数据未变' : '状态变化，请重开')
    }
    if (action === 0) snapshot = 1000
    if (action === 1) snapshot = 1001
    if (action === 2) snapshot = readAccount()
    if (action === 3) {
      const confirm = () => {
        if (snapshot === 1001) snapshot = 1002
      }
      confirm()
      confirm()
    }
    store('db.' + account, snapshot)
    render(titles[action] + ' · ' + (readAccount() === snapshot ? '核对通过' : '本地存储不可用'))
  }
  tabs.onclick = (e) => {
    if (e.target.tagName !== 'BUTTON') return
    account = e.target.textContent
    index = 0
    snapshot = readAccount()
    viewport.scrollTop = 0
    render('读取账号 ' + account)
  }
  snapshot = readAccount()
  render('读取状态')
}

function searcher({ box, field, hit, create }) {
  const entries = [
    ['Java', 'Java 是运行在 Java 虚拟机上的编程语言。'],
    ['Python', 'Python 是常用于脚本、自动化和数据处理的编程语言。'],
    ['Objective-C', 'Objective-C 是支持消息发送和运行时机制的编程语言。'],
    ['Swift', 'Swift 是 Apple 平台应用开发使用的编程语言。'],
    ['iOS', 'iOS 是 iPhone 使用的操作系统。'],
    ['UIKit', 'UIKit 提供窗口、视图、控件和页面导航等原生界面能力。'],
    ['SnapKit', 'SnapKit 是基于 Auto Layout 的 Swift 布局库。'],
    ['JobsSwiftSearcher', 'JobsSwiftSearcher 统一管理输入、推荐词、搜索历史和结果区域。'],
  ]
  let scope = 0
  const histories = [load('search.0', []), load('search.1', []), []].map((list) =>
    Array.isArray(list) ? list.filter((x) => typeof x === 'string').slice(0, 20) : [],
  )
  const input = field(52, 205, 252, 38, '搜索内容', '请输入搜索内容', 'jm-search')
  input.enterKeyHint = 'search'
  input.maxLength = 64
  const tabs = ['账号 A', '账号 B', '仅内存'].map((label, i) => {
    const el = hit(16 + i * 126, 112, 118, 48, label, () => {
      scope = i
      input.value = ''
      draw()
    })
    el.textContent = label
    el.classList.add('jm-scope')
    return el
  })
  const hint = box('div', 15, 165, 370, 25, 'jm-scope-hint')
  const list = box('div', 0, 253, 402, 590, 'jm-search-list')
  const persist = () => {
    if (scope < 2) store('search.' + scope, histories[scope])
  }
  function submit(text) {
    const term = text.trim()
    if (!term) return
    input.value = term
    histories[scope] = [term, ...histories[scope].filter((t) => t !== term)].slice(0, 20)
    input.blur()
    persist()
    draw()
  }
  function draw() {
    tabs.forEach((el, i) => el.setAttribute('aria-pressed', String(scope === i)))
    hint.textContent =
      scope === 2 ? '临时搜索仅保留在当前页面内，不写入本地存储。' : '历史记录按账号独立保存。'
    list.replaceChildren()
    const term = input.value.trim().toLowerCase()
    const history = histories[scope]
    list.hidden = !term && !history.length
    shortcuts.forEach((button) => {
      button.hidden = !list.hidden
    })
    if (list.hidden) return
    if (term) {
      const matches = entries.filter(([name, summary]) => (name + summary).toLowerCase().includes(term))
      create('b', list, '', '搜索结果 · ' + matches.length)
      if (!matches.length) create('p', list, 'jm-no-match', '没有匹配内容')
      for (const [name, summary] of matches) {
        const result = create('button', list, 'jm-search-row')
        for (const text of [name, summary]) {
          const block = create('span', result)
          const start = text.toLowerCase().indexOf(term)
          if (start < 0) block.textContent = text
          else {
            block.append(text.slice(0, start))
            create('mark', block, '', text.slice(start, start + term.length))
            block.append(text.slice(start + term.length))
          }
        }
        result.onclick = () => submit(name)
      }
    } else {
      create('b', list, '', '搜索推荐')
      const tags = create('div', list, 'jm-tags')
      for (const [name] of entries) create('button', tags, '', name).onclick = () => submit(name)
      const header = create('div', list, 'jm-history')
      create('b', header, '', '搜索历史')
      create('button', header, '', '清空').onclick = () => {
        histories[scope] = []
        persist()
        draw()
      }
      for (const text of history) {
        const row = create('div', list, 'jm-history')
        create('button', row, '', text).onclick = () => submit(text)
        const remove = create('button', row, '', '×')
        remove.setAttribute('aria-label', '移除 ' + text)
        remove.onclick = () => {
          histories[scope] = history.filter((t) => t !== text)
          persist()
          draw()
        }
      }
    }
  }
  input.oninput = draw
  input.onkeydown = (e) => {
    if (e.key === 'Enter' && !e.isComposing) submit(input.value)
  }
  hit(329, 201, 57, 45, '取消', () => {
    input.value = ''
    input.blur()
    draw()
  })
  const chips = [
    [16, 54],
    [78, 70],
    [156, 102],
    [266, 57],
    [331, 47],
    [16, 56],
    [80, 80],
    [168, 141],
  ]
  const shortcuts = chips.map(([x, w], i) =>
    hit(x, i < 5 ? 291 : 343, w, 44, entries[i][0], () => submit(entries[i][0])),
  )
  draw()
}

function labels({ box, hit, teardown }) {
  let taps = 0
  const output = box('output', 8, 306, 386, 42, 'jm-label-status', '状态：等待轻点或长按')
  ;['JobsBaseLabel', 'BaseLabel'].forEach((name, i) => {
    let timer,
      held = false,
      orange = false
    const el = hit(i ? 71 : 81, i ? 252 : 186, i ? 260 : 240, 44, name, () => {
      if (held) {
        held = false
        return
      }
      output.textContent = '状态：' + name + ' 已轻点 ' + ++taps + ' 次'
    })
    el.style.borderRadius = i ? '0' : '12px 0'
    function hold() {
      held = true
      orange = !orange
      el.textContent = i ? '测试 BaseLabel · 左右各 12pt 内边距' : '真人 · 可交互自定义 Label'
      el.classList.add('jm-changing-label')
      el.style.background = orange ? '#ff9500' : '#0087ff'
      el.style.color = orange ? '#211400' : '#fff'
      output.textContent = '状态：' + name + ' 已长按并切换背景'
    }
    el.oncontextmenu = (e) => e.preventDefault()
    el.onpointerdown = (e) => {
      if (e.button !== 0) return
      held = false
      timer = setTimeout(hold, 500)
    }
    el.onkeydown = (e) => {
      if (e.key === ' ' && !e.repeat) {
        held = false
        timer = setTimeout(hold, 500)
      }
    }
    el.onpointerup =
      el.onpointercancel =
      el.onpointerleave =
      el.onkeyup =
      el.onblur =
        () => clearTimeout(timer)
    teardown(() => clearTimeout(timer))
  })
}

function scrolling({ box, hit, teardown }) {
  let alternate = false,
    paused = !motion()
  const strip = [209, 323].map((y) => box('div', 32, y, 338, 61, 'jm-strip'))
  let animations = []
  function configure() {
    animations.forEach((a) => a.cancel())
    const titles = [
      alternate
        ? '文案已动态刷新：CoreText 会重新排版一次，后续仍然只移动 CALayer，不在每一帧重复绘制。'
        : 'UILabel+Scrolling：从标题开头完整滚到结尾，再以固定间距无缝接回开头。',
      '<strong>' +
        (alternate ? '富文本已刷新：' : 'CoreText 富文本：') +
        '</strong> 左右触边后停留并折返，完整保留不同字体、颜色和 Emoji 🚀✨',
    ]
    animations = strip.map((el, i) => {
      el.innerHTML = '<span>' + titles[i] + '</span>'
      const track = el.firstChild
      const distance = Math.max(0, track.scrollWidth - (i ? 330 : -48))
      if (!i) track.innerHTML += '<i></i>' + titles[i]
      const transform = 'translateX(-' + distance + 'px)'
      const duration = i ? (distance / 30) * 1000 + 900 : (distance / 38) * 1000
      const a = track.animate(
        [{ transform: 'translateX(0)' }, { transform, offset: i ? 1 - 900 / duration : 1 }, { transform }],
        {
          delay: 800,
          duration,
          iterations: Infinity,
          direction: i ? 'alternate' : 'normal',
        },
      )
      if (paused) a.pause()
      return a
    })
  }
  const frame = requestAnimationFrame(configure)
  teardown(() => cancelAnimationFrame(frame))
  hit(20, 528, 114, 44, '暂停', () => {
    paused = true
    animations.forEach((a) => a.pause())
  })
  hit(144, 528, 114, 44, '继续', () => {
    paused = false
    animations.forEach((a) => a.play())
  })
  hit(268, 528, 114, 44, '切换文案', () => {
    alternate = !alternate
    configure()
  })
}

function behaviors({ box, hit, scroll, create, layer }) {
  scroll(1440, '#f2f2f7')
  const titles = [
    '固定宽高省略',
    'AutoScroll 单行滚动',
    'UILabel 分类单行滚动',
    '宽度自适应',
    '缩小字号全展示',
    '普通文本自动换行',
    '普通文本手动换行',
    '富文本手动换行',
  ]
  function open(i, isButton) {
    const panel = box('div', 0, 100, 402, 774, 'jm-behavior', '', layer)
    create('button', panel, 'jm-back', '‹ 返回表现列表').onclick = () => panel.remove()
    create('b', panel, '', titles[i])
    create('p', panel, '', isButton ? 'UIButton.titleLabel' : 'UILabel')
    const sample = create(isButton ? 'button' : 'div', panel, 'jm-sample')
    const long = '这是一段用于验证文字排版与宽度变化的示例，观察固定区域内标题的显示效果。'
    const text = create('span', sample, '', i === 3 ? '按文字长度适应宽度' : long)
    if (i === 4) text.style.fontSize = '8px'
    if (i >= 5) sample.style.whiteSpace = 'pre-line'
    if (i === 6) text.textContent = '第一行文字\n第二行文字\n第三行文字'
    if (i === 7)
      text.innerHTML =
        '<strong>富文本第一行</strong>\n<span style="color:#bf1448">不同颜色与字号</span>\n<mark>独立背景</mark>'
    if (i === 3) sample.style.width = 'fit-content'
    if (i === 1 || i === 2) {
      text.style.display = 'inline-block'
      const animation = text.animate(
        [
          { transform: 'translateX(0)' },
          { transform: 'translateX(-' + Math.max(0, text.scrollWidth - 280) + 'px)' },
        ],
        {
          iterations: Infinity,
          duration: 7200,
          direction: i === 1 ? 'alternate' : 'normal',
        },
      )
      if (!motion()) animation.pause()
      create('button', panel, 'jm-back', '暂停 / 继续').onclick = () =>
        animation.playState === 'paused' ? animation.play() : animation.pause()
    }
    if (isButton)
      sample.onclick = () => {
        sample.classList.toggle('jm-selected')
      }
  }
  titles.forEach((title, i) => hit(16, 134 + i * 74, 370, 74, title, () => open(i, false)))
  const table = box('div', 16, 778, 370, 592, 'jm-table')
  titles.forEach((title, i) => {
    const row = create('button', table, '')
    row.innerHTML = '<span>' + title + '<small>UIButton.titleLabel</small></span>' + icon('ChevronRight', 18)
    row.onclick = () => open(i, true)
  })
}

function door({ box, hit, layer, create, alert, teardown }) {
  const pop = (el) => {
    if (motion())
      el.animate(
        [{ transform: 'scale(.01)' }, { transform: 'scale(1.10)', offset: 0.73 }, { transform: 'scale(1)' }],
        { duration: 1000, easing: 'ease-in-out' },
      )
  }
  function open(two) {
    const page = box('div', 0, 100, 402, 774, 'jm-door')
    page.classList.toggle('jm-two', two)
    create('button', page, 'jm-door-exit', '‹ 选择样式').onclick = () => {
      page.remove()
      clearInterval(timer)
    }
    const badge = create('b', page, 'jm-brand', 'JobsAppDoor')
    create('div', page, 'jm-disclaimer', '仅限演示 · 点按字段填入样例，无需输入个人信息')
    const support = create('button', page, 'jm-service', '在线客服')
    support.onclick = () => alert('在线客服', '7×24 小时 · 本地演示')
    const names = ['登录', '注册', '重置密码']
    const keys = ['用户名', '密码', '确认密码', '手机号码', '短信验证码', '图形验证码']
    const samples = ['JobsDemo', '••••••••', '••••••••', '+86  000 0000 0000', '123456', 'JOBS']
    const cards = []
    let mode = 0,
      timer
    teardown(() => clearInterval(timer))
    function makeCard(initial) {
      const card = create('div', page, 'jm-door-card')
      const rail = create('button', card, 'jm-rail', '注册')
      rail.onclick = () => switchMode(mode === 0 ? 1 : 0)
      const content = create('div', card, 'jm-door-content')
      const title = create('b', content, 'jm-door-title')
      const fields = keys.map((key, i) => {
        const row = create('div', content, 'jm-door-row')
        const tap = create('button', row, 'jm-door-value', key)
        tap.setAttribute('aria-label', key + ' · 点按填入样例')
        tap.onclick = () => {
          tap.classList.add('jm-prefilled')
          tap.textContent = samples[i]
          if (i === 0 && tap.dataset.touched)
            tap.textContent = tap.dataset.touched === 'JobsDemo' ? 'JobsTester' : 'JobsDemo'
          tap.dataset.touched = tap.textContent
        }
        if (i === 4) {
          const sms = create('button', row, 'jm-sms', '获取验证码')
          sms.onclick = () => {
            let n = 60
            clearInterval(timer)
            sms.textContent = n + 's'
            sms.disabled = true
            tap.click()
            timer = setInterval(() => {
              if (--n) sms.textContent = n + 's'
              else {
                clearInterval(timer)
                sms.textContent = '获取验证码'
                sms.disabled = false
              }
            }, 1000)
          }
        }
        if (i === 5) {
          const captcha = create('button', row, 'jm-captcha', 'JOBS')
          captcha.onclick = () => tap.click()
        }
        return row
      })
      const tools = create('div', content, 'jm-door-tools')
      const remember = create('button', tools, '', '○ 记住密码')
      remember.onclick = () => {
        remember.textContent = remember.textContent[0] === '○' ? '✓ 记住密码' : '○ 记住密码'
      }
      create('button', tools, '', '忘记密码').onclick = () => switchMode(2)
      const submit = create('button', content, 'jm-submit', '登录')
      const note = create('output', content, 'jm-door-note')
      submit.onclick = () => {
        const missing = fields.find((row) => !row.hidden && !row.firstChild.dataset.touched)
        if (missing) {
          note.textContent = '请点按「' + missing.firstChild.textContent + '」填入示例'
          return
        }
        note.textContent = ''
        alert(
          names[mode] + ' · 本地模拟',
          fields[0].firstChild.textContent + '\n演示提交已完成，未发送任何信息。',
        )
      }
      const fill = create('button', content, 'jm-fill', '填入全部样例')
      fill.onclick = () => {
        fields.forEach((row) => {
          if (!row.hidden && !row.firstChild.dataset.touched) row.firstChild.click()
        })
        note.textContent = ''
      }
      function update(index) {
        card.dataset.mode = String(index)
        card.setAttribute('aria-label', names[index])
        title.textContent = submit.textContent = names[index]
        rail.textContent = index ? '登录' : '注册'
        const allowed = [
          [0, 1],
          [0, 1, 2, 3, 4, 5],
          [0, 1, 3, 4, 5],
        ][index]
        fields.forEach((row, i) => (row.hidden = !allowed.includes(i)))
        tools.hidden = !!index
        note.textContent = ''
      }
      update(initial)
      cards.push({ card, update })
    }
    function switchMode(next) {
      if (next === mode) return
      page.querySelector(':focus')?.blur()
      const previous = mode
      mode = next
      const forward = !!mode
      page.classList.toggle('jm-door-wide', forward)
      if (!two) {
        cards[0].update(mode)
        return
      }
      for (const [i, { card }] of cards.entries()) {
        card.inert = i !== mode
        card.style.transform = i === mode ? 'translateX(0)' : i ? 'translateX(430px)' : 'translateX(-430px)'
        if (!motion() || (i !== mode && i !== previous)) continue
        card.getAnimations().forEach((a) => a.cancel())
        const dir = forward ? 1 : -1
        const values = i === mode ? [430, -78, 31, -12, 4, 0] : [0, -456, -412, -434, -428, -430]
        card.animate(
          values.map((v, j) => ({
            transform: 'translateX(' + v * dir + 'px)',
            offset: [0, 0.22, 0.41, 0.59, 0.77, 1][j],
          })),
          {
            duration: 2000,
            delay: 100,
            fill: 'backwards',
            easing: 'ease-out',
          },
        )
      }
    }
    makeCard(0)
    if (two) {
      makeCard(1)
      makeCard(2)
      for (const { card } of cards.slice(1)) {
        card.inert = true
        card.style.transform = 'translateX(430px)'
      }
    }
    ;[cards[0].card, badge, support].forEach(pop)
  }
  hit(28, 428, 346, 52, 'Style1 · 单面板左右换轨', () => open(false))
  hit(28, 498, 346, 52, 'Style2 · 独立卡片弹簧横滑', () => open(true))
}

function popovers({ hit, box, create, toast, alert }) {
  ;['从按钮处弹出列表', '从右上角弹出自定义内容', '测试 JobsDialogBox'].forEach((name, i) => {
    hit(24, 140 + i * 60, 354, 44, name, () => {
      if (i === 2) return alert('JobsDialogBox', '这是自定义内容')
      const overlay = box('div', 0, 0, 402, 874, 'jm-overlay')
      const menu = box(
        'div',
        i ? 149 : 97,
        i ? 103 : 193,
        i ? 233 : 208,
        i ? 136 : 230,
        'jm-popover' + (i ? ' jm-edge' : ''),
        '',
        overlay,
      )
      overlay.onclick = (e) => {
        if (e.target === overlay) overlay.remove()
      }
      if (i) {
        create('b', menu, '', '这是自定义内容')
        create('button', menu, '', '我知道了').onclick = () => overlay.remove()
      } else {
        const icons = ['Copy', 'Message', 'Database', 'ScanLine', 'Settings']
        ;['复制', '消息', '数据库', '二维码', '设置'].forEach((item, j) => {
          const row = create('button', menu)
          row.innerHTML = icon(icons[j] === 'Message' ? 'List' : icons[j], 18) + item
          row.onclick = () => {
            overlay.remove()
            toast('点击：' + item)
          }
        })
      }
    })
  })
}

function picker({ hit, sheet, create, toast }) {
  const region = {
    浙江省: { 杭州市: ['西湖区', '滨江区', '拱墅区'], 宁波市: ['鄞州区', '海曙区'] },
    江苏省: { 南京市: ['玄武区', '鼓楼区'] },
  }
  const range = (start, end, label, step = 1) =>
    Array.from({ length: Math.floor((end - start) / step) + 1 }, (_, i) => String(start + i * step) + label)
  const titles = [
    '学历',
    '尺码 / 颜色',
    '选择地区',
    '出生日',
    '开会时间',
    '提醒时间',
    '倒计时',
    '年月日',
    '年月',
    '年份',
    '月日',
    '时分',
  ]
  const selected = new Map()
  const now = new Date()
  function present(index) {
    const { panel, overlay, nav } = sheet(titles[index], 350)
    const defaultValues = [['本科'], ['M', '蓝'], ['浙江省', '杭州市', '西湖区']]
    const order = ['E', 'SC', 'PCT', 'YMD', 'YMDhm', 'hmA', 'hm', 'YMD', 'YM', 'Y', 'MD', 'hm'][index]
    const year = now.getFullYear()
    const month = now.getMonth() + 1
    const step = index === 5 ? 10 : [4, 11].includes(index) ? 5 : 1
    const initial = {
      Y: year + '年',
      M: month + '月',
      D: now.getDate() + '日',
      h: (index === 6 ? 0 : index === 5 ? now.getHours() % 12 || 12 : now.getHours()) + '时',
      m: (index === 6 ? 5 : Math.floor(now.getMinutes() / step) * step) + '分',
      A: now.getHours() < 12 ? '上午' : '下午',
    }
    const values = [...(selected.get(index) || defaultValues[index] || Array.from(order, (k) => initial[k]))]
    const data = {
      E: ['大专以下', '大专', '本科', '硕士', '博士', '博士后'],
      S: ['S', 'M', 'L', 'XL'],
      C: ['黑', '白', '蓝', '粉'],
      Y: range(1900, year + 50, '年'),
      M: range(1, 12, '月'),
      A: ['上午', '下午'],
      h: index === 5 ? range(1, 12, '时') : range(0, 23, '时'),
      m: range(0, 59, '分', step),
    }
    const get = (k) => parseInt(values[order.indexOf(k)] || initial[k])
    const columns = create('div', panel, 'jm-wheels')
    function render(from = 0) {
      Array.from(columns.children)
        .slice(from)
        .forEach((el) => el.remove())
      for (let i = from; i < order.length; i++) {
        const key = order[i]
        let options = data[key]
        if (index === 2)
          options =
            i === 0
              ? Object.keys(region)
              : i === 1
                ? Object.keys(region[values[0]])
                : region[values[0]][values[1]]
        if (key === 'D') options = range(1, new Date(get('Y'), get('M'), 0).getDate(), '日')
        if (!options.includes(values[i])) values[i] = key === 'D' ? options.at(-1) : options[0]
        const column = create('div', columns, 'jm-wheel')
        function choose(row) {
          const value = options[row]
          if (!value || value === values[i]) return
          values[i] = value
          if (index === 2 || key === 'Y' || key === 'M') render(i + 1)
        }
        options.forEach((label, j) => {
          create('button', column, '', label).onclick = () => {
            column.scrollTop = j * 43
            choose(j)
          }
        })
        column.scrollTop = options.indexOf(values[i]) * 43
        column.onscroll = () => choose(Math.round(column.scrollTop / 43))
      }
    }
    render()
    nav.lastChild.textContent = '取消'
    const confirm = create('button', nav, '', '确定')
    confirm.onclick = () => {
      selected.set(index, values)
      overlay.remove()
      toast(titles[index] + ' · ' + values.join(' '))
    }
  }
  titles.forEach((label, i) =>
    hit(16, i < 3 ? 106 + 56 * i : i < 7 ? 301 + (i - 3) * 56 : 553 + (i - 7) * 56, 370, 44, label, () =>
      present(i),
    ),
  )
}

function lunar({ box, hit, scroll, create, sheet }) {
  const viewport = scroll(1160, '#f2f2f7')
  let year = 2026,
    month = 11,
    day = 26
  const header = box('button', 23, 124, 142, 54, 'jm-date-header')
  const grid = box('div', 16, 208, 370, 255, 'jm-days')
  const time = box('input', 294, 469, 92, 47, 'jm-time')
  time.type = 'time'
  time.value = '09:31'
  const result = box('div', 16, 807, 370, 204, 'jm-date-output')
  const format = new Intl.DateTimeFormat('zh-CN-u-ca-chinese', {
    year: 'numeric',
    month: 'long',
    day: 'numeric',
  })
  function render() {
    grid.replaceChildren()
    header.textContent = year + ' 年 ' + (month + 1) + ' 月  ›'
    const size = new Date(year, month + 1, 0).getDate()
    const offset = new Date(year, month, 1).getDay()
    day = Math.min(day, size)
    grid.style.gridTemplateRows = 'repeat(' + Math.max(5, Math.ceil((size + offset) / 7)) + ',1fr)'
    for (let n = 1; n <= size; n++) {
      const cell = create('button', grid, '', String(n))
      if (n === 1) cell.style.gridColumnStart = offset + 1
      cell.setAttribute('aria-pressed', String(n === day))
      cell.onclick = () => {
        day = n
        render()
        viewport.scrollTop = 210
      }
    }
    const date = new Date(year, month, day, 12)
    result.innerHTML = '<b>公历</b><p></p><b>农历</b><p></p><button>回到今天</button>'
    result.children[1].textContent =
      date.toLocaleDateString('zh-CN', { dateStyle: 'full' }) + ' ' + time.value
    result.children[3].textContent = format.format(date)
    result.lastChild.onclick = () => {
      const now = new Date()
      year = now.getFullYear()
      month = now.getMonth()
      day = now.getDate()
      viewport.scrollTop = 0
      render()
    }
  }
  header.onclick = () => {
    const { panel, overlay } = sheet('选择年月', 273)
    const select = create('input', panel, 'jm-month')
    select.type = 'month'
    select.value = year + '-' + String(month + 1).padStart(2, '0')
    select.onchange = () => {
      const [y, m] = select.value.split('-').map(Number)
      if (y >= 1900 && y <= 2199 && m > 0 && m <= 12) {
        year = y
        month = m - 1
        render()
        overlay.remove()
      }
    }
  }
  time.onchange = () => {
    render()
    viewport.scrollTop = 210
  }
  ;[-1, 1].forEach((n, i) =>
    hit(302 + i * 45, 129, 42, 45, i ? '下个月' : '上个月', () => {
      const next = new Date(year, month + n, 1)
      year = next.getFullYear()
      month = next.getMonth()
      render()
    }),
  )
  render()
}

function documentSamples({ id, hit, sheet, create }) {
  const xlsx = id === 'XLSXDemoVC'
  function open() {
    const { panel } = sheet(xlsx ? 'CoreXLSX · 示例工作簿' : 'PDF · 本地样张', 766)
    const bar = create('div', panel, 'jm-docbar')
    const body = create('div', panel, 'jm-document')
    let page = 0,
      scale = 1
    function draw() {
      body.replaceChildren()
      const preview = create('div', body, 'jm-paper')
      if (xlsx) {
        const table = create('table', preview)
        const head = create('tr', table)
        const fields = page === 0 ? ['编号', '姓名', '城市'] : ['组件', '系统版本', '类别']
        fields.forEach((key) => create('th', head, '', key))
        const content =
          page === 0
            ? Array.from({ length: 16 }, (_, i) => [
                i + 1,
                'Demo ' + (i + 1),
                ['杭州', '上海', '广州'][i % 3],
              ])
            : [
                ['JobsNetworking', '12.0', '网络'],
                ['JobsSwiftDSL', '12.0', '基础'],
                ['JobsMobileDB', '15.0', '存储'],
              ]
        content.forEach((values) => {
          const row = create('tr', table)
          values.forEach((value) => create('td', row, '', String(value)))
        })
      } else {
        preview.innerHTML =
          '<small>JOBSSWIFT　 /　 ' +
          (page + 1) +
          ' of 2</small><b>' +
          (page ? '文档预览' : '使用说明') +
          '</b><p>' +
          (page
            ? '可使用工具栏放大、缩小或回到上一页。'
            : '这是官网中的离线排版样张。原生示例由 PDFKit 加载随应用打包的 Terms of Use.pdf。') +
          '</p><p>JobsSwiftBaseConfigDemo</p>'
      }
      preview.style.transform = 'scale(' + scale + ')'
      body.scrollTop = body.scrollLeft = 0
      bar.replaceChildren()
      ;[
        xlsx ? 'Sheet 1' : '上一页',
        xlsx ? 'Sheet 2' : '下一页',
        '−',
        Math.round(scale * 100) + '%',
        '+',
      ].forEach((text, i) => {
        const button = create('button', bar, '', text)
        button.disabled = i === page
        button.onclick = () => {
          if (i < 2) page = i
          else scale = i === 3 ? 1 : Math.min(2, Math.max(0.75, scale + (i === 2 ? -0.25 : 0.25)))
          draw()
        }
      })
    }
    draw()
  }
  if (xlsx) {
    hit(28, 106, 170, 53, '打开示例工作簿', open)
    hit(74, 455, 254, 118, '填充示例数据', open)
  } else hit(52, 418, 300, 102, '加载 PDF 本地样张', open)
}

function flutter({ hit, sheet, create, toast }) {
  hit(81, 423, 240, 56, '显示 Flutter 页面', () => {
    const { panel, nav, overlay } = sheet('Flutter Page · 网页模拟', 782)
    create('p', panel, 'jm-intro', '收到的参数')
    create(
      'pre',
      panel,
      'jm-payload',
      JSON.stringify({ prefill: 'hello from iOS', requestId: 'demo-' + Date.now() }, null, 2),
    )
    const entry = create('input', panel, 'jm-reply')
    entry.setAttribute('aria-label', '输入要回传给 iOS 的内容')
    entry.value = 'hello from iOS'
    entry.maxLength = 120
    function finish() {
      overlay.remove()
      toast(entry.value || '请求已完成')
    }
    create('button', panel, 'jm-done', '返回并回传给 iOS').onclick = nav.lastChild.onclick = finish
    entry.onkeydown = (e) => {
      if (e.key === 'Enter' && !e.isComposing) finish()
    }
  })
}

function liveChat({ hit, sheet, create }) {
  const chat = []
  function open(half) {
    const { panel } = sheet('LiveChat · 离线模拟', half ? 445 : 777)
    const transcript = create('div', panel, 'jm-transcript')
    const row = create('div', panel, 'jm-reply-row')
    const field = create('input', row)
    field.placeholder = '输入示例消息'
    field.setAttribute('aria-label', field.placeholder)
    field.maxLength = 140
    const send = create('button', row, '', '发送')
    function render() {
      transcript.replaceChildren()
      create('p', transcript, '', '这是本地对话练习，没有接入客服。')
      chat.forEach((line) => create('p', transcript, 'jm-mine', line))
      transcript.scrollTop = transcript.scrollHeight
    }
    send.onclick = () => {
      if (!field.value.trim()) return
      chat.push(field.value.trim())
      field.value = ''
      render()
    }
    field.onkeydown = (e) => {
      if (e.key === 'Enter' && !e.isComposing) send.click()
    }
    render()
  }
  hit(71, 395, 260, 44, '默认展示', () => open(false))
  hit(71, 455, 260, 44, '半屏展示', () => open(true))
}

function promises({ hit, box, create, teardown }) {
  const running = box('output', 290, 189, 96, 36, 'jm-pill', 'Idle')
  const log = box('div', 16, 713, 370, 126, 'jm-log-panel')
  const events = []
  let disposed = false
  const timed = (delay, value, invalid = false) =>
    new Promise((resolve, reject) => {
      const timer = setTimeout(() => (invalid ? reject(Error(value)) : resolve(value)), delay)
      teardown(() => clearTimeout(timer))
    })
  const jobs = [
    () =>
      timed(600, '登录')
        .then(() => timed(500, 'Jobs'))
        .then((name) => timed(400, name + ' / VIP / 1888分')),
    () =>
      Promise.all([timed(400, 'Jobs'), timed(300, '未读 7'), timed(800, '新人礼、秒杀专区、会员日')]).then(
        (values) => values.join(' · '),
      ),
    () => timed(500, '请求失败', true).catch(() => timed(200, 'recover · 已恢复缓存配置')),
    () =>
      Promise.allSettled([timed(350, '推荐位'), timed(350, '运营角标', true), timed(350, '活动弹窗')]).then(
        (items) =>
          items
            .map((item) => (item.status === 'fulfilled' ? '✓ ' + item.value : '× ' + item.reason.message))
            .join(' · '),
      ),
    () => Promise.race([timed(2000, '慢请求'), timed(1000, 'race · 请求超时', true)]),
  ]
  function append(text) {
    events.unshift('[' + new Date().toTimeString().slice(0, 8) + '] ' + text)
    log.replaceChildren()
    events.slice(0, 24).forEach((line) => create('div', log, '', line))
    log.scrollTop = 0
  }
  const buttons = ['串行依赖', '并发聚合', '失败回退', '部分成功', '竞争或超时'].map((title, i) =>
    hit(16, 291 + 73 * i, 370, 73, title, async () => {
      buttons.forEach((b) => (b.disabled = true))
      running.textContent = 'Running'
      append(title + ' · 执行中')
      try {
        const result = await jobs[i]()
        if (disposed) return
        running.textContent = 'Done'
        append(result)
      } catch (error) {
        if (disposed) return
        running.textContent = 'Timeout'
        append(error.message)
      } finally {
        if (!disposed) buttons.forEach((b) => (b.disabled = false))
      }
    }),
  )
  append('DemoVC ready')
  append('点任意一行，观察 PromiseKit 的组合能力')
  teardown(() => {
    disposed = true
  })
}

function lottie({ box, hit, create, teardown }) {
  const stage = box('div', 93, 239, 216, 216, 'jm-animation')
  const selector = box('div', 239, 529, 147, 32, 'jm-switch')
  const progress = box('input', 59, 573, 327, 33, 'jm-range')
  const speed = box('input', 59, 618, 282, 34, 'jm-range')
  const label = box('output', 340, 618, 53, 34, 'jm-rate', '1.00×')
  function slider(node, min, max, value, name) {
    node.type = 'range'
    node.min = min
    node.max = max
    node.step = 0.01
    node.value = value
    node.setAttribute('aria-label', name)
  }
  slider(progress, 0, 1, 0, '动画进度')
  slider(speed, 0.25, 3, 1, '播放速度')
  let playing = false,
    alternate = false,
    mode = 1,
    direction = 1,
    frame,
    last,
    at = 0
  function paint() {
    for (const [i, el] of [...stage.children].entries()) {
      const d = 2 * Math.PI * at
      if (alternate)
        el.style.transform = 'rotate(' + at * 360 + 'deg) scale(' + (1 + 0.26 * Math.sin(d + i)) + ')'
      else
        el.style.transform =
          'translate(' +
          Math.sin(d) * Math.sin(i * 0.72) * 31 +
          'px,' +
          Math.sin(d * 2) * Math.cos(i * 0.72) * 31 +
          'px)'
    }
    progress.value = at
  }
  function build() {
    stage.replaceChildren()
    stage.classList.toggle('jm-squares', alternate)
    for (let i = 0; i < 9; i++) {
      const el = create('i', stage)
      if (!alternate) el.style.inset = 42 + i * 6 + 'px'
    }
    paint()
  }
  function tick(now) {
    if (!playing) return
    at += (Math.min(80, now - (last ?? now)) / 3200) * direction * Number(speed.value)
    last = now
    if (at >= 1 || at < 0) {
      if (mode === 0) {
        at = 1
        playing = false
      } else if (mode === 1) at = 0
      else {
        at = at < 0 ? 0 : 1
        direction *= -1
      }
    }
    paint()
    if (playing) frame = requestAnimationFrame(tick)
  }
  const pause = () => {
    playing = false
    cancelAnimationFrame(frame)
  }
  const play = () => {
    pause()
    if (at === 1) at = 0
    last = undefined
    playing = true
    frame = requestAnimationFrame(tick)
  }
  const stop = () => {
    pause()
    at = 0
    direction = 1
    paint()
  }
  ;['播放', '暂停', '停止', '替换动画'].forEach((name, i) =>
    hit(
      8 + i * 96,
      481,
      95,
      43,
      name,
      [
        play,
        pause,
        stop,
        () => {
          stop()
          alternate = !alternate
          build()
          if (motion()) play()
        },
      ][i],
    ),
  )
  ;['once', 'loop', 'auto'].forEach((text, i) => {
    const button = create('button', selector, '', text)
    button.setAttribute('aria-pressed', String(i === mode))
    button.onclick = () => {
      mode = i
      direction = 1
      for (const b of selector.children) b.setAttribute('aria-pressed', String(b === button))
    }
  })
  speed.oninput = () => {
    label.textContent = Number(speed.value).toFixed(2) + '×'
  }
  progress.oninput = () => {
    pause()
    at = Number(progress.value)
    paint()
  }
  stage.title = '网页动效示意'
  build()
  teardown(pause)
}

function entries({ box, hit, sheet, create, alert, later }) {
  let dark = false
  const messages = []
  const tasks = []
  function clear() {
    messages.splice(0).forEach((el) => el.remove())
    tasks.splice(0).forEach(clearTimeout)
  }
  function banner(text) {
    messages.splice(0).forEach((el) => el.remove())
    const out = box('button', 14, 96, 374, 77, 'jm-banner', text)
    messages.push(out)
    out.onclick = () => out.remove()
    tasks.push(later(() => out.remove(), 2000))
  }
  function run(i) {
    clear()
    if (i === 0) return banner('已完成 · 顶部 Banner')
    if (i === 1) {
      const out = box('output', 76, 397, 250, 74, 'jm-toast', '提示 · 中心 Toast')
      messages.push(out)
      if (motion())
        out.animate([{ transform: 'scale(.1)' }, { transform: 'scale(1.12)' }, { transform: 'scale(1)' }], {
          duration: 330,
        })
      tasks.push(later(() => out.remove(), 1800))
    }
    if (i === 2) {
      const { panel, nav, overlay } = sheet('底部半高 Sheet', 450)
      const input = create('input', panel, 'jm-reply')
      input.placeholder = '输入示例内容'
      input.setAttribute('aria-label', input.placeholder)
      create('button', panel, 'jm-done', '完成').onclick = () => {
        overlay.remove()
        banner(input.value || '已完成')
      }
      let y
      nav.style.touchAction = 'none'
      nav.onpointerdown = (e) => {
        if (e.target.closest('button')) return
        y = e.clientY
        nav.setPointerCapture(e.pointerId)
      }
      nav.onpointermove = (e) => {
        if (y !== undefined) panel.style.transform = 'translateY(' + Math.max(0, e.clientY - y) + 'px)'
      }
      nav.onpointerup = nav.onpointercancel = (e) => {
        if (e.clientY - y > 80) overlay.remove()
        panel.style.transform = ''
        y = undefined
      }
    }
    if (i === 3) {
      const ad = box('button', 0, 0, 402, 874, 'jm-modal jm-ad', '📢 这是一则全屏公告\n点空白可关闭')
      ad.onclick = () => ad.remove()
    }
    if (i === 4) alert('提示', '点击确定关闭中心 Toast。')
    if (i === 5) {
      banner('队列 A · 正在展示')
      tasks.push(later(() => banner('⚡️ 高优先级覆盖'), 850))
      tasks.push(later(() => banner('队列 B · 继续展示'), 2800))
    }
    if (i === 6) {
      dark = !dark
      const cover = box('div', 0, 0, 402, 52, 'jm-status-shade')
      cover.style.background = dark ? '#15151b' : 'white'
      cover.style.color = dark ? 'white' : '#111'
      cover.textContent = '09:41　　　　　　　　　　 ▴▴  ◉  ▰'
      messages.push(cover)
      const label = box('button', 14, 95, 374, 76, 'jm-banner', '状态栏 · ' + (dark ? 'Light' : 'Dark'))
      messages.push(label)
      tasks.push(later(() => label.remove(), 2000))
      label.onclick = clear
    }
  }
  ;[
    '顶部 Banner',
    '中心 Toast',
    '底部半高 Sheet',
    '全屏公告',
    '中心确认 Toast',
    '队列与优先级',
    '状态栏样式',
    '手动关闭所有',
  ].forEach((name, i) => hit(24, 105 + 40 * i, 354, 40, name, () => run(i)))
}

function skeleton({ box, create, later, alert }) {
  const list = box('div', 16, 145, 370, 578, 'jm-skeleton')
  const names = ['Alice', 'Bob', 'Cindy', 'David', 'Emma', 'Frank', 'Grace', 'Henry']
  function render(loading) {
    list.replaceChildren()
    list.classList.toggle('jm-loading', loading)
    names.forEach((name, i) => {
      const item = create('button', list)
      const blurb = '第 ' + (i + 1) + ' 行 · 这里是两行简介，展示骨架文本的多行效果。'
      item.innerHTML = '<i>' + name[0] + '</i><span><b>' + name + '</b><small>' + blurb + '</small></span>'
      item.setAttribute('aria-label', loading ? '加载中' : name)
      if (!loading) item.onclick = () => alert(name, blurb)
    })
    if (loading) later(() => render(false), 1600)
    retry.disabled = loading
  }
  const retry = box('button', 86, 745, 230, 44, 'jm-link', '重新加载')
  retry.onclick = () => render(true)
  render(true)
}

function kitchen({ hit, scroll, box, create, toast, alert }) {
  scroll(1340)
  ;['文字节点', '图片节点', 'Flex Row', 'Flex Column', 'Inset'].forEach((name, i) => {
    const [y, h] = [
      [120, 103],
      [243, 190],
      [452, 85],
      [557, 130],
      [707, 85],
    ][i]
    hit(16, y, 370, h, name, () =>
      alert(
        name,
        [
          'ASTextNode · 字体、颜色和多行',
          'ASImageNode · 本地示例图片',
          'ASStackLayoutSpec · 横向排列',
          'ASStackLayoutSpec · 纵向排列',
          'ASInsetLayoutSpec · 内边距',
        ][i],
      ),
    )
  })
  const extras = box('div', 16, 812, 370, 453, 'jm-kitchen')
  const card = create('div', extras)
  card.innerHTML = '<b>BG + Overlay</b><small>ASBackgroundLayoutSpec / ASOverlayLayoutSpec</small>'
  const preview = create('button', card, '', '覆盖层 · 点按切换')
  preview.onclick = () => preview.classList.toggle('jm-alt')
  const controls = create('div', extras)
  controls.innerHTML = '<b>Button</b><small>ASButtonNode</small>'
  create('button', controls, '', 'Tap').onclick = () => toast('ASButtonNode 已点击')
  const counter = create('div', extras)
  counter.innerHTML = '<b>State</b><small>网页模拟状态更新</small>'
  let count = 0
  const plus = create('button', counter, '', '计数 +1')
  plus.onclick = () => {
    plus.textContent = '计数 ' + ++count
  }
}

// Media interactions use only a crop of the local simulator capture or a synthetic timeline.
function mediaPlayback(ctx, title, floating = false) {
  const { sheet, create, box, teardown } = ctx
  let panel, close
  if (floating) {
    panel = box('div', 106, 450, 280, 215, 'jm-float', '', ctx.layer)
    const bar = create('button', panel, 'jm-link', '悬浮窗 · 关闭')
    close = () => panel.remove()
    bar.onclick = close
  } else {
    const modal = sheet(title, 510)
    panel = modal.panel
    close = () => modal.overlay.remove()
  }
  const view = create('button', panel, 'jm-video', '▶')
  const range = create('input', panel, 'jm-range')
  range.type = 'range'
  range.min = 0
  range.max = 60
  range.step = 0.1
  range.value = 0
  range.setAttribute('aria-label', '模拟播放进度')
  const status = create('div', panel, 'jm-video-info', '网页进度模拟 · 0 / 60 s')
  let timer
  function draw() {
    status.textContent = '网页进度模拟 · ' + Math.floor(Number(range.value)) + ' / 60 s'
  }
  function pause() {
    clearInterval(timer)
    timer = null
    view.textContent = '▶'
  }
  function play() {
    if (timer) return pause()
    if (+range.value === 60) range.value = 0
    timer = setInterval(() => {
      if (!panel.isConnected) return pause()
      range.value = +range.value + 0.1
      if (+range.value >= 60) pause()
      draw()
    }, 100)
    view.textContent = 'Ⅱ'
  }
  view.onclick = play
  range.oninput = draw
  if (!floating) {
    const sources = create('div', panel, 'jm-actions')
    ;['源 1', '源 2', '源 3'].forEach((name, i) => {
      const source = create('button', sources, '', name)
      source.onclick = () => {
        view.style.background = ['#202125', '#243856', '#233734'][i]
        for (const button of sources.children) button.setAttribute('aria-pressed', String(source === button))
        range.value = 0
        draw()
      }
    })
  }
  play()
  teardown(() => {
    pause()
    close()
  })
}

function player(ctx) {
  const { hit, create, sheet } = ctx
  const titles = ['本地视频 · welcome_video.mp4', '网络视频 · 多源模拟', '列表预览', '悬浮窗口播放']
  ;[
    [145, 73],
    [218, 73],
    [291, 53],
    [344, 53],
  ].forEach(([y, h], i) => {
    hit(16, y, 370, h, titles[i], () => {
      if (i !== 2) return mediaPlayback(ctx, titles[i], i === 3)
      const { panel } = sheet('列表预览 · 本地示例', 728)
      for (const name of ['01 · 展示', '02 · 预览', '03 · 详情']) {
        const row = create('button', panel, 'jm-video', '▶　' + name)
        row.onclick = () => mediaPlayback(ctx, name)
      }
    })
  })
}

function photo(ctx, first) {
  const { sheet, create } = ctx
  const { panel } = sheet('照片预览', 683)
  const many = Number.isInteger(first)
  let n = first ?? 0,
    scale = 1
  const frame = create('div', panel, 'jm-photo')
  const image = create('div', frame)
  const sample = create('img', image)
  sample.alt = '本地示例照片'
  sample.src = './Media/Screens/PicLoadDemoVC.webp'
  const caption = create('div', panel, 'jm-video-info')
  const controls = create('div', panel, 'jm-actions')
  function render() {
    image.style.transform = 'scale(' + scale + ')'
    caption.textContent =
      '本地样图 · ' + (n + 1) + ' / ' + (many ? 9 : 1) + ' · ' + Math.round(scale * 100) + '%'
  }
  function shift(direction) {
    n = (n + direction + 9) % 9
    scale = 1
    render()
    // The native fixture repeats the same photo in all nine slots.
    if (motion())
      image.animate(
        [{ transform: 'translateX(' + direction * 360 + 'px)' }, { transform: 'translateX(0)' }],
        { duration: 230, easing: 'ease-out' },
      )
  }
  if (many) create('button', controls, '', '上一张').onclick = () => shift(-1)
  create('button', controls, '', '−').onclick = () => {
    scale = Math.max(1, scale - 0.5)
    render()
  }
  create('button', controls, '', '+').onclick = () => {
    scale = Math.min(3, scale + 0.5)
    render()
  }
  if (many) create('button', controls, '', '下一张').onclick = () => shift(1)
  let x
  frame.onpointerdown = (e) => {
    x = e.clientX
    frame.setPointerCapture(e.pointerId)
  }
  frame.onpointerup = (e) => {
    if (many && Math.abs(e.clientX - x) > 40) shift(e.clientX > x ? -1 : 1)
    else {
      scale = scale === 1 ? 2 : 1
      render()
    }
  }
  render()
}
function pics(ctx) {
  const { hit, toast, teardown } = ctx
  ;['本地图片', '网络图自动选择', 'SDWebImage', 'Kingfisher'].forEach((title, i) => {
    let long = false,
      timer
    const el = hit(i ? 20 : 111, [142, 371, 603, 784][i], i ? 362 : 180, i === 3 ? 58 : 180, title, () => {
      if (long) {
        long = false
        return
      }
      if (i) return toast(title + ' · 离线预览，使用本地占位图')
      photo(ctx)
    })
    el.onpointerdown = () => {
      long = false
      timer = setTimeout(() => {
        long = true
        toast('长按 · ' + title)
      }, 500)
    }
    el.oncontextmenu = (e) => e.preventDefault()
    el.onpointerup = el.onpointercancel = el.onpointerleave = () => clearTimeout(timer)
    teardown(() => clearTimeout(timer))
  })
}

function moments(ctx) {
  const { id, hit, box, sheet, create, scroll } = ctx
  const texture = id.includes('Texture')
  scroll(1080, texture ? 'white' : '#f2f2f7')
  const comments = [['Alice：拍得真不错', 'Bob：这个色调我喜欢'], ['Cindy：哈哈哈']]
  const like = [true, false]
  const coords = texture
    ? [
        [247, 266],
        [247, 889],
      ]
    : [
        [235, 329],
        [235, 811],
      ]
  hit(texture ? 74 : 90, texture ? 166 : 181, texture ? 98 : 266, texture ? 98 : 147, '播放视频预览', () =>
    mediaPlayback(ctx, '视频消息'),
  )
  const side = texture ? 98 : 86,
    pitch = texture ? 102 : 93
  for (let i = 0; i < 9; i++) {
    const x = (texture ? 74 : 90) + (i % 3) * pitch
    const y = (texture ? 571 : 539) + Math.floor(i / 3) * pitch
    hit(x, y, side, side, '浏览照片 ' + (i + 1) + ' / 9', () => photo(ctx, i))
  }
  hit(306, texture ? 527 : 507, 66, 36, '全文', () => {
    const { panel } = sheet('User 2', 353)
    create(
      'p',
      panel,
      'jm-intro',
      '普通图文动态 #2：这里是文字内容，支持展开和收起。' + '这是一段更长的文本，用于触发“全文”。'.repeat(5),
    )
  })
  coords.forEach(([x, y], i) => {
    const button = hit(x, y, 70, 32, '点赞 User ' + (i + 1), () => {
      like[i] = !like[i]
      button.textContent = like[i] ? '♥ 已赞 ' + (i ? 4 : 12) : '♡ 赞 ' + (i ? 3 : 11)
      button.setAttribute('aria-pressed', String(like[i]))
      button.className = 'jm-box jm-liked'
    })
    if (texture && i === 1) {
      button.textContent = '♡ 赞 3'
      button.classList.add('jm-liked')
    }
    button.setAttribute('aria-pressed', String(like[i]))
    const open = hit(x + 73, y, 61, 32, '评论 User ' + (i + 1), () => {
      const { panel } = sheet('User ' + (i + 1) + ' · 本地评论', 505)
      const list = create('div', panel, 'jm-transcript')
      const row = create('div', panel, 'jm-reply-row')
      const input = create('input', row)
      input.setAttribute('aria-label', '评论')
      input.placeholder = '说点什么…'
      input.maxLength = 100
      const draw = () => {
        list.replaceChildren()
        comments[i].forEach((line) => create('p', list, '', line))
        list.scrollTop = list.scrollHeight
      }
      const send = create('button', row, '', '发表')
      send.onclick = () => {
        if (!input.value.trim()) return
        comments[i].push('我：' + input.value.trim())
        input.value = ''
        open.className = 'jm-box jm-liked'
        open.textContent = '评论 ' + comments[i].length
        draw()
      }
      input.onkeydown = (e) => {
        if (e.key === 'Enter' && !e.isComposing) send.click()
      }
      draw()
    })
    if (texture && i === 1) {
      open.textContent = '评论'
      open.classList.add('jm-liked')
    }
  })
  box('div', 16, 944, 370, 61, 'jm-video-info', '本地样例 · 仅在当前页面保留操作')
}
