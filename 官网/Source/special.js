import { goLab } from './common.js'
import './special.css'

const routes = {
  JobsContactIndexDemoVC: contacts,
  JobsHandwritingDemoVC: handwriting,
  LuckyWheelDemoVC: wheel,
  RedPacketRainDemoVC: rain,
  JobsCoreMotionDemoVC: motion,
  SlideToUnlockDemoVC: slide,
  GestureUnlockDemoVC: pattern,
  FTDashboadDemoVC: gauge,
  UIButtonDemoVC: buttons,
  JobsSwiftCalendarDemoVC: calendar,
  JobsSwiftNumberStepperDemoVC: steppers,
  UITextFieldDemoVC: fields,
  JobsSwiftGraphicCaptchaDemoVC: captcha,
  UITextViewDemoVC: textViews,
  ToastDemoVC: toasts,
  UIAlertDemoVC: alerts,
  PhotoAlbumDemoVC: camera,
  JobsNetworkingDemoVC: requests,
  YTKNetworkDemoVC: requests,
  MoyaDemoVC: api,
  AFDemoVC: api,
  RequestAPIDemoVC: request,
  UploadFileDemoVC: request,
  ConcurrentRequestsDemoVC: request,
  DownloadToLocalDemoVC: request,
  GeneralRequestDemoVC: request,
  JobsSwiftCountryCodeCtrlDemoVC: country,
  KeyboardDemoVC: keyboard,
  JobsContextMenuDemoVC: contextMenu,
  JobsControlEventsDemoVC: controls,
  JobsButtonDemoVC: presses,
  JobsWidgetDemoVC: widget,
  JobsViewPushDemoVC: push,
  SafetyPushDemoVC: push,
  JobsSideDrawerDemoVC: push,
  JobsMediaGridDemoVC: grid,
  JobsAsyncMediaGridDemoVC: grid,
  JobsAudioRecorderDemoVC: audio,
  JobsVoicePlaybackDemoVC: voice,
  LiveCommentDemoVC: comments,
  JobsRandomNumberDemoVC: random,
  JobsIconfontTextFontDemoVC: font,
  UIButtonBackgroundColorDemoVC: enable,
  LocalNotificationDemoVC: notification,
  JobsAppJumpDemoVC: jump,
  JobsRustOCRDemoVC: ocr,
  JobsRemoteDemoVC: remote,
  JobsARKitDemoVC: ar,
  CoreTextLearningDemoVC: layout,
  JobsDeviceGuardDemoVC: guard,
  JobsBluetoothDemoVC: bluetooth,
  JobsSceneDelegateDemoVC: scene,
  JobsMotionAppIconDemoVC: appicon,
  JobsScreenshotTipsDemoVC: shot,
  JobsLandscapeSwitchDemoVC: orientation,
  JobsClipboardCueDemoVC: clipboard,
}
export const specialIds = Object.keys(routes)
const clamp = (n, min, max) => Math.min(max, Math.max(min, n))
const reduce = () => matchMedia('(prefers-reduced-motion: reduce)').matches
const style = (el, rules) => Object.assign(el.style, rules)
const key = 'jobs.swift.lab.ink'

// Coordinates are UIKit points, local to the CSS3DObject. Pointer offsets remain
// in this space even while the model is tilted or the viewport is resized.
export function special(root, id) {
  if (!Object.hasOwn(routes, id)) return () => {}
  root.querySelectorAll('.hot').forEach((e) => e.remove())
  const layer = document.createElement('div')
  layer.className = 'jss-lab'
  root.append(layer)
  const timers = new Set()
  function later(fn, ms) {
    const timer = setTimeout(() => {
      timers.delete(timer)
      fn()
    }, ms)
    timers.add(timer)
    return timer
  }
  function box(tag, x, y, w, h, text = '', cn = '') {
    const el = document.createElement(tag)
    el.className = 'jss-box ' + cn
    style(el, { left: x + 'px', top: y + 'px', width: w + 'px', height: h + 'px' })
    if (text) el.textContent = text
    layer.append(el)
    return el
  }
  function button(x, y, w, h, label, action, cn = '') {
    const el = box('button', x, y, w, h, '', cn)
    el.type = 'button'
    el.ariaLabel = label
    el.onclick = action
    return el
  }
  function canvas(x, y, w, h) {
    const el = box('canvas', x, y, w, h)
    el.width = w * 2
    el.height = h * 2
    const ctx = el.getContext('2d')
    ctx.scale(2, 2)
    return ctx
  }
  function toast(text) {
    layer.querySelector('.jss-toast')?.remove()
    const bar = box('output', 24, 670, 354, 46, text, 'jss-toast')
    later(() => bar.remove(), 2200)
  }
  routes[id]({ id, root, box, button, canvas, toast, later })
  return () => {
    timers.forEach(clearTimeout)
    layer.getAnimations({ subtree: true }).forEach((a) => a.cancel())
    layer.remove()
  }
}

function drag(el, start, move, finish = () => {}) {
  el.style.touchAction = 'none'
  let pointer
  el.onpointerdown = (e) => {
    if (e.button !== 0 || pointer !== undefined) return
    pointer = e.pointerId
    el.setPointerCapture(pointer)
    start(e.offsetX, e.offsetY)
  }
  el.onpointermove = (e) => {
    if (pointer === e.pointerId) move(e.offsetX, e.offsetY)
  }
  el.onlostpointercapture = (e) => {
    if (pointer !== e.pointerId) return
    pointer = undefined
    finish()
  }
}

function contacts({ box, toast }) {
  const firstColors = [0, 1, 0, 2, 3, 1, 1, 3, 4]
  let ordinal = 0
  const rows = [
    'Alice Lin|Amelia Zheng',
    'Beatrice Lou|Benjamin Wu',
    '陈小雨|Caroline Zhao|Christopher Lau',
    'Daisy Young|Dylan Xu',
    'Eleanor Han|Ethan Sun',
    'Faye Wang|Felix Chen',
    'George Ho|Grace Fang',
    'Hannah Lee|Henry Du',
    'Iris Yu|Isaac Zhou',
    'Jonah Wei|Julia Song',
    'Katherine Yuan|Kevin Cao',
    '李梅|Lena Hu|Lucas Bai',
    'Mia Gu|Miles Li',
    'Nina Luo|Noah Qiu',
    'Olivia Ma|Owen Pan',
    'Penny Wu|Peter Huang',
    'Quentin Jin|Quinn Tian',
    'Rita Mu|Ryan Mo',
    'Samuel Wen|Sarah Gao',
    'Theo Yun|Tina Shi',
    'Uma Tong|Uriah Zhu',
    'Vera Fang|Victor Cai',
    '王小明|Wendy Pan|William Lu',
    'Xavier Chen|Xenia Xu',
    'Yara Zou|Yvonne Du',
    '张悦|Zion Lam|Zoe Liu',
    '123 Studio|👩🏽‍💻 Studio',
  ]
  const letters = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ#'
  const list = box('div', 0, 101, 402, 739, '', 'jss-list')
  const rail = box('div', 364, 281, 34, 378, '', 'jss-letters')
  const headers = rows.map((row, i) => {
    const title = document.createElement('h4')
    title.textContent = letters[i]
    list.append(title)
    for (const name of row.split('|')) {
      const entry = document.createElement('button')
      const avatar = document.createElement('b')
      avatar.textContent = Array.from(name)[0]
      const color = ['#af3447', '#1b7573', '#70529b', '#236da6', '#936712']
      avatar.style.background =
        color[firstColors[ordinal++] ?? (name.codePointAt(0) + name.length) % color.length]
      entry.append(avatar, name)
      entry.onclick = () => toast(name)
      list.append(entry)
    }
    const target = document.createElement('button')
    target.textContent = letters[i]
    target.onclick = () => (list.scrollTop = title.offsetTop)
    rail.append(target)
    return title
  })
  let previous = -1
  function scroll(x, y) {
    const index = clamp(Math.floor(y / 14), 0, 26)
    if (previous === index) return
    previous = index
    list.scrollTop = headers[index].offsetTop
    rail.dataset.active = letters[index]
  }
  drag(rail, scroll, scroll, () => {
    previous = -1
    delete rail.dataset.active
  })
}

