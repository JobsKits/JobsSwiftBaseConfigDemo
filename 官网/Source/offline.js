import { Euler, Vector3, PerspectiveCamera } from 'three'
import './offline.css'

const pages = {
  JobsSandboxDemoVC: ['沙箱 / 逻辑目录隔离', sandbox],
  WCDBDemoVC: ['WCDB', database],
  JobsScreenshotProtectionDemoVC: ['禁止截屏', protection],
  JobsCallKitDemoVC: ['CallKit · PushKit', callKit],
  JobsWebSocketDemoVC: ['WebSocket 双向通信', socket],
  JobsDebugPanelDemoVC: ['JobsDebugPanel', debug],
  UnityDemoVC: ['Unity', unity],
  BaseWebViewDemoVC: ['WebView', web],
  HKLocalRecordVC: ['本地录制到系统相册', media],
  HKLiveVC: ['📺 直播推流', media],
  PNPlayerDemoVC: ['📹 播放器 @PNPlayer', media],
}
export const offlineIds = Object.keys(pages)
const clock = (s) => Math.floor(s / 60) + ':' + String(Math.floor(s % 60)).padStart(2, '0')

// These pages mirror the controller layouts without mounting an engine,
// connecting to a service or copying any original device or account values.
export function offline(root, id) {
  if (!Object.hasOwn(pages, id)) return () => {}
  const layer = document.createElement('div')
  layer.className = 'jso'
  root.append(layer)
  function add(tag, x, y, w, h, text = '', cls = '') {
    const el = document.createElement(tag)
    el.className = 'jso-el ' + cls
    Object.assign(el.style, { left: x + 'px', top: y + 'px', width: w + 'px', height: h + 'px' })
    el.textContent = text
    layer.append(el)
    return el
  }
  function btn(x, y, w, h, text, fn, cls = '') {
    const button = add('button', x, y, w, h, text, cls)
    button.type = 'button'
    button.onclick = fn
    return button
  }
  function input(x, y, w, h, label, value) {
    const field = add('input', x, y, w, h)
    field.autocomplete = 'off'
    field.ariaLabel = label
    field.placeholder = label
    field.value = value
    return field
  }
  const timers = new Set()
  function once(fn, ms = 500) {
    const token = setTimeout(() => {
      timers.delete(token)
      fn()
    }, ms)
    timers.add(token)
    return token
  }
  function toast(message) {
    layer.querySelector('.jso-toast')?.remove()
    const el = add('output', 20, 626, 362, 66, message, 'jso-toast')
    once(() => el.remove(), 2200)
  }
  const [title, draw] = pages[id]
  const bar = add('div', 0, 0, 402, 54)
  bar.style.background = 'url("./Media/Screens/JobsSwiftCalendarDemoVC.webp") 0 0 /402px 874px no-repeat'
  add('span', 32, 55, 43, 46, '返回', 'jso-back')
  add('h3', 75, 55, 252, 46, title, 'jso-title')
  add('span', 331, 55, 54, 46, '模拟', 'jso-badge')
  add('i', 132, 860, 138, 5, '', 'jso-bar')
  const done = draw({ id, add, btn, input, once, toast })
  return () => {
    done?.()
    timers.forEach(clearTimeout)
    layer.remove()
  }
}