function handwriting({ button, canvas, toast }) {
  const ctx = canvas(21, 168, 360, 603)
  ctx.canvas.style.borderRadius = '15px'
  ctx.canvas.ariaLabel = '手写板'
  ctx.lineWidth = 3
  ctx.lineCap = 'round'
  ctx.lineJoin = 'round'
  try {
    const url = localStorage.getItem(key)
    if (url?.startsWith('data:image/png;base64,')) {
      const img = new Image()
      img.onload = () => ctx.drawImage(img, 0, 0, 360, 603)
      img.src = url
    }
  } catch {}
  drag(
    ctx.canvas,
    (x, y) => {
      ctx.beginPath()
      ctx.moveTo(x, y)
      ctx.lineTo(x + 0.01, y)
      ctx.stroke()
    },
    (x, y) => {
      ctx.lineTo(x, y)
      ctx.stroke()
      ctx.beginPath()
      ctx.moveTo(x, y)
    },
  )
  button(120, 778, 162, 58, '清空手写板', () => {
    ctx.clearRect(0, 0, 360, 603)
    try {
      localStorage.removeItem(key)
    } catch {}
    toast('已清空手写板')
  })
  button(
    326,
    56,
    62,
    44,
    '保存笔迹',
    () => {
      try {
        localStorage.setItem(key, ctx.canvas.toDataURL())
        toast('已保存在当前浏览器')
      } catch {
        toast('浏览器未允许保存笔迹')
      }
    },
    'jss-save',
  ).textContent = '保存'
}

function wheel({ root, box, button, toast }) {
  const disc = box('div', 50, 286, 302, 302)
  let rotation
  const ink = box('div', 171, 407, 60, 60, '点我\n抽奖', 'jss-center')
  const start = button(171, 407, 60, 60, '点我抽奖', spin)
  style(disc, {
    background:
      'white url("' + root.querySelector('img.shot').src + '") -50px -286px / 402px 874px no-repeat',
    cursor: 'pointer',
    borderRadius: '50%',
  })
  const sectors = ['二等奖', '三等奖', '谢谢参与', '一等奖']
  let angle = 0,
    active = false
  function prize(theta) {
    return sectors[Math.floor(((((theta - angle) % 360) + 360) % 360) / 90)]
  }
  function spin() {
    if (active) return
    active = true
    start.disabled = true
    ink.textContent = '抽奖中'
    const previous = angle
    angle += 360 * 5 + 45 + ((Math.random() * 4) | 0) * 90 - (previous % 90)
    rotation?.cancel()
    const anim = (rotation = disc.animate(
      [{ transform: 'rotate(' + previous + 'deg)' }, { transform: 'rotate(' + angle + 'deg)' }],
      { duration: reduce() ? 40 : 3500, easing: 'cubic-bezier(.08,.50,.19,1)', fill: 'forwards' },
    ))
    anim.onfinish = () => {
      toast('抽奖结果 · ' + prize(0))
      ink.textContent = '点我\n抽奖'
      start.disabled = active = false
    }
  }
  disc.onclick = (e) => {
    if (!active) toast(prize((Math.atan2(e.offsetY - 151, e.offsetX - 151) * 180) / Math.PI))
  }
}

function rain({ button, box, later, toast }) {
  let score = 0,
    playing = false,
    round = 0
  const counter = box('div', 111, 110, 180, 37, '已抢到:0个', 'jss-counter')
  const go = button(
    121,
    763,
    160,
    45,
    '开始红包雨',
    () => {
      playing = !playing
      round++
      if (playing) {
        score = 0
        counter.textContent = '已抢到:0个'
        spawn(round, 36)
      } else end()
      go.textContent = playing ? '停止红包雨' : '开始红包雨'
    },
    'jss-rain',
  )
  go.textContent = '开始红包雨'
  function end() {
    playing = false
    counter.parentElement.querySelectorAll('.jss-gift').forEach((e) => e.remove())
    go.textContent = '开始红包雨'
    toast('本轮抢到 ' + score + ' 个红包')
  }
  function spawn(token, n) {
    if (!playing || round !== token) return
    if (!n) {
      later(() => {
        if (round === token) end()
      }, 3400)
      return
    }
    const packet = button(
      12 + Math.random() * 325,
      150,
      54,
      65,
      '抢红包',
      () => {
        packet.remove()
        counter.textContent = '已抢到:' + ++score + '个'
      },
      'jss-gift',
    )
    packet.textContent = '🧧'
    if (reduce()) packet.style.top = 150 + Math.random() * 490 + 'px'
    else
      packet.animate([{ transform: 'translateY(0)' }, { transform: 'translateY(520px) rotate(24deg)' }], {
        duration: 3300,
        easing: 'ease-in',
        fill: 'forwards',
      })
    later(() => packet.remove(), 3300)
    later(() => spawn(token, n - 1), 320)
  }
}

function motion({ root, box, button }) {
  const tile = box('div', 145, 318, 112, 159)
  style(tile, {
    background:
      'white url("' + root.querySelector('img.shot').src + '") -145px -318px / 402px 874px no-repeat',
    borderRadius: '23px',
    pointerEvents: 'none',
  })
  box('div', 82, 216, 290, 64, '在圆盘上拖动，模拟手机倾斜\n仅使用指针，不读取传感器', 'jss-hint')
  const intensity = box('div', 34, 518, 332, 32, '', 'jss-score')
  const values = [17, 143, 270].map((x) => box('div', x + 10, 636, 92, 35, '0.0°', 'jss-value'))
  const speed = box('div', 29, 723, 332, 30, '', 'jss-score')
  function update(x, y) {
    const roll = clamp((x - 110) * 0.5, -60, 60),
      pitch = clamp((110 - y) * 0.5, -60, 60)
    const yaw = (roll * pitch) / 120
    tile.style.transform =
      'perspective(440px) rotateX(' + pitch + 'deg) rotateY(' + roll + 'deg) rotateZ(' + yaw + 'deg)'
    values.forEach((el, i) => (el.textContent = [roll, pitch, yaw][i].toFixed(1) + '°'))
    const percent = Math.min(100, Math.round(Math.hypot(roll, pitch) * 1.4))
    intensity.textContent = '动作强度 ' + percent + '%'
    intensity.style.background =
      'linear-gradient(90deg,#007aff ' + percent + '%,#d0d0d5 0) 0 100%/100% 6px no-repeat #f2f2f7'
    speed.textContent =
      'x: ' + (pitch / 50).toFixed(2) + '    y: ' + (roll / 50).toFixed(2) + '    z: ' + (yaw / 50).toFixed(2)
  }
  update(110, 110)
  const target = box('div', 91, 288, 220, 220)
  target.style.cursor = 'move'
  drag(target, update, update)
  button(16, 781, 370, 46, '复位', () => update(110, 110), 'jss-zero').textContent = '◎  复位'
}

function slide({ box, button, later, toast }) {
  const track = button(
    71,
    409,
    260,
    56,
    '滑动以解锁',
    (e) => {
      if (e.detail === 0) done()
    },
    'jss-track',
  )
  const thumb = box('div', 75, 411, 52, 52, '›', 'jss-thumb')
  let dx = 0,
    locked = true
  function reset() {
    locked = true
    dx = 0
    track.textContent = '滑动以解锁'
    track.style.background = '#e5e5ea'
    thumb.style.transform = 'translateX(0)'
  }
  function done() {
    if (!locked) return
    locked = false
    track.style.background = '#c9f0d3'
    thumb.style.transform = 'translateX(200px)'
    track.textContent = '已解锁'
    toast('解锁成功')
    later(reset, 1800)
  }
  reset()
  drag(
    track,
    () => {},
    (x) => {
      if (!locked) return
      dx = clamp(x - 26, 0, 200)
      thumb.style.transform = 'translateX(' + dx + 'px)'
    },
    () => {
      if (locked) dx > 174 ? done() : reset()
    },
  )
}

function pattern({ canvas, button, box, later }) {
  const ctx = canvas(56, 220, 290, 290)
  let pending = '',
    saved = '',
    check = false,
    path = []
  const title = box('div', 10, 145, 382, 42, '请设置演示手势（至少 4 个点）', 'jss-pattern')
  const center = (i) => [57 + (i % 3) * 88, 57 + Math.floor(i / 3) * 88]
  function draw() {
    ctx.clearRect(0, 0, 290, 290)
    ctx.strokeStyle = '#007aff'
    ctx.lineWidth = 3
    ctx.beginPath()
    for (const id of path) ctx.lineTo(...center(id))
    ctx.stroke()
    path.forEach((id) => {
      ctx.beginPath()
      ctx.arc(...center(id), 24, 0, Math.PI * 2)
      ctx.fillStyle = '#007aff'
      ctx.fill()
    })
  }
  function add(x, y) {
    for (let i = 0; i < 9; i++) {
      const [u, v] = center(i)
      if (Math.hypot(u - x, v - y) > 29 || path.includes(i)) continue
      if (path.length) {
        const last = path.at(-1)
        const [lx, ly] = center(last)
        const mid = (i + last) / 2
        if (
          (lx === u || ly === v || Math.abs(lx - u) === Math.abs(ly - v)) &&
          Number.isInteger(mid) &&
          !path.includes(mid)
        )
          path.push(mid)
      }
      path.push(i)
      draw()
    }
  }
  function complete() {
    const code = path.join('')
    if (code.length < 4) title.textContent = '至少连接 4 个点'
    else if (check) title.textContent = code === saved ? '解锁成功' : '手势错误，请重试'
    else if (!pending) {
      pending = code
      title.textContent = '请再绘制一次进行确认'
    } else if (code !== pending) {
      pending = ''
      title.textContent = '两次不一致，请重新设置'
    } else {
      saved = code
      pending = ''
      setMode(true)
      title.textContent = '手势已设置，请验证'
    }
    const last = path
    later(() => {
      if (last === path) {
        path = []
        draw()
      }
    }, 650)
  }
  const set = button(124, 110, 77, 33, '设置手势', () => setMode(false), 'jss-mode')
  const verify = button(201, 110, 77, 33, '验证手势', () => setMode(true), 'jss-mode')
  function setMode(enabled) {
    check = enabled && !!saved
    path = []
    pending = ''
    draw()
    set.ariaPressed = String(!check)
    verify.ariaPressed = String(check)
    title.textContent = check ? '请绘制手势进行验证' : '请先设置演示手势（至少 4 个点）'
  }
  set.textContent = '设置 / 重置'
  verify.textContent = '验证'
  setMode(false)
  drag(
    ctx.canvas,
    (x, y) => {
      path = []
      draw()
      add(x, y)
    },
    add,
    complete,
  )
  button(131, 557, 140, 44, '清除 / 重来', () => setMode(false))
  ;[
    [0, 1, 2, 5, 8],
    [0, 3, 6, 7, 8],
    [0, 4, 8, 5, 2],
  ].forEach((a, i) => {
    button(14 + 128 * i, 799, 116, 46, '示例 ' + (i + 1), () => {
      path = a.slice()
      draw()
      complete()
    })
  })
}

function gauge({ canvas, box }) {
  const ctx = canvas(80, 120, 242, 211)
  const slider = box('input', 20, 389, 362, 45, '', 'jss-range')
  slider.type = 'range'
  slider.ariaLabel = '仪表盘进度'
  slider.value = '44'
  const from = 0.75 * Math.PI,
    arc = 1.5 * Math.PI
  function paint() {
    const v = Number(slider.value)
    const angle = from + (arc * v) / 100
    ctx.fillStyle = 'white'
    ctx.fillRect(0, 0, 242, 211)
    function stroke(color, width, start, end, rad = 104) {
      ctx.strokeStyle = color
      ctx.lineWidth = width
      ctx.lineCap = 'round'
      ctx.beginPath()
      ctx.arc(121, 120, rad, start, end)
      ctx.stroke()
    }
    stroke('#d1d1d1', 16, from, from + arc)
    if (v > 0) stroke('#2ca64d', 16, from, angle)
    ctx.lineWidth = 2
    ctx.strokeStyle = '#757575'
    function line(theta, a, b) {
      ctx.beginPath()
      ctx.moveTo(121 + Math.cos(theta) * a, 120 + Math.sin(theta) * a)
      ctx.lineTo(121 + Math.cos(theta) * b, 120 + Math.sin(theta) * b)
      ctx.stroke()
    }
    for (let i = 0; i <= 10; i++) line(from + (arc * i) / 10, 106, 114)
    ctx.strokeStyle = '#000'
    ctx.lineWidth = 3
    line(angle, 44, 84)
    ctx.fillStyle = '#000'
    ctx.beginPath()
    ctx.arc(121, 120, 6, 0, Math.PI * 2)
    ctx.fill()
    ctx.textAlign = 'center'
    ctx.font = '600 18px -apple-system, sans-serif'
    ctx.fillText(v + '%', 121, 149)
    slider.style.setProperty('--level', v + '%')
  }
  slider.oninput = paint
  paint()
}

function buttons({ button, box, toast, root }) {
  const labels = [
    '基础链式',
    'StateProxy',
    '背景色兜底',
    'ContentInsets',
    'imagePlacement',
    '主标题 / 副标题',
    '菜单',
    'Pointer Interaction',
    '删除',
    '切换 selected',
    '旋转动画',
  ]
  let menu
  const regions = [
    [127, 60],
    [199, 40],
    [251, 40],
    [303, 56],
    [372, 56],
    [440, 56],
    [508, 40],
    [560, 40],
    [612, 40],
    [665, 40],
    [789, 40],
  ]
  regions.forEach(([y, h], i) => {
    const key = button(
      16,
      y,
      370,
      h,
      labels[i],
      () => {
        menu?.remove()
        if (i === 6) {
          menu = box('div', 147, 363, 230, 140, '', 'jss-actions')
          for (const action of ['复制', '分享', '删除']) {
            const row = document.createElement('button')
            row.textContent = action
            row.onclick = () => {
              menu.remove()
              toast(action + ' · 本地演示')
            }
            menu.append(row)
          }
        } else if (i === 9) {
          key.ariaPressed = String(key.ariaPressed !== 'true')
          key.textContent = key.ariaPressed === 'true' ? '✓  selected' : ''
          key.style.background = key.textContent ? '#005ec2' : ''
        } else if (i === 10) {
          key.ariaPressed = String(key.ariaPressed !== 'true')
          key.classList.toggle('jss-rotating', key.ariaPressed === 'true')
        } else toast(labels[i] + ' · 已点击')
      },
      'jss-action',
    )
    if (i === 10) {
      const icon = document.createElement('span')
      style(icon, {
        background: 'url("' + root.querySelector('img.shot').src + '") -89px -797px / 402px 874px no-repeat',
      })
      key.append(icon)
    }
  })
}

function calendar({ box, button }) {
  const holidays = {
    '01/01': '新年',
    '05/04': '清明节',
    '01/05': '劳动节',
    '04/06': '端午节',
    '01/10': '国庆节',
    '13/09': '中秋节',
    '25/12': '圣诞节',
    '30/11': '博尼法西奥日',
    '12/06': '独立日',
    '09/04': '勇士日',
    '01/11': '万灵节',
    '30/12': '黎刹日',
  }
  const title = box('div', 14, 119, 374, 48, '', 'jss-month')
  const body = box('div', 10, 207, 382, 289, '', 'jss-dates')
  const label = box('output', 25, 507, 352, 34, '请选择日期', 'jss-date-output')
  const now = new Date()
  const selected = new Set()
  let offset = 0,
    origin = 0
  const change = (delta) => {
    offset = clamp(offset + delta, -12, 12)
    paint()
  }
  const prev = button(18, 118, 54, 48, '上个月', () => change(-1), 'jss-month-toggle')
  const next = button(330, 118, 54, 48, '下个月', () => change(1), 'jss-month-toggle')
  prev.textContent = '‹'
  next.textContent = '›'
  body.onpointerdown = (e) => {
    origin = e.clientX
  }
  body.onpointerup = (e) => {
    if (Math.abs(origin - e.clientX) > 44) change(Math.sign(origin - e.clientX))
  }
  const pad = (n) => String(n).padStart(2, '0')
  function paint() {
    const page = new Date(now.getFullYear(), now.getMonth() + offset, 1)
    prev.disabled = offset === -12
    next.disabled = offset === 12
    title.textContent = page.getFullYear() + '年' + pad(page.getMonth() + 1) + '月'
    body.replaceChildren()
    for (let i = 0; i < 42; i++) {
      const date = new Date(page.getFullYear(), page.getMonth(), 1 - page.getDay() + i)
      const item = document.createElement('button')
      const dd = pad(date.getDate()),
        mm = pad(date.getMonth() + 1),
        day = date.getFullYear() + '年' + mm + '月' + dd + '日'
      const holiday = holidays[dd + '/' + mm]
      item.ariaLabel = day
      item.innerHTML = '<span>' + dd + '</span>' + (holiday ? '<small>' + holiday + '</small>' : '')
      item.classList.toggle('jss-holiday', !!holiday)
      item.classList.toggle('jss-adjacent', date.getMonth() !== page.getMonth())
      item.classList.toggle('jss-today', date.toDateString() === now.toDateString())
      item.disabled = Math.abs(date - now) > 365 * 864e5
      item.ariaPressed = String(selected.has(day))
      item.onclick = () => {
        if (date.getMonth() !== page.getMonth()) {
          change(Math.sign(date - page))
          return
        }
        const remove = selected.delete(day)
        if (!remove) selected.add(day)
        item.ariaPressed = String(!remove)
        label.textContent = (remove ? '已取消：' : '已选择：') + day
      }
      body.append(item)
    }
  }
  paint()
}