function sandbox({ add, btn }) {
  let name = 'module-a',
    n = 0
  const drafts = new Map()
  add(
    'p',
    16,
    111,
    370,
    64,
    '同一 App 容器中的 module-a / module-b 各有一份草稿。写入后切换读取，测试 ../ 越界与清空当前模块。',
  )
  const namespace = add('div', 16, 455, 370, 164, '', 'jso-log')
  const output = add('output', 16, 632, 370, 188, '', 'jso-log')
  const rows = [
    '切换到 module-b',
    '写入当前模块草稿',
    '重新读取当前模块',
    '测试拒绝：../module-b/draft.txt',
    '清空当前模块草稿',
  ]
  function update(note = '') {
    buttons[0].textContent = '切换到 ' + (name === 'module-a' ? 'module-b' : 'module-a')
    namespace.textContent =
      '当前命名空间：' +
      name +
      '\n\nApplication Support / JobsMicroAppLab / ' +
      name +
      '\n\n浏览器内存模拟 · 离开后清空'
    output.textContent =
      (note ? note + '\n\n' : '') + name + '：' + (drafts.get(name) || '暂无草稿。点击写入后再读取。')
  }
  const buttons = rows.map((text, i) =>
    btn(16, 178 + i * 54, 370, 44, text, () => {
      if (!i) name = name === 'module-a' ? 'module-b' : 'module-a'
      if (i === 1) drafts.set(name, '草稿 #' + ++n + '，保存于 ' + new Date().toLocaleTimeString())
      if (i === 4) drafts.delete(name)
      update(
        ['已切换模块', '写入成功 · draft.txt', '重新读取', '拒绝访问其他模块的草稿', '已清空当前模块'][i],
      )
    }),
  )
  update()
}

function database({ add, btn, toast }) {
  const rows = []
  let serial = 0
  add('small', 20, 88, 362, 20, '腾讯数据库 · SQLite + SQLCipher', 'jso-center')
  btn(
    16,
    110,
    370,
    68,
    '数据库路径：示例容器 / Documents / demo.sqlite     ⧉',
    () => toast('浏览器模拟 · 未打开沙箱或系统剪贴板'),
    'jso-path',
  )
  const out = add('output', 16, 302, 370, 520, '等待数据库操作', 'jso-log')
  const show = (header, items = []) => (out.textContent = [header, ...items].join('\n'))
  btn(16, 190, 181, 44, '插入一行', () => {
    const row = '#' + ++serial + '　Demo　' + new Date().toLocaleTimeString()
    rows.unshift(row)
    show('已插入一条记录', [row])
  })
  btn(205, 190, 181, 44, '查询最近20条数据', () =>
    show(rows.length ? '最近查询结果' : '没有查询到记录', rows.slice(0, 20)),
  )
  btn(16, 242, 370, 44, '清空数据库', () => {
    rows.length = 0
    show('数据库已清空')
  })
}

function protection({ add, btn }) {
  let enabled = true
  add('div', 20, 120, 362, 250, '敏感内容安全区\n\n演示卡片 · SWIFT\n示例编号：0000', 'jso-card')
  const description = add('small', 23, 382, 356, 59, '', 'jso-center')
  const toggle = btn(
    95,
    451,
    212,
    44,
    '临时关闭保护',
    () => {
      enabled = !enabled
      toggle.textContent = enabled ? '临时关闭保护' : '重新开启保护'
      preview.hidden = true
      update()
    },
    'jso-plain',
  )
  const preview = add('div', 36, 590, 330, 170, '', 'jso-card')
  preview.hidden = true
  btn(
    90,
    510,
    222,
    44,
    '点击模拟截屏',
    () => {
      preview.hidden = false
      preview.style.background = enabled ? '#121218' : '#5d56df'
      preview.textContent = enabled ? '模拟截屏结果 · 内容已遮挡' : '演示卡片 · SWIFT\n示例编号：0000'
    },
    'jso-primary',
  )
  function update() {
    description.textContent =
      (enabled ? '开启保护 · 预览时遮挡演示卡片。' : '保护已关闭 · 预览时保留演示卡片。') +
      '\n网页不拦截实际截图，也不写入相册。'
  }
  update()
}