function steppers({ button, box }) {
  const cases = [
    [0, -Infinity, Infinity],
    [4, 4, Infinity],
    [8, -Infinity, 8],
    [6, 4, 8],
  ]
  cases.forEach(([initial, min, max], i) => {
    const y = 235 + i * 145
    let value = initial
    const minus = button(32, y, 44, 44, '减少 ' + (i + 1), () => set(value - 1), 'jss-step')
    const plus = button(178, y, 44, 44, '增加 ' + (i + 1), () => set(value + 1), 'jss-step')
    const input = box('input', 79, y, 96, 44, '', 'jss-number')
    const output = box('output', 231, y, 143, 44, '', 'jss-output')
    minus.textContent = '−'
    plus.textContent = '+'
    input.inputMode = 'numeric'
    input.ariaLabel = '整数 ' + (i + 1)
    input.onchange = () => set(/^-?\d+$/.test(input.value) ? Number(input.value) : value)
    input.onkeydown = (e) => {
      if (e.key === 'Enter') input.blur()
    }
    function set(n) {
      if (Number.isSafeInteger(n)) value = clamp(n, min, max)
      minus.disabled = value <= min
      plus.disabled = value >= max
      input.value = value
      output.textContent = '当前值：' + value
    }
    set(initial)
  })
}

function fields({ box }) {
  for (const i of [0, 1]) {
    const input = box('input', 16, 110 + i * 60, 370, 45, '', 'jss-text')
    input.type = i ? 'password' : 'text'
    input.autocomplete = i ? 'new-password' : 'off'
    input.placeholder = i ? '请输入密码（最长 5）' : '请输入邮箱（去空格 / 最长 8）'
    input.ariaLabel = input.placeholder
    input.oninput = () => {
      if (input.composing) return
      input.value = Array.from(i ? input.value : input.value.replace(/\s+/g, ''))
        .slice(0, i ? 5 : 8)
        .join('')
    }
    input.oncompositionstart = () => {
      input.composing = true
    }
    input.oncompositionend = () => {
      input.composing = false
      input.oninput()
    }
    input.onkeydown = (e) => {
      if (e.key === 'Enter') input.blur()
    }
  }
  box('small', 20, 222, 362, 38, '仅限示例数据，请勿填写真实账号和密码。', 'jss-note')
}

// Local interactive examples use only their own in-memory state and the project screenshots.
function panel(box, title, heading, choices = ['关闭'], onselect = () => {}) {
  const veil = box('div', 0, 0, 402, 874, '', 'jss-veil')
  const content = document.createElement('section')
  content.setAttribute('role', 'dialog')
  content.ariaLabel = title
  const caption = document.createElement('strong')
  caption.textContent = title
  const text = document.createElement('p')
  text.textContent = heading
  content.append(caption, text)
  veil.append(content)
  const close = () => veil.remove()
  for (const [i, label] of choices.entries()) {
    const el = document.createElement('button')
    el.type = 'button'
    el.textContent = label
    el.onclick = () => {
      close()
      onselect(i, label)
    }
    content.append(el)
  }
  veil.onclick = (e) => {
    if (e.target === veil) close()
  }
  return { content, text, close }
}

function segments({ box }, x, y, w, h, labels, active, onchange) {
  const wrap = box('div', x, y, w, h, '', 'jss-segments')
  const select = (i) => [...wrap.children].forEach((n, j) => (n.ariaPressed = String(i === j)))
  labels.forEach((label, i) => {
    const b = document.createElement('button')
    b.type = 'button'
    b.textContent = label
    b.onclick = () => {
      select(i)
      onchange(i)
    }
    wrap.append(b)
  })
  select(active)
}

function range({ box }, x, y, w, value, onchange, bg = 'white') {
  const el = box('input', x, y, w, 36, '', 'jss-range')
  el.type = 'range'
  el.value = value
  el.ariaLabel = '拖动调整数值'
  el.style.background = bg
  el.oninput = () => {
    el.style.setProperty('--level', el.value + '%')
    onchange(+el.value)
  }
  el.style.setProperty('--level', value + '%')
  return el
}

function field({ box }, x, y, w, h, placeholder) {
  const el = box('input', x, y, w, h, '', 'jss-local')
  el.autocomplete = 'off'
  el.placeholder = placeholder
  el.ariaLabel = placeholder
  return el
}

function captcha({ box, button, canvas }) {
  const alphabet = [
    'ABCDEFGHJKLMNPQRSTUVWXYZ',
    'abcdefghjkmnpqrstuvwxyz',
    '23456789',
    '山水明月花草光雨春夏秋冬风',
    '風雲鳥魚車葉馬門',
  ]
  const modes = [
    [0, 1, 2],
    [0, 1],
    [0, 1, 2],
    [0, 1, 2, 3],
    [0, 1, 2, 3, 4],
  ]
  let source = alphabet.join(''),
    count = 5,
    value = ''
  const ctx = canvas(35, 121, 332, 67)
  const total = box('div', 252, 426, 66, 45, '5', 'jss-total')
  const input = field({ box }, 32, 478, 338, 45, '输入图形验证码')
  const status = box('output', 36, 532, 330, 37, '', 'jss-center-text')
  function refresh() {
    ctx.fillStyle = 'white'
    ctx.fillRect(0, 0, 332, 67)
    ctx.lineWidth = 0.7
    value = ''
    for (let i = 0; i < 14; i++) {
      ctx.strokeStyle = 'hsl(' + Math.random() * 360 + ' 65% 56% / .6)'
      ctx.beginPath()
      ctx.moveTo(Math.random() * 332, Math.random() * 67)
      ctx.lineTo(Math.random() * 332, Math.random() * 67)
      ctx.stroke()
    }
    for (let i = 0; i < count; i++) {
      const char = source[Math.floor(Math.random() * source.length)]
      value += char
      ctx.save()
      ctx.translate(((i + 0.5) * 332) / count, 33 + Math.random() * 12)
      ctx.rotate((Math.random() - 0.5) * 0.56)
      ctx.fillStyle = 'hsl(' + Math.random() * 360 + ' 80% 35%)'
      ctx.textAlign = 'center'
      ctx.font = 'bold 20px sans-serif'
      ctx.fillText(char, 0, 4)
      ctx.restore()
    }
    input.value = ''
    total.textContent = count
    status.textContent = '等待输入校验'
    status.style.color = '#888'
  }
  const items = []
  modes.forEach((mode, i) => {
    const labels = ['英文大写', '英文小写', '阿拉伯数字', '简体汉字', '繁体汉字']
    const options =
      i === 0
        ? [[0], [1], [2]]
        : i === 1
          ? [
              [0, 1],
              [0, 2],
            ]
          : [mode]
    options.forEach((opt, j) => {
      const w = 290 / options.length
      const b = button(
        96 + w * j,
        208 + i * 44,
        w - 4,
        35,
        opt.map((n) => labels[n]).join(' + '),
        () => {
          source = opt.map((n) => alphabet[n]).join('')
          items.forEach((item) => (item.ariaPressed = String(item === b)))
          refresh()
        },
        'jss-mode-captcha',
      )
      b.textContent = b.ariaLabel
      b.ariaPressed = String(i === 4)
      items.push(b)
    })
  })
  button(200, 426, 45, 45, '减少长度', () => {
    count = Math.max(1, count - 1)
    refresh()
  })
  button(325, 426, 45, 45, '增加长度', () => {
    count = Math.min(10, count + 1)
    refresh()
  })
  button(32, 582, 152, 42, '刷新', refresh)
  function validate() {
    const pass = input.value.trim() === value
    status.textContent = pass ? '校验通过' : '校验未通过，请重试'
    status.style.color = pass ? '#00754a' : '#c62f25'
  }
  button(218, 582, 152, 42, '校验', validate)
  input.onkeydown = (e) => {
    if (e.key === 'Enter') validate()
  }
  ctx.canvas.onclick = refresh
  refresh()
}

function textViews({ box }) {
  const data = [
    [137, 100, '哈哈哈哈', '输入监听'],
    [279, 80, '123.45', '金额输入'],
    [400, 80, '13800138000', '手机号输入'],
    [796, 76, 'Hello Value', '双向绑定示例'],
  ]
  const counter = box('output', 308, 214, 72, 20, '4/12', 'jss-count')
  data.forEach(([y, h, text, label], i) => {
    const el = box('textarea', 16, y, 370, h, '', 'jss-text-view')
    el.value = text
    el.ariaLabel = label
    el.autocomplete = 'off'
    if (i === 0) {
      el.style.color = 'blue'
      el.oninput = () => {
        el.value = Array.from(el.value).slice(0, 12).join('')
        counter.textContent = Array.from(el.value).length + '/12'
      }
    } else if (i === 1) {
      el.inputMode = 'decimal'
      el.oninput = () => (el.value = el.value.replace(/[^\d.]/g, '').match(/^\d{0,10}(?:\.\d{0,2})?/)[0])
    } else if (i === 2) {
      el.inputMode = 'tel'
      el.oninput = () =>
        (el.value = el.value
          .replace(/\D/g, '')
          .slice(0, 11)
          .replace(/^(\d{3})(\d{1,4})?(\d{1,4})?$/, (_, a, b = '', c = '') => [a, b, c].join(' ').trim()))
    }
  })
}

function toasts({ button, later }) {
  let active
  const labels = [
    '谢谢光临',
    '2.5 秒后关闭',
    '绿色圆角 Toast',
    '点击撤销',
    '大 padding Toast',
    '手动提前关闭',
  ]
  labels.forEach((label, i) => {
    button(66, 107 + i * 56, 270, 51, label, () => {
      active?.remove()
      if (i === 5) return
      const el = button(
        i === 4 ? 33 : 87,
        i === 1 ? 741 : 614,
        i === 4 ? 336 : 228,
        i === 4 ? 92 : 52,
        label,
        () => {
          if (i === 3) el.textContent = '已撤销'
          else el.remove()
        },
        'jss-toast',
      )
      el.textContent = label
      el.style.pointerEvents = 'auto'
      if (i === 2) style(el, { background: '#16874d', borderRadius: '27px' })
      active = el
      later(() => el.remove(), i === 1 ? 2500 : 2000)
    })
  })
}

function alerts({ box, button, toast }) {
  const titles = ['简单 Alert', '输入框 Alert', 'ActionSheet', '从当前按钮处弹出', 'Critical Alert']
  titles.forEach((title, i) => {
    button(44, 104 + i * 56, 314, 54, title, () => {
      let input
      const { content, text } = panel(
        box,
        title,
        i === 1 ? '请输入示例文本' : '系统弹出框 · 网页模拟',
        i === 2 ? ['选择 A', '选择 B', '取消'] : ['确定', '取消'],
        (_, label) => {
          if (label !== '取消') toast(input?.value || label)
        },
      )
      if (i === 1) {
        input = document.createElement('input')
        input.autocomplete = 'off'
        input.ariaLabel = '示例文本'
        text.after(input)
        input.focus({ preventScroll: true })
      }
      if (i === 2) content.style.marginTop = '480px'
      if (i === 3) content.style.marginBottom = '50px'
    })
  })
}

function camera({ button, box, root }) {
  const panel = box('div', 25, 431, 352, 353)
  let preview,
    filterIndex = 0
  const filters = ['none', 'grayscale(1)', 'sepia(1)', 'saturate(1.8) contrast(1.12)']
  const show = (i) => {
    panel.replaceChildren()
    panel.classList.add('jss-preview')
    const title = document.createElement('p')
    title.textContent = i < 2 ? '本地示例图片 · 点击切换滤镜' : '本地模拟视频 · 点击播放'
    preview = document.createElement('button')
    preview.ariaLabel = '预览本地样片'
    const viewport = document.createElement('span')
    viewport.style.background =
      'url("' +
      new URL(
        'Media/Screens/JobsMediaGridDemoVC.webp',
        root.querySelector('img.shot').src.split('Media/')[0],
      ) +
      '") -62px -578px / 1206px auto no-repeat'
    preview.append(viewport)
    panel.append(preview, title)
    if (i < 2) {
      preview.onclick = () => {
        filterIndex = (filterIndex + 1) % filters.length
        viewport.style.filter = filters[filterIndex]
        title.textContent = ['原图', '黑白', '复古', '鲜艳'][filterIndex] + ' · 点击切换滤镜'
      }
    } else {
      let playing
      preview.onclick = () => {
        if (!playing)
          playing = viewport.animate([{ transform: 'scale(1)' }, { transform: 'scale(1.3)' }], {
            duration: 2600,
            direction: 'alternate',
            iterations: Infinity,
          })
        else if (playing.playState === 'running') playing.pause()
        else playing.play()
        title.textContent = '模拟视频 · ' + (playing.playState === 'running' ? '点击暂停' : '点击播放')
      }
    }
  }
  ;['模拟拍照', '选择示例照片', '模拟录制', '选择示例视频', '预览示例视频'].forEach((s, i) =>
    button(24, 110 + i * 64, 354, 49, s, () => show(i)),
  )
  panel.onclick = (e) => {
    if (!preview) show(0)
  }
}

function requests({ box, button, id }) {
  const ytk = id === 'YTKNetworkDemoVC'
  const methods = ytk
    ? ['GET', 'POST', 'PUT', 'DELETE', 'PATCH', 'HEAD', 'OPTIONS', 'CONNECT', 'TRACE']
    : ['GET', 'POST', 'PUT', 'PATCH', 'DELETE', 'UPLOAD', 'DOWNLOAD']
  methods.forEach((method, i) =>
    button(17, (ytk ? 136 : 144) + i * (ytk ? 56 : 93), 368, ytk ? 56 : 93, method, () => {
      const path = '/api/' + method.toLowerCase()
      const data = { method, path, simulation: true, status: 200 }
      const { text } = panel(box, method + ' · 本地模拟', JSON.stringify(data, null, 2))
      style(text, { whiteSpace: 'pre-wrap', textAlign: 'left', fontFamily: 'monospace' })
    }),
  )
}

function api({ box, button, id, later }) {
  const af = id === 'AFDemoVC'
  const names = [
    'GET /zen',
    'GET /users/apple',
    'POST /login',
    'UPLOAD /post',
    'DOWNLOAD /image/png',
    'DOWNLOAD /bytes/524288',
    'Combine GET /zen',
    ...(af ? ['async /search/users'] : []),
    'Stub sampleData',
  ]
  const log = box(
    'output',
    16,
    af ? 658 : 602,
    370,
    af ? 181 : 220,
    '本地模拟 · 选择上方示例查看响应',
    'jss-log',
  )
  let version = 0
  names.forEach((name, i) =>
    button(24, 110 + i * 56, 354, 45, name, () => {
      const n = ++version
      log.textContent = '本地模拟 · ' + name + '…'
      later(() => {
        if (n !== version) return
        const data =
          i === 1
            ? { login: 'apple' }
            : i === 5
              ? { bytes: 524288 }
              : i === 7 && af
                ? { items: [{ login: 'jobs' }] }
                : { ok: true }
        log.textContent = '本地模拟 · ' + name + '\n\n200 OK\n' + JSON.stringify(data, null, 2)
      }, 300)
    }),
  )
  button(285, af ? 610 : 554, 94, 38, '清空输出', () => {
    version++
    log.textContent = ''
  })
}

function request({ id, box, button, later }) {
  const actions = {
    RequestAPIDemoVC: ['/uuid', '/get'],
    UploadFileDemoVC: ['multipart upload'],
    ConcurrentRequestsDemoVC: ['A', 'B', 'C', 'D', 'E'],
    DownloadToLocalDemoVC: ['1 MB'],
    GeneralRequestDemoVC: ['cacheElseLoad'],
  }
  let seq = 0
  const log = box('output', 18, 170, 366, 660, '', 'jss-log')
  log.style.visibility = 'hidden'
  button(92, 110, 218, 48, 'Run', () => {
    const ticket = ++seq
    log.style.visibility = 'visible'
    log.textContent = '本地模拟\n'
    actions[id].forEach((name, i) =>
      later(
        () => {
          if (ticket === seq) log.textContent += '\n' + name + ' · OK'
        },
        200 + i * 130,
      ),
    )
  })
}

function country({ box, button }) {
  let value
  const options = ['中国 +86', '日本 +81', '英国 +44', '美国 +1', '法国 +33', '德国 +49', '韩国 +82', '取消']
  button(24, 415, 354, 45, '选择国家 / 地区', () => {
    panel(box, '国际区号', '示例地区', options, (_, name) => {
      if (name === '取消') return
      value ??= box('div', 25, 416, 252, 43, '', 'jss-total')
      value.textContent = name
    })
  })
}