function callKit({ add, btn }) {
  const guide =
    '点按来电按钮后，网页会模拟系统来电界面。练习只记录接听、挂断和静音操作，不拨号，不采集声音。\n\n' +
    '仅在本机模拟载荷，无需推送证书，不会发送真实推送。有效样本模拟来电，过期样本直接拒绝。本机演示通话最多持续 30 秒。'
  const details = add('output', 25, 129, 352, 449, guide)
  details.dataset.testid = 'jobs.callkit.status'
  Object.assign(details.style, { fontSize: '17px', lineHeight: '1.2', userSelect: 'text', overflow: 'auto' })
  function control(name, y, height, title, tap) {
    const el = btn(20, y, 362, height, title, tap)
    el.dataset.testid = 'jobs.callkit.' + name
    Object.assign(el.style, { fontSize: '16px', fontWeight: '500', borderRadius: '12px', color: '#000' })
    return el
  }

  let timeout,
    phase = 'idle'
  const call = control('call', 598, 48, '', () => (phase === 'idle' ? incoming() : finish()))
  const valid = control('valid', 656, 46, '模拟有效 VoIP 来电', incoming)
  const expired = control('expired', 712, 46, '模拟过期 VoIP 来电', () => show('邀请已过期，已拒绝'))
  // 基座的 UIBackgroundModes 只有 audio，注册入口仅展示真机配置提示。
  control('voip', 768, 52, '注册 VoIP 推送', () => show('请在签名的真机工程启用推送和后台 VoIP。'))

  // 以屏内控件代替系统来电面板，不访问通话、推送或麦克风接口。
  const panel = add('div', 20, 416, 362, 152)
  Object.assign(panel.style, { borderRadius: '24px', background: '#242428', color: 'white' })
  const caller = add('strong', 16, 16, 330, 25, '本机来电练习', 'jso-center')
  const state = add('span', 16, 43, 330, 22, '', 'jso-center')
  const hangup = btn(16, 86, 158, 48, '拒接', () => finish(), 'jso-danger')
  const answer = btn(188, 86, 158, 48, '接听', answerOrMute, 'jso-confirm')
  panel.append(caller, state, hangup, answer)
  function show(message) {
    details.textContent = message ? message + '\n\n' + guide : guide
    details.scrollTop = 0
  }
  function update(next, message) {
    phase = next
    const on = phase !== 'idle'
    panel.hidden = !on
    hangup.textContent = phase === 'ringing' ? '拒接' : '挂断'
    answer.textContent = phase === 'ringing' ? '接听' : phase === 'muted' ? '取消静音' : '静音'
    state.textContent = on ? message : ''
    details.style.height = on ? '267px' : '449px'
    valid.disabled = expired.disabled = on
    call.textContent = on ? '结束通话' : '演示系统来电'
    call.style.color = 'white'
    call.style.background = on ? '#ff3b30' : '#0088ff'
    show(message)
  }
  function incoming() {
    if (phase !== 'idle') return
    update('ringing', '等待接听')
    timeout = setTimeout(() => finish('已到 30 秒，演示结束'), 30000)
  }
  function answerOrMute() {
    if (phase === 'idle') return
    if (phase === 'connected') update('muted', '已静音')
    else update('connected', '已接听')
  }
  function finish(message = '已结束') {
    clearTimeout(timeout)
    if (panel.contains(document.activeElement)) call.focus({ preventScroll: true })
    update('idle', message)
  }
  update('idle')
  return () => clearTimeout(timeout)
}