function keyboard({ box }) {
  const input = field({ box }, 20, 181, 362, 44, '请输入文字，弹出键盘试试')
  input.inputMode = 'none'
  const panel = box('div', 0, 555, 402, 310, '', 'jss-keyboard')
  const info = document.createElement('p')
  info.textContent = '我是底部栏，会跟随键盘上移'
  panel.append(info)
  for (const row of ['QWERTYUIOP', 'ASDFGHJKL', 'ZXCVBNM', '⌫ ⏎']) {
    const line = document.createElement('div')
    panel.append(line)
    for (const key of row) {
      const el = document.createElement('button')
      el.textContent = key === ' ' ? '空格' : key
      el.onpointerdown = (e) => e.preventDefault()
      el.onclick = () => {
        if (key === '⏎') return input.blur()
        input.value = key === '⌫' ? input.value.slice(0, -1) : input.value + key
      }
      line.append(el)
    }
  }
  panel.hidden = true
  input.onfocus = () => (panel.hidden = false)
  input.onblur = () => (panel.hidden = true)
  input.onkeydown = (e) => {
    if (e.key === 'Enter') input.blur()
  }
}

function contextMenu({ button, toast }) {
  const options = ['DG体育', 'DG真人', 'DG电子', 'DG彩票', 'DG棋牌', 'DA电子']
  const list = options.map((name, i) => {
    const el = button(
      20,
      159 + i * 58,
      359,
      51,
      name,
      () => {
        list.forEach((n, index) => (n.textContent = index === i ? '✓' : '›'))
        toast('已选择 ' + name)
      },
      'jss-selection',
    )
    el.textContent = i === 0 ? '✓' : '›'
    return el
  })
}

function toggle({ button }, x, y, label, state, change) {
  const el = button(
    x,
    y,
    63,
    29,
    label,
    () => {
      state = !state
      el.ariaPressed = String(state)
      change(state)
    },
    'jss-switch',
  )
  el.ariaPressed = String(state)
}

function controls({ box, button, toast }) {
  toggle({ button }, 16, 146, '开关', false, (b) => toast('valueChanged · ' + b))
  range({ box }, 16, 476, 370, 30, (n) => toast('valueChanged · ' + n + '%'))
  const input = field({ box }, 16, 554, 370, 36, '输入点什么…')
  input.type = 'password'
  button(137, 622, 129, 50, '切换输入可见性', (e) => {
    const visible = input.type === 'password'
    input.type = visible ? 'text' : 'password'
    e.currentTarget.style.background = 'white'
    e.currentTarget.textContent = visible ? '隐藏' : '显示'
  })
  const date = field({ box }, 25, 309, 351, 35, '日期')
  date.type = 'date'
  date.value = new Date().toISOString().slice(0, 10)
  date.onchange = () => toast(date.value)
}

function presses({ button, toast }) {
  const labels = ['上图下文', '上文下图', '左图右文', '左文右图']
  labels.forEach((label, i) => {
    let start
    const b = button(
      16,
      212 + i * 92,
      370,
      79,
      label,
      () => toast(label + ' · ' + (performance.now() - start > 500 ? '长按' : '点击') + ' · 回调 1 → 2'),
      'jss-action',
    )
    b.onpointerdown = () => (start = performance.now())
  })
}

function widget({ button, box }) {
  let count = 8,
    size = 1
  const card = box('div', 19, 230, 364, 175, '', 'jss-widget')
  const status = box('div', 19, 477, 365, 30, '', 'jss-summary')
  function refresh() {
    const clock = new Date().toTimeString().slice(0, 8)
    card.textContent = 'WIDGETKIT · PREVIEW\n演武堂 · 小组件\n' + clock + '\n今日进度 ' + count + ' / 12'
    card.style.fontSize = [15, 20, 23][size] + 'px'
    status.textContent = '网页时间线 · 已刷新 · ' + clock
  }
  segments({ box }, 20, 171, 362, 42, ['小号', '中号', '大号'], 1, (i) => {
    size = i
    refresh()
  })
  button(20, 420, 175, 47, '计数 +1', () => {
    count++
    refresh()
  })
  button(207, 420, 175, 47, '刷新时间线', refresh)
  refresh()
}

function push({ id, button, box }) {
  const drawer = id === 'JobsSideDrawerDemoVC'
  let direction = drawer ? 2 : 3,
    percent = drawer ? 50 : 65,
    type = 0,
    mode = 0
  function open(i) {
    const overlay = box('button', 0, 0, 402, 874, '', 'jss-veil')
    overlay.ariaLabel = '返回'
    const content = document.createElement('div')
    overlay.append(content)
    const dim = i < 2 ? 'height' : 'width'
    style(content, {
      background: '#e0edfe',
      display: 'grid',
      placeContent: 'center',
      color: '#07559c',
      width: '100%',
      height: '100%',
      position: 'absolute',
      whiteSpace: 'pre-line',
    })
    content.style[['top', 'bottom', 'left', 'right'][i]] = 0
    content.style[dim] = Math.max(percent, 12) + '%'
    content.textContent =
      (drawer ? ['UIViewController', 'UIView'][type] + ' · ' + ['跟随', '固定'][mode] : 'BView') +
      '\n点击返回'
    const from = 'translate' + (i < 2 ? 'Y' : 'X') + '(' + (i % 2 ? 100 : -100) + '%)'
    const settings = { duration: reduce() ? 0 : 300, easing: 'ease-out' }
    content.animate([{ transform: from }, { transform: 'none' }], settings)
    const close = () =>
      (content.animate([{ transform: 'none' }, { transform: from }], settings).onfinish = () =>
        overlay.remove())
    overlay.onclick = close
  }
  const labels = ['上', '下', '左', '右']
  if (id === 'SafetyPushDemoVC') {
    percent = 100
    labels.forEach((s, i) => button(24, 101 + i * 59, 354, 55, '从' + s + '进入', () => open(i)))
    return
  }
  segments({ box }, 24, drawer ? 117 : 125, 354, 36, labels, direction, (i) => (direction = i))
  if (drawer) {
    segments({ box }, 24, 170, 354, 32, ['跟随', '固定'], 0, (i) => (mode = i))
    segments({ box }, 24, 223, 354, 32, ['UIViewController', 'UIView'], 0, (i) => (type = i))
  }
  const readout = box('output', 24, drawer ? 271 : 180, 354, 30, '', 'jss-ratio')
  const slider = range({ box }, 24, drawer ? 316 : 219, 354, percent, (value) => {
    percent = value
    readout.textContent = (drawer ? '推出比例：' : '覆盖比例：') + value + '%'
  })
  slider.oninput()
  if (drawer)
    [20, 90].forEach((n, i) =>
      button(30 + 171 * i, 788, 166, 52, '组件比例 ' + n + '%', () => {
        slider.value = n
        slider.oninput()
      }),
    )
  button(24, drawer ? 366 : 343, 354, 54, '预览', () => open(direction))
}

function grid({ root, box, button }) {
  let editing = true
  const items = [0, 1, 2]
  const count = box('div', 20, 154, 320, 34, '', 'jss-ratio')
  const background = root.querySelector('img.shot').src
  const cells = Array.from({ length: 9 }, (_, i) =>
    button(
      20 + (i % 3) * 122,
      190 + Math.floor(i / 3) * 123,
      117,
      117,
      '九宫格 ' + (i + 1),
      () => {
        if (!editing || i > items.length) return
        if (i === items.length) items.push(i % 3)
        else items.splice(i, 1)
        paint()
      },
      'jss-grid-cell',
    ),
  )
  function paint() {
    count.textContent = items.length + ' / 9'
    cells.forEach((el, i) => {
      el.style.background =
        i < items.length
          ? 'url("' + background + '") -' + (20 + items[i] * 122) + 'px -190px /402px 874px no-repeat'
          : 'white'
      el.textContent = i === items.length && editing ? '＋' : ''
      el.disabled = !editing || i > items.length
    })
  }
  toggle({ button }, 321, 121, '编辑模式', true, (b) => {
    editing = b
    paint()
  })
  paint()
}

function audio({ box, button, toast }) {
  const limit = field({ box }, 274, 176, 72, 40, '录音秒数')
  limit.type = 'number'
  limit.value = 60
  limit.min = 3
  limit.max = 180
  let start,
    mode = 0,
    n = 0
  segments({ box }, 32, 129, 338, 36, ['短暂录音', '长时间录音'], 0, (i) => (mode = i))
  const record = button(155, 757, 92, 92, '模拟录音', () => {}, 'jss-record')
  box('div', 26, 638, 350, 42, '网页模拟时长，不使用麦克风', 'jss-note')
  function stop() {
    if (!start) return
    const time = Math.min((performance.now() - start) / 1000, clamp(+limit.value, 3, 180))
    start = 0
    record.ariaPressed = 'false'
    if (time < 3) return toast('录音不足 3 秒')
    box('div', 26, 460, 350, 118, '模拟录音 ' + ++n + ' · ' + time.toFixed(1) + ' 秒', 'jss-total')
  }
  function begin() {
    start = performance.now()
    record.ariaPressed = 'true'
  }
  drag(
    record,
    () => {
      if (!mode) begin()
    },
    () => {},
    () => {
      if (!mode) stop()
    },
  )
  record.onclick = () => {
    if (mode) {
      if (start) stop()
      else begin()
    }
  }
}

function voice({ root, button, box, later }) {
  let active = false,
    position = 0,
    rate = 1
  const label = box('div', 74, 151, 233, 23, '', 'jss-note')
  const play = button(
    27,
    125,
    33,
    34,
    '模拟播放',
    () => {
      active = !active
      paint()
    },
    'jss-play',
  )
  const speed = button(307, 151, 67, 35, '倍速', () => {
    rate = rate === 2 ? 1 : rate + 0.5
    paint()
  })
  const track = box('div', 75, 122, 303, 26)
  const move = (x) => {
    position = clamp(x / 303, 0, 1) * 90
    paint()
  }
  drag(track, move, move)
  function paint() {
    if (position >= 90) {
      position = 0
      active = false
    }
    play.textContent = active ? 'Ⅱ' : '▶'
    label.textContent =
      Math.floor(position / 60) +
      ':' +
      String(Math.floor(position % 60)).padStart(2, '0') +
      ' / 1:30 · 静音模拟'
    speed.textContent = rate + '×'
    track.style.background = 'linear-gradient(90deg,#007aff66 ' + (position / 90) * 100 + '%,transparent 0)'
  }
  function tick() {
    if (active) {
      position += 0.2 * rate
      paint()
    }
    later(tick, 200)
  }
  button(119, 780, 164, 52, '录制语音', () => goLab('JobsAudioRecorderDemoVC', root))
  paint()
  tick()
}

function comments({ box, button }) {
  const input = field({ box }, 12, 787, 296, 38, '说点什么…')
  const list = box('div', 12, 219, 370, 550, '', 'jss-messages')
  function submit() {
    const value = input.value.trim()
    if (!value) return
    const message = document.createElement('p')
    message.textContent = value
    list.append(message)
    list.scrollTop = list.scrollHeight
    input.value = ''
  }
  input.onkeydown = (e) => {
    if (e.key === 'Enter') submit()
  }
  button(318, 784, 72, 45, '发送本地留言', submit)
}

function random({ button, box, toast }) {
  const rows = [
    [0, 19],
    [0, 30],
    [4, 8],
    [4, 9],
    [2, 9],
    [3, 7],
    [0, 100],
    [0, 100],
  ]
  const refresh = button(
    75,
    780,
    252,
    59,
    '重新生成',
    () => {
      const results = rows.map(([min, max]) => min + Math.floor(Math.random() * (max - min + 1)))
      panel(box, '随机数示例', results.join(' · '))
    },
    'jss-total',
  )
  refresh.textContent = '重新生成示例数值'
  rows.forEach(([min, max], i) =>
    button(20, 135 + i * 78, 362, 77, '随机值 ' + (i + 1), () => {
      toast('随机值 · ' + (min + Math.floor(Math.random() * (max - min + 1))))
    }),
  )
}

function font({ box }) {
  const label = box('div', 20, 274, 362, 36, '字号：34', 'jss-center-text')
  const sample = box(
    'div',
    20,
    116,
    362,
    156,
    '阿里妈妈 · 智造字\nAI 让设计更有温度\n012345678',
    'jss-sample',
  )
  sample.hidden = true
  range({ box }, 36, 320, 330, 47, (value) => {
    const size = 14 + Math.round(value * 0.42)
    sample.hidden = false
    sample.style.fontSize = size + 'px'
    label.textContent = '字号：' + size + ' · 系统回退'
  })
}

function enable({ button, toast }) {
  const hi = button(24, 110, 354, 50, 'Hi', () => toast('Hi'), 'jss-enable')
  button(24, 176, 354, 45, '切换 isEnabled', () => {
    hi.disabled = !hi.disabled
    hi.textContent = hi.disabled ? 'Disabled' : ''
  })
}

function notification({ button, toast, later }) {
  let ticket = 0
  button(23, 409, 356, 56, '本地通知模拟', () => {
    const current = ++ticket
    toast('将在 3 秒后展示站内通知')
    later(() => {
      if (current === ticket) toast('本地通知 · SwiftDemo')
    }, 3000)
  })
}

function jump({ button, box, toast }) {
  ;['OC', 'SwiftUI', 'Flutter'].forEach((name, i) =>
    button(0, 101 + i * 56, 402, 54, name + ' 项目', () => {
      panel(box, '应用间跳转', name + ' 项目 · 仅站内模拟', ['模拟打开', '取消'], (n) => {
        if (!n) toast('返回 Swift 工程 · ' + name)
      })
    }),
  )
}

function ocr({ box, button, later, toast }) {
  let index = 0,
    version = 0
  const samples = ['Republic of Korea', 'JobsSwiftBaseConfigDemo', 'Rust OCR']
  const preview = box('div', 28, 117, 346, 208, '', 'jss-center-text')
  preview.hidden = true
  const result = box('div', 16, 568, 370, 189, '', 'jss-log')
  result.hidden = true
  ;['内置样例', '模拟照片', '模拟拍摄'].forEach((label, i) =>
    button(16 + i * 126, 344, 118, 48, label, () => {
      index = i
      version++
      result.hidden = true
      preview.hidden = i === 0
      preview.textContent = samples[i]
    }),
  )
  button(16, 404, 181, 48, '模拟识别', () => {
    const ticket = ++version
    result.hidden = false
    result.textContent = '读取示例…'
    later(() => {
      if (ticket === version) result.textContent = '预置结果 · 未运行原生 OCR\n\n' + samples[index]
    }, 900)
  })
  button(205, 404, 181, 48, '取消演示', () => {
    version++
    result.hidden = false
    result.textContent = '已取消'
  })
  button(303, 502, 82, 45, '复制结果', () =>
    toast(result.hidden ? '请先运行演示' : '示例文本 · ' + samples[index]),
  )
}

function remote({ box, button, toast }) {
  let phase = 0
  const status = box('h3', 16, 158, 370, 44, '尚未共享', 'jss-device-heading')
  const pointer = box('div', 45, 303, 26, 26, '➤', 'jss-arrow')
  pointer.hidden = true
  const area = box('div', 16, 264, 370, 208)
  const move = (x, y) => {
    if (phase !== 2) return
    pointer.hidden = false
    style(pointer, { left: clamp(x + 6, 17, 350) + 'px', top: clamp(y + 251, 266, 440) + 'px' })
  }
  drag(area, (x, y) => (phase === 2 ? move(x, y) : toast('模拟画布 · 尚未授权')), move)
  const toggle = button(
    16,
    487,
    370,
    47,
    '开始共享',
    () => {
      phase = (phase + 1) % 4
      status.textContent = ['尚未共享', '正在共享', '已授权控制', '已收回控制'][phase]
      toggle.textContent = ['开始共享', '授权控制', '收回控制', '结束共享'][phase]
      pointer.hidden = phase !== 2
    },
    'jss-share',
  )
  toggle.textContent = '开始共享'
}

function ar({ box, button, toast }) {
  let model = -1,
    n = 0,
    item,
    angle = 0,
    scale = 1
  const names = ['方块', '球体', '机器人']
  const waiting = box('div', 18, 268, 366, 27, '待放置：请选择模型', 'jss-ratio')
  const count = box('div', 18, 673, 366, 34, '预览中：0 个模型', 'jss-ratio')
  button(204, 119, 180, 48, '真实 AR', () => toast('网页只提供预览练习，不使用相机'))
  const options = names.map((s, i) =>
    button(18 + i * 125, 212, 117, 49, s, () => {
      model = i
      options.forEach((o, j) => (o.style.outline = i === j ? '2px solid #488996' : 'none'))
      waiting.textContent = '待放置：' + s
      add.textContent = '添加到预览'
      add.style.background = '#498797'
      add.style.color = 'white'
    }),
  )
  function place(x, y) {
    if (model === -1) return toast('先选择一个模型')
    item = box(
      'div',
      clamp(x - 25, 27, 325),
      clamp(y - 25, 420, 611),
      50,
      50,
      ['', '', '🤖'][model],
      'jss-model',
    )
    if (model === 1)
      style(item, {
        borderRadius: '50%',
        background: 'radial-gradient(circle at 30% 25%,#eaffff,#1781be 60%,#024265)',
      })
    if (model === 2) item.style.background = 'transparent'
    angle = 0
    scale = 1
    count.textContent = '预览中：' + ++n + ' 个模型'
    hint.textContent = '调整最后一个模型 · ' + names[model]
  }
  const add = button(18, 302, 366, 48, '添加到预览', () =>
    place(201 + Math.random() * 130 - 65, 539 + Math.random() * 100 - 50),
  )
  button(18, 409, 366, 261, '点按放置', (e) => place(e.offsetX + 18, e.offsetY + 409))
  const hint = box('div', 18, 750, 366, 29, '尚未添加模型', 'jss-ratio')
  ;['缩小', '旋转 30°', '放大'].forEach(
    (label, i) =>
      (button(
        18 + i * 125,
        816,
        117,
        42,
        label,
        () => {
          if (!item) return
          if (i === 1) angle += 30
          else scale = clamp(scale + (i === 0 ? -0.2 : 0.2), 0.4, 2.5)
          item.style.transform = 'rotate(' + angle + 'deg) scale(' + scale + ')'
        },
        'jss-total',
      ).textContent = label),
  )
}