function socket({ add, btn, input, once }) {
  let online = false,
    attempt = 0
  const endpoint = input(16, 113, 370, 44, '本地示例地址', 'mock://swift/echo')
  const connect = btn(
    16,
    167,
    116,
    42,
    '连接',
    () => {
      if (!endpoint.value.trim()) {
        write('请填写演示地址')
        return
      }
      const current = ++attempt
      write('本地模拟 · 正在连接')
      connect.disabled = true
      status.textContent = '状态：连接中…'
      once(() => {
        if (current === attempt) {
          online = true
          paint()
          write('示例回环已就绪')
        }
      })
    },
    'jso-primary',
  )
  const close = btn(
    143,
    167,
    116,
    42,
    '断开',
    () => {
      attempt++
      online = false
      paint()
      write('主动断开连接')
    },
    'jso-danger',
  )
  const send = btn(
    270,
    167,
    116,
    42,
    '发送',
    () => {
      if (!online) return
      const msg = message.value.trim()
      if (!msg) {
        write('请输入消息')
        return
      }
      const current = attempt
      write('→ ' + msg)
      once(() => {
        if (attempt === current) write('← ' + msg)
      }, 240)
    },
    'jso-confirm',
  )
  const message = input(16, 219, 370, 44, '输入要发送的文本消息', 'Hello WebSocket')
  message.onkeydown = (e) => {
    if (e.key === 'Enter') send.click()
  }
  const status = add('div', 16, 275, 370, 27)
  const log = add('output', 16, 310, 370, 514, '操作日志 · 仅在网页内回显', 'jso-log')
  function write(text) {
    log.textContent += '\n' + text
    log.scrollTop = log.scrollHeight
  }
  function paint() {
    status.textContent = '状态：' + (online ? '已连接 · 本地模拟' : '未连接')
    connect.disabled = endpoint.disabled = online
    close.disabled = send.disabled = !online
  }
  paint()
}

function debug({ add, btn, once }) {
  const choices = ['本地 Mock', '公共测试', '联调测试']
  let current = 0,
    ticket = 0
  const env = add('strong', 17, 117, 368, 23, choices[0])
  add('small', 17, 141, 368, 31, '网页只切换示例数据，不发送请求')
  btn(
    17,
    179,
    368,
    75,
    '打开调试面板\n环境切换及自定义功能入口          ›',
    () => (panel.hidden = false),
    'jso-flat',
  )
  btn(17, 254, 368, 85, '重新请求当前环境 /get\n切换环境后自动重新请求', refresh, 'jso-flat')
  add('strong', 17, 353, 368, 26, '请求结果')
  const result = add('output', 17, 382, 368, 186, '', 'jso-log')
  const panel = add('div', 16, 402, 370, 363, '', 'jso-sheet')
  const header = document.createElement('strong')
  header.textContent = '环境切换'
  panel.append(header)
  choices.concat(['查看当前环境', '关闭']).forEach((name, i) => {
    const entry = document.createElement('button')
    entry.textContent = name
    entry.onclick = () => {
      if (i < 3) {
        current = i
        refresh()
      }
      if (i === 3) {
        header.textContent = '当前环境 · ' + choices[current]
        return
      }
      panel.hidden = true
    }
    panel.append(entry)
  })
  panel.hidden = true
  btn(336, 672, 48, 48, '⚙', () => (panel.hidden = false), 'jso-float')
  function refresh() {
    const selected = ++ticket
    env.textContent = choices[current]
    header.textContent = '环境切换'
    result.textContent = '读取本地响应…'
    once(() => {
      if (ticket === selected)
        result.textContent =
          '本地演示 · GET /get\n\n' + JSON.stringify({ environment: choices[current], mock: true }, null, 2)
    }, 330)
  }
  refresh()
}

function web({ add, btn }) {
  add('strong', 16, 126, 372, 35, 'BaseWebView · JS ↔ Native')
  const labels = ['JS→Native ping()', 'JS→Native openAlert()', '禁用选择 ON', '禁用选择 OFF']
  const text = add(
    'div',
    16,
    288,
    370,
    85,
    '这是工程内置网页的离线示例。\n长按或拖动这段文字，观察选择行为。',
  )
  text.style.userSelect = 'text'
  const out = add('output', 16, 386, 370, 315, '[event] nativeReady · 本地模拟', 'jso-log')
  const panel = add('div', 62, 333, 278, 150, 'JS 请求原生 Alert', 'jso-sheet')
  const dismiss = document.createElement('button')
  dismiss.textContent = '确定'
  dismiss.onclick = () => (panel.hidden = true)
  panel.append(dismiss)
  panel.hidden = true
  labels.forEach((s, i) =>
    btn(
      16 + (i % 2) * 186,
      165 + Math.floor(i / 2) * 52,
      181,
      44,
      s,
      () => {
        if (i === 1) panel.hidden = false
        if (i >= 2) text.style.userSelect = i === 2 ? 'none' : 'text'
        out.textContent +=
          '\n[reply] ' +
          ['ping → pong', 'openAlert → OK', 'toggleSelection → true', 'toggleSelection → false'][i]
        out.scrollTop = out.scrollHeight
      },
      'jso-html',
    ),
  )
}