function layout({ box, button }) {
  let item = 0,
    narrow = false,
    baseline = false
  const area = box('div', 18, 304, 366, 154, '', 'jss-paragraph')
  const text = document.createElement('p')
  area.append(text)
  function paint() {
    text.textContent = item
      ? '行内图片 🖼️ 和文字一起排版，图标 📐 也会影响行内布局。'
      : '当绘制区域变窄，Core Text 会重新选择换行位置。同一段文字的字体不变，行数和基线却会随栏宽改变。'
    text.style.width = narrow ? '190px' : '100%'
    text.style.background = baseline
      ? 'repeating-linear-gradient(transparent 0 24px,#fb6b66 25px,transparent 26px)'
      : 'transparent'
  }
  segments({ box }, 18, 175, 366, 32, ['段落', '行内图片'], 0, (i) => {
    item = i
    paint()
  })
  toggle({ button }, 323, 220, '窄栏', false, (b) => {
    narrow = b
    paint()
  })
  toggle({ button }, 323, 261, '显示基线', false, (b) => {
    baseline = b
    paint()
  })
  paint()
}

function guard({ button, box }) {
  const report = box('output', 16, 348, 370, 480, '', 'jss-log')
  report.hidden = true
  ;['重新检测（只读）', '沙盒写入模拟', '敏感业务门禁模拟'].forEach((name, i) => {
    button(16, 194 + 48 * i, 370, 47, name, () => {
      report.hidden = false
      report.textContent =
        name +
        '\n\n运行环境：浏览器演示\n设备检测：不支持\n文件系统：未访问\n沙盒写入：未执行\n\n' +
        (i === 2 ? '门禁状态：缺少设备复检结果，保留演示页。' : '此处只展示原生流程的状态反馈。')
    })
  })
}

function bluetooth({ box }) {
  const labels = [
    '蓝牙状态与权限',
    '扫描配置',
    '扫描过滤与去重',
    '实时 RSSI',
    '单设备连接',
    '多设备并发连接',
    'Service / Characteristic / Descriptor 浏览',
    'Read',
    'Write With Response',
    'Write Without Response',
    'Notify 开启与关闭',
    'MTU 与自动分包',
    '命令队列',
    '超时与重试',
    '自动重连',
    '主动断开与异常断开',
    '前后台与状态恢复',
    'Device Profile',
    '协议 Encoder / Decoder',
    'CRC 校验策略',
    '初始化握手',
    'Mock 蓝牙设备',
    '数据录制与回放',
    '错误与诊断日志',
    'Swift DSL',
    'Objective-C Facade 设计',
    'OTA 扩展接口',
    '未知协议占位接入',
  ]
  const list = box('div', 0, 101, 402, 742, '', 'jss-bt')
  labels.forEach((label, i) => {
    const row = document.createElement('button')
    row.innerHTML = '<strong>' + (i + 1) + '. ' + label + '</strong><small>进入独立功能详情页</small>'
    row.onclick = () => {
      const { text, content } = panel(box, label, 'Mock 蓝牙设备 · 仅模拟')
      const run = document.createElement('button')
      run.textContent = '运行模拟'
      run.onclick = () =>
        (text.textContent =
          'Mock · SwiftDemo\n' + label + '\n示例信号强度 ' + (-40 - Math.floor(Math.random() * 40)) + ' dBm')
      text.after(run)
    }
    list.append(row)
  })
}

function scene({ box, button, toast }) {
  let current = 0
  const counts = [0]
  const info = box('div', 16, 235, 370, 108, '', 'jss-log')
  const count = box('div', 22, 436, 358, 43, '', 'jss-scene')
  function paint() {
    info.textContent =
      '网页模拟 · 独立场景\nconnectedScenes: ' +
      counts.length +
      '\nopenSessions: ' +
      counts.length +
      '\n\nsession: Scene ' +
      (current + 1)
    count.textContent = '当前 Scene 计数：' + counts[current]
  }
  button(16, 487, 370, 45, '当前 Scene +1', () => {
    counts[current]++
    paint()
  })
  ;['新建', '切换', '刷新', '关闭'].forEach((name, i) =>
    button(16, 645 + i * 58, 370, 45, name, () => {
      if (!i) {
        counts.push(0)
        current = counts.length - 1
      }
      if (i === 1) current = (current + 1) % counts.length
      if (i === 2) toast('场景状态已刷新')
      if (i === 3) {
        if (counts.length === 1) return toast('保留最后一个场景')
        counts.splice(current, 1)
        current = 0
      }
      paint()
    }),
  )
  paint()
}

function appicon({ box, button, toast }) {
  let current = 0,
    active = true
  const status = box('output', 31, 448, 338, 44, '当前图标：主图标', 'jss-icon-status')
  const names = ['主图标', '摇一摇', '陀螺仪']
  function select(i) {
    current = i
    status.textContent = '网页预览 · ' + names[i]
    options.forEach((n, j) => (n.style.outline = j === i ? '4px solid #ff8322' : 'none'))
  }
  const options = names.map((name, i) =>
    button(20 + 128 * i, 595, 110, 129, name, () => select(i), 'jss-choice'),
  )
  toggle({ button }, 311, 254, '启用手摇自动切换', true, (on) => (active = on))
  const shake = button(
    34,
    339,
    334,
    68,
    '模拟摇晃',
    () => (active ? select((current + 1) % 3) : toast('请先启用手摇自动切换')),
    'jss-icon-status',
  )
  shake.textContent = '👋 点击模拟摇动手机'
}

function shot({ box, button, toast }) {
  let n = 0
  const status = box('output', 30, 250, 342, 34, '系统截屏 0 次 · 按钮截屏 0 次', 'jss-icon-status')
  button(98, 384, 205, 46, '截屏模拟', () => {
    status.textContent = '系统截屏 0 次 · 按钮截屏 ' + ++n + ' 次'
    toast('已模拟截屏，不读取画面或写入相册')
  })
}

function orientation({ button, box }) {
  let angle = 0,
    locked = false
  const label = box('output', 10, 647, 382, 33, '请选择上方功能', 'jss-center-text')
  const phone = box('div', 167, 708, 68, 111, '↑', 'jss-phone')
  ;['检测', '锁定横屏', '解除锁定', '左横屏', '右横屏', '竖直'].forEach((name, i) =>
    button(16 + (i % 2) * 191, 119 + Math.floor(i / 2) * 176, 179, 163, name, () => {
      if (i === 1) {
        angle = 90
        locked = true
      }
      if (i === 2) locked = false
      if (i === 3) angle = -90
      if (i === 4) angle = 90
      if (i === 5 && !locked) angle = 0
      label.textContent =
        (locked ? '已锁定 · ' : '') + (angle === 0 ? '竖直向上' : angle === 90 ? '右横屏' : '左横屏')
      phone.style.transform = 'rotate(' + angle + 'deg)'
    }),
  )
}

function clipboard({ button, box, toast }) {
  let text = ''
  button(10, 110, 382, 81, '复制示例文本', () => {
    text = '财神到，四季发财！！！！'
    toast('已复制到网页示例缓冲区')
  })
  const result = button(
    10,
    201,
    382,
    619,
    '粘贴示例文本',
    () => {
      if (!text) return toast('请先点击上方文本')
      result.textContent = text
      result.style.background = '#f2f2f7'
    },
    'jss-paste',
  )
  box('small', 26, 730, 350, 45, '仅使用示例文本，不访问系统剪贴板', 'jss-note')
}