// Perspective projection uses Three.js vectors. Drawing a small number of faces on
// Canvas keeps the preview available on machines without WebGL and within CSS3D.
function unity({ add, input, btn }) {
  const canvas = add('canvas', 51, 287, 300, 300, '', 'jso-unity')
  canvas.width = canvas.height = 600
  const ctx = canvas.getContext('2d')
  ctx.scale(2, 2)
  const camera = new PerspectiveCamera(47, 1, 0.1, 100)
  camera.position.z = 5.3
  camera.updateMatrixWorld()
  const points = Array.from(
    { length: 8 },
    (_, i) => new Vector3(i & 1 ? 1 : -1, i & 2 ? 1 : -1, i & 4 ? 1 : -1),
  )
  const faces = [
    [0, 1, 3, 2],
    [4, 5, 7, 6],
    [0, 1, 5, 4],
    [2, 3, 7, 6],
    [0, 2, 6, 4],
    [1, 3, 7, 5],
  ]
  const colors = ['#f26a38', '#2f7ce7', '#2659b8', '#ff9d5a', '#86cbff', '#9b6ee8']
  let yaw = 0.64,
    pitch = 0.45,
    dragging = false,
    x,
    y,
    deadline = 0,
    frame
  add(
    'p',
    24,
    608,
    354,
    84,
    'Unity 仅在真机运行。此处用 Three.js 演示启动、倒计时与隐藏。拖动方块可旋转视角。',
    'jso-warn',
  )
  const duration = input(121, 708, 160, 36, '自动关闭时间（秒）', '3')
  duration.inputMode = 'decimal'
  duration.style.textAlign = 'center'
  const go = btn(
    121,
    760,
    160,
    44,
    '开始 Unity',
    () => {
      if (deadline) {
        stop()
        return
      }
      if (!Number.isFinite(+duration.value) || +duration.value <= 0) duration.value = '3'
      deadline = performance.now() + 1000 * +duration.value
      canvas.hidden = false
      go.textContent = '暂停并隐藏'
      draw()
    },
    'jso-danger',
  )
  canvas.hidden = true
  canvas.onpointerdown = (e) => {
    dragging = true
    canvas.setPointerCapture(e.pointerId)
    x = e.offsetX
    y = e.offsetY
  }
  canvas.onpointermove = (e) => {
    if (!dragging) return
    yaw += (e.offsetX - x) / 90
    pitch += (e.offsetY - y) / 90
    x = e.offsetX
    y = e.offsetY
  }
  canvas.onlostpointercapture = () => (dragging = false)
  function stop() {
    cancelAnimationFrame(frame)
    deadline = 0
    canvas.hidden = true
    go.textContent = '开始 Unity'
  }
  const reduce = matchMedia('(prefers-reduced-motion: reduce)').matches
  function draw() {
    const left = deadline - performance.now()
    if (left <= 0) {
      stop()
      return
    }
    if (!dragging && !reduce) yaw += 0.009
    const rot = new Euler(pitch, yaw, 0, 'YXZ')
    const pts = points.map((p) => p.clone().applyEuler(rot).project(camera))
    ctx.fillStyle = '#11203c'
    ctx.fillRect(0, 0, 300, 300)
    const ordered = faces
      .map((face, i) => ({ face, i, z: face.reduce((total, j) => total + pts[j].z, 0) }))
      .sort((a, b) => b.z - a.z)
    for (const { face, i } of ordered) {
      ctx.beginPath()
      face.forEach((j) => ctx.lineTo(150 + pts[j].x * 140, 150 - pts[j].y * 140))
      ctx.closePath()
      ctx.fillStyle = colors[i]
      ctx.fill()
      ctx.strokeStyle = 'white'
      ctx.stroke()
    }
    ctx.fillStyle = 'white'
    ctx.font = '14px system-ui'
    ctx.textAlign = 'center'
    ctx.fillText('Three.js · ' + (left / 1000).toFixed(1) + ' s', 150, 282)
    frame = requestAnimationFrame(draw)
  }
  return stop
}

function media({ add, btn, id }) {
  const live = id === 'HKLiveVC',
    video = id === 'PNPlayerDemoVC'
  const sample = add('div', 0, 101, 402, 740, '', 'jso-feed')
  const poster = document.createElement('div')
  poster.style.background =
    'url("./Media/Screens/JobsMediaGridDemoVC.webp") -140px -1330px / 2814px 6118px no-repeat'
  sample.append(poster)
  let active = false,
    front = false,
    elapsed = 0,
    start = 0,
    yaw = 0,
    drag,
    frame
  const caption = add('output', 20, video ? 677 : live ? 707 : 659, 362, 44, '', 'jso-media-label')
  function paint() {
    poster.style.transform =
      'translateX(' + (-175 + yaw + Math.sin(elapsed / 4) * 32) + 'px) scaleX(' + (front ? -1 : 1) + ')'
    if (video) {
      seek.value = elapsed
      time.textContent = clock(elapsed) + ' / 0:25'
      action.textContent = active ? 'Ⅱ' : '▶'
      caption.textContent = '静音样片 · 拖动画面调整视角'
    } else {
      const name = live ? '推流' : '录制'
      caption.textContent =
        (front ? '前置' : '后置') + ' · ' + (active ? '正在模拟' + name : '模拟预览') + ' · ' + clock(elapsed)
      action.textContent = (active ? '停止' : '开始') + name
      action.ariaPressed = String(active)
    }
  }
  function tick() {
    elapsed = (performance.now() - start) / 1000
    if (video && elapsed >= 25) {
      elapsed = 25
      active = false
    }
    paint()
    if (active) frame = requestAnimationFrame(tick)
  }
  function toggle() {
    active = !active
    cancelAnimationFrame(frame)
    if (active) {
      if (!video || elapsed >= 25) elapsed = 0
      start = performance.now() - elapsed * 1000
      tick()
    } else paint()
  }
  let action, seek, time
  if (video) {
    add('div', 20, 738, 362, 64, '', 'jso-player')
    action = btn(22, 744, 56, 52, '▶', toggle, 'jso-play')
    action.ariaLabel = '播放或暂停样片'
    seek = add('input', 80, 752, 170, 36, '', 'jso-seek')
    seek.type = 'range'
    seek.min = 0
    seek.max = 25
    seek.step = '.05'
    seek.ariaLabel = '播放进度'
    seek.oninput = () => {
      elapsed = +seek.value
      start = performance.now() - elapsed * 1000
      paint()
    }
    time = add('output', 249, 744, 128, 52, '', 'jso-time')
    sample.onpointerdown = (e) => {
      sample.setPointerCapture(e.pointerId)
      drag = e.offsetX - yaw
    }
    sample.onpointermove = (e) => {
      if (drag !== undefined) {
        yaw = Math.max(-120, Math.min(120, e.offsetX - drag))
        paint()
      }
    }
    sample.onlostpointercapture = () => (drag = undefined)
  } else {
    btn(
      339,
      115,
      46,
      46,
      '⇄',
      () => {
        front = !front
        paint()
      },
      'jso-flip',
    ).ariaLabel = '切换镜头'
    action = live
      ? btn(16, 764, 370, 44, '开始推流', toggle, 'jso-danger')
      : btn(157, 720, 88, 88, '开始录制', toggle, 'jso-record')
  }
  paint()
  return () => cancelAnimationFrame(frame)
}
