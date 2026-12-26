import './widgets.css'

const routes = {
  JobsCountdownDemoVC: countdown,
  JobsMultiTimerTableDemoVC: multi,
  ClockDemoVC: clock,
  JobsTimerMgrDemoVC: manager,
  AnimatedButtonNumberDemoVC: prices,
  AnimationEffectLabelDemoVC: number,
  JobsLabelRotationDemoVC: rotation,
  JobsCardStackDemoVC: cards,
  JobsLongPressLikeDemoVC: likes,
  JobsWorkerDemoVC: worker,
  TaskCenterComponentDemoVC: taskCenter,
  JobsMarqueeDemoVC: marquee,
  JobsAvatarHistoryDemoVC: avatar,
  JobsBulletTextDemoVC: bullets,
  FoldTableDemoVC: fold,
  JobsWalletDemoVC: wallet,
  TransparentRegionVC: transparent,
  JobsDouyinRefreshDemoVC: douyin,
  SphereDemoVC: sphere,
  IrregularButtonDemoVC: shapes,
  JobsDockingScrollDemoVC: docking,
  EmptyTableViewDemoVC: emptyTable,
  UITableViewCellCornerDemoVC: roundedRows,
  EmptyCollectionViewDemoVC: emptyCollection,
  JobsSwiftCommentDemoVC: comments,
  JobsNavigationDemoVC: navigation,
  JobsSwiftRefresherDemoVC: refresher,
}
export const widgetIds = Object.keys(routes)
const reduced = () => matchMedia('(prefers-reduced-motion: reduce)').matches
const palette = ['#0088ff', '#34c759', '#00c3d0', '#5856d6', '#cb30e0', '#ff2d55', '#ff9500']

// Keep all hit areas in the original 402 × 874 UIKit coordinate space.
export function widget(root, id) {
  if (!Object.hasOwn(routes, id)) return () => {}
  const layer = document.createElement('div')
  layer.className = 'jw'
  root.append(layer)
  const timers = new Map()
  const frames = new Map()
  const controller = new AbortController()
  let page = layer

  function cancel(key) {
    clearTimeout(timers.get(key))
    cancelAnimationFrame(frames.get(key))
    timers.delete(key)
    frames.delete(key)
  }
  function later(key, delay, fn) {
    cancel(key)
    timers.set(
      key,
      setTimeout(() => {
        timers.delete(key)
        fn()
      }, delay),
    )
  }
  function frame(key, fn) {
    cancel(key)
    const tick = (now) => {
      frames.delete(key)
      if (!controller.signal.aborted && fn(now) !== false) frames.set(key, requestAnimationFrame(tick))
    }
    frames.set(key, requestAnimationFrame(tick))
  }
  function box(tag, x, y, width, height, text = '', cls = '', parent = page) {
    const node = document.createElement(tag)
    node.className = 'jw-box ' + cls
    Object.assign(node.style, { left: x + 'px', top: y + 'px', width: width + 'px', height: height + 'px' })
    node.textContent = text
    parent.append(node)
    return node
  }
  function button(x, y, w, h, text, fn, cls = '', parent) {
    const el = box('button', x, y, w, h, text, cls, parent)
    el.type = 'button'
    el.onclick = fn
    return el
  }
  function field(x, y, w, h, label, value = '', cls = '') {
    const el = box('input', x, y, w, h, '', cls)
    el.value = value
    el.autocomplete = 'off'
    el.setAttribute('aria-label', label)
    el.onkeydown = (e) => {
      if (e.key === 'Enter') el.blur()
    }
    return el
  }
  // Fixed navigation chrome, scrollable native content. Only the static part
  // of the capture is reused above controls that continue below the fold.
  function scroll(height, cut, color = '#fff') {
    const viewport = box('div', 0, 101, 402, 773, '', 'jw-scroll')
    viewport.style.backgroundColor = color
    page = box('div', 0, -101, 402, height, '', 'jw-page', viewport)
    if (cut) {
      const fragment = box('div', 0, 0, 402, cut, '', 'jw-static')
      fragment.style.backgroundImage = 'url("' + root.querySelector('.shot').src + '")'
    }
    return viewport
  }
  function toast(message) {
    layer.querySelector('.jw-toast')?.remove()
    const el = box('output', 55, 740, 292, 42, message, 'jw-toast', layer)
    later('toast', 1500, () => el.remove())
  }
  routes[id]({ layer, box, field, button, scroll, toast, cancel, later, frame, signal: controller.signal })
  return () => {
    controller.abort()
    timers.forEach(clearTimeout)
    frames.forEach(cancelAnimationFrame)
    layer.getAnimations({ subtree: true }).forEach((a) => a.cancel())
    layer.remove()
  }
}

function countdown({ scroll, box, button, field, later }) {
  scroll(1145, 202)
  const prefix = field(24, 207, 354, 44, '前缀', '倒计时')
  box('div', 24, 260, 140, 20, '后缀', 'jw-caption')
  const suffix = field(24, 289, 354, 44, '后缀', '秒后再次发送验证码')
  const settings = [prefix, suffix]
  function stepper(y, title, initial) {
    box('div', 24, y, 140, 44, title, 'jw-caption')
    const minus = button(208, y, 44, 44, '−', () => update(-1), 'jw-step')
    const input = field(260, y, 66, 44, title, initial, 'jw-count')
    input.inputMode = 'numeric'
    const plus = button(334, y, 44, 44, '+', () => update(1), 'jw-step')
    minus.ariaLabel = '减少' + title
    plus.ariaLabel = '增加' + title
    settings.push(input, minus, plus)
    function update(delta) {
      const value = Math.min(3600, Math.max(0, Number(input.value) + delta))
      input.value = value
      minus.disabled = value === 0
      plus.disabled = value === 3600
    }
    input.oninput = () => {
      input.value = input.value.replace(/\D/g, '').slice(0, 4)
    }
    input.onblur = () => update(0)
    update(0)
    return () => {
      update(0)
      return +input.value
    }
  }
  const getStart = stepper(343, '起始秒数', 7)
  const getEnd = stepper(397, '结束秒数', 0)
  const status = box('output', 24, 510, 354, 22, '', 'jw-status')
  const start = button(
    24,
    453,
    354,
    54,
    '获取验证码',
    () => {
      const a = getStart(),
        b = getEnd()
      if (a <= b) {
        status.textContent = '起始秒数必须大于结束秒数'
        return
      }
      status.textContent = ''
      settings.forEach((el) => (el.disabled = true))
      run(
        start,
        a - b,
        1000,
        (n) => prefix.value + (prefix.value ? ' ' : '') + (n + b) + suffix.value,
        () => {
          settings.forEach((el) => (el.disabled = false))
          getStart()
          getEnd()
          status.textContent = '倒计时结束，可以重新获取验证码'
        },
      )
    },
    'jw-action jw-get',
  )
  function run(el, total, interval, format, done) {
    const text = el.textContent,
      color = el.style.backgroundColor
    const begin = performance.now()
    el.disabled = true
    function tick() {
      const elapsed = performance.now() - begin
      const step = Math.floor(elapsed / interval)
      if (step >= total) {
        el.disabled = false
        el.textContent = text
        el.style.backgroundColor = color
        done?.()
        return
      }
      el.textContent = format(total - step)
      later(el, interval * (step + 1) - elapsed, tick)
    }
    tick()
  }
  const examples = [
    ['2️⃣ 每秒换色闪烁', '开始闪烁倒计时', 20, 2],
    ['3️⃣ 上数到 10（0.5s 间隔）', '0.5s 起步', 10, 1],
    ['4️⃣ 进入即渲染（renderOnInit）', '进入已显示', 10, 3],
    ['5️⃣ 富文本标题（JobsRichText）', '富文本倒计时', 15, 4],
    ['6️⃣ 附件 + 文本富文本', '附件说明', 8, 5],
    ['7️⃣ 运行中锁定', '运行中锁定', 12, 6],
  ]
  examples.forEach(([title, label, total, color], i) => {
    const y = 561 + i * 93.5
    box('div', 24, y - 26, 354, 20, title, 'jw-note')
    const action = button(
      24,
      y,
      354,
      46,
      label,
      () => {
        run(action, total, i === 1 ? 500 : 1000, (n) => {
          if (i === 0) action.style.backgroundColor = palette[n % 2 ? 0 : 2]
          return [
            '闪烁 ' + n + 's',
            '进度 ' + (10 - n) + '/10',
            '剩余 ' + n + 's',
            '剩余 ' + n + ' s',
            '⏱ 附件 ' + n + 's',
            '剩余 ' + n + 's',
          ][i]
        })
      },
      'jw-action',
    )
    action.style.backgroundColor = palette[color]
  })
}

function multi({ scroll, box, button, layer, later }) {
  const rows = [60, 112, 148, 97, 288, 66, 177, 253, 284, 29, 147, 253, 213, 225]
  const ticks = [2, 2, 1, 0.5, 0.5, 1, 2, 2, 1, 1, 1, 1, 1, 1]
  const list = scroll(101 + 60 * 56 + 34)
  const pad = (n) => ('' + n).padStart(2, '0')
  const started = Date.now()
  const items = Array.from({ length: 60 }, (_, i) => {
    const duration = rows[i] ?? 8 + Math.floor(Math.random() * 293)
    const tick = ticks[i] ?? [0.5, 1, 1, 2][Math.floor(Math.random() * 4)]
    const row = box(
      'div',
      16,
      101 + i * 56,
      370,
      56,
      'Row #' + i + '  (tick:' + tick.toFixed(1) + 's, remain:' + duration + 's)',
      'jw-row',
    )
    const label = document.createElement('b')
    row.append(label)
    return { label, tick, end: started + duration * 1000, next: 0 }
  })
  function update() {
    const now = Date.now()
    const offset = Math.floor(list.scrollTop / 56)
    for (const item of items.slice(offset, offset + 15)) {
      if (now < item.next) continue
      const left = Math.max(0, Math.floor((item.end - now - 1) / 1000))
      item.label.textContent = pad(Math.floor(left / 60)) + ':' + pad(left % 60)
      item.next = now + item.tick * 1000
    }
    later('tick', 100, update)
  }
  list.onscroll = update
  update()
  const wisdom = button(
    334,
    54,
    50,
    46,
    '',
    () => {
      const panel = box('section', 12, 127, 378, 694, '', 'jw-help', layer)
      const close = button(
        300,
        10,
        66,
        44,
        '关闭',
        () => {
          panel.remove()
          wisdom.focus({ preventScroll: true })
        },
        '',
        panel,
      )
      const concepts = [
        ['一对一的逻辑关系', '每个模型通过独立标识对应一个逻辑 Timer。'],
        ['TimerMgr 负责托管', '按页面 Scope 管理一组计时器。'],
        ['绝对时间', '用截止时刻减当前时间，避免卡顿造成累积误差。'],
        ['复用前解绑', '离屏后停止刷新，再次出现时重算剩余时间。'],
        ['精准取消', '同时匹配标识和预期实例，避免误停替换后的任务。'],
        ['页面生命周期', '离场暂停，回来恢复，释放时集中清理。'],
        ['先模型，后界面', '用 endAt 计算剩余时间，只刷新可见行。'],
      ]
      box('strong', 20, 20, 260, 30, '时时彩 Demo 的设计智慧', '', panel)
      concepts.forEach(([heading, detail], i) => {
        box('b', 20, 70 + i * 85, 336, 24, heading, '', panel)
        box('div', 20, 95 + i * 85, 336, 46, detail, '', panel)
      })
      close.focus({ preventScroll: true })
    },
    'jw-hot',
    layer,
  )
  wisdom.ariaLabel = '查看设计智慧'
}

function clock({ button, frame, cancel }) {
  const face = button(
    81,
    317,
    240,
    240,
    '',
    () => {
      paused = !paused
      if (paused) cancel('clock')
      else frame('clock', draw)
      face.ariaPressed = String(paused)
    },
    'jw-clock',
  )
  const canvas = document.createElement('canvas')
  canvas.width = canvas.height = 720
  face.append(canvas)
  const ctx = canvas.getContext('2d')
  ctx.scale(3, 3)
  ctx.translate(120, 120)
  function hand(angle, length, width, color, inner = 0) {
    ctx.save()
    ctx.rotate(angle * Math.PI * 2)
    ctx.lineWidth = width
    ctx.strokeStyle = color
    ctx.beginPath()
    ctx.moveTo(0, -inner)
    ctx.lineTo(0, -length)
    ctx.stroke()
    ctx.restore()
  }
  let paused = false,
    last = -1
  function draw() {
    const d = new Date()
    if (reduced() && last === d.getSeconds()) return
    if (last !== d.getSeconds()) {
      last = d.getSeconds()
      face.ariaLabel = '当前时间 ' + d.toLocaleTimeString() + '，点按暂停或继续'
    }
    ctx.clearRect(-120, -120, 240, 240)
    ctx.beginPath()
    ctx.arc(0, 0, 108, 0, Math.PI * 2)
    ctx.strokeStyle = '#ccc'
    ctx.lineWidth = 2
    ctx.stroke()
    ctx.font = '500 12px -apple-system, sans-serif'
    ctx.textAlign = 'center'
    ctx.textBaseline = 'middle'
    ctx.lineCap = 'butt'
    ctx.fillStyle = 'black'
    for (let i = 1; i <= 12; i++) {
      hand(i / 12, 108, 2, 'black', 100)
      ctx.fillText(i, 88 * Math.sin((i * Math.PI) / 6), -88 * Math.cos((i * Math.PI) / 6))
    }
    const sec = d.getSeconds() + (reduced() ? 0 : d.getMilliseconds() / 1000)
    const min = d.getMinutes() + sec / 60
    ctx.lineCap = 'round'
    hand(min / 60, 78, 4, '#8e8e93')
    hand((d.getHours() + min / 60) / 12, 57, 6, 'black')
    hand(sec / 60, 96, 1.5, 'red')
    ctx.beginPath()
    ctx.arc(0, 0, 3, 0, Math.PI * 2)
    ctx.fill()
  }
  frame('clock', draw)
}

function manager({ scroll, box, button, later, cancel, signal }) {
  scroll(1850, 490, '#f5f5fa')
  box('div', 16, 490, 370, 84, '', 'jw-kind')
  box('div', 32, 500, 338, 36, '', 'jw-segment')
  const engines = ['GCD', 'DisplayLink', 'NSTimer']
  let kind = 0,
    active = -1,
    a = 0,
    b = 0,
    paused = false,
    runningB = false,
    single = false
  const note = box('div', 32, 541, 338, 20, '', 'jw-kind-text')
  const segments = engines.map((engine, i) =>
    button(32 + 112 * i, 502, 112, 32, engine, () => select(i), 'jw-engine'),
  )
  function select(i) {
    kind = i
    segments.forEach((segment, k) => (segment.ariaPressed = String(k === i)))
    note.textContent =
      '当前 ' +
      engines[i] +
      '：' +
      ['适合普通周期任务，按秒观察最直观。', '按每秒 30 次的节奏刷新。', '适合由 RunLoop 管理的周期任务。'][i]
  }
  select(0)
  function card(y, h, title, detail) {
    box('div', 16, y, 370, h, '', 'jw-group')
    box('strong', 32, y + 16, 338, 22, title, 'jw-heading')
    return box('div', 32, y + 42, 338, 44, detail, 'jw-detail')
  }
  const status = card(588, 158, '实时实验状态', '已回到前台：如果 A 曾被后台自动暂停，现在已经恢复。')
  const metrics = ['A 持续任务', 'B 后台取消', '一次性任务'].map((s, i) =>
    box('div', 32 + i * 115, 659, 107, 72, s, 'jw-metric'),
  )
  function render(shot) {
    metrics[0].textContent = 'A 持续任务\n' + a + ' 次'
    metrics[1].textContent = 'B 后台取消\n' + b + ' 次'
    if (shot) metrics[2].textContent = '一次性任务\n' + shot
  }
  render('未启动')
  const log = box('pre', 32, 1500, 338, 270, '', 'jw-log')
  function report(s) {
    status.textContent = s
    log.textContent = (new Date().toLocaleTimeString() + '  ' + s + '\n' + log.textContent).slice(0, 3000)
    log.scrollTop = 0
  }
  function startA() {
    const gap = active === 1 ? 1000 / 30 : 1000
    const start = performance.now(),
      initial = a
    const tick = () => {
      const elapsed = performance.now() - start
      const count = Math.floor(elapsed / gap)
      a = initial + count
      render()
      later('A', Math.max(1, (count + 1) * gap - elapsed), tick)
    }
    tick()
  }
  function startB() {
    runningB = true
    later('B', 700, () => {
      b++
      render()
      startB()
    })
  }
  function clear() {
    for (const id of ['A', 'B', 'C']) cancel(id)
    paused = runningB = single = false
    active = -1
    a = b = 0
    render('未启动')
  }
  function experiment(index, title, detail, actions) {
    const y = 760 + index * 173
    card(y, 159, '实验 ' + (index + 1) + ' · ' + title, detail)
    actions.forEach(([label, color, fn], i) => {
      button(32 + i * 174, y + 87, 164, 48, label, fn, 'jw-action').style.backgroundColor = color
    })
  }
  experiment(
    0,
    '创建与同 ID 替换',
    '先创建 A、B 两个持续任务，再用相同 identifier 替换 A，观察计数继续由新内核接管。',
    [
      [
        '创建 A + B',
        palette[1],
        () => {
          clear()
          active = kind
          startA()
          startB()
          report('已创建 A（' + engines[kind] + '）和 B（GCD）。')
        },
      ],
      [
        '同 ID 替换 A',
        palette[0],
        () => {
          if (active < 0) return report('请先创建 A + B。')
          select((kind + 1) % 3)
          active = kind
          paused = false
          startA()
          report('已用 ' + engines[kind] + ' 替换同 ID 的 A，保留计数。')
        },
      ],
    ],
  )
  experiment(
    1,
    '暂停与前后台策略',
    '手动暂停的 A 在返回前台后仍暂停。正常运行的 A 切到后台自动暂停，回到前台恢复。B 会被移除。',
    [
      [
        '手动暂停 A',
        palette[6],
        () => {
          if (active < 0) return report('请先创建 A + B。')
          cancel('A')
          paused = true
          report('A 已手动暂停。')
        },
      ],
      [
        '恢复 A',
        palette[2],
        () => {
          if (!paused) return report('当前没有手动暂停的 A。')
          paused = false
          startA()
          report('A 已恢复。')
        },
      ],
    ],
  )
  experiment(2, '一次性任务', '启动后等待 2 秒，任务只触发一次。可以在执行前取消并移除。', [
    [
      '启动 2 秒任务',
      palette[3],
      () => {
        single = true
        report('一次性任务已启动。')
        render('等待中')
        later('C', 2000, () => {
          single = false
          render('已完成')
          report('一次性任务已触发并移除。')
        })
      },
    ],
    [
      '取消并移除',
      palette[4],
      () => {
        if (!single) return report('当前没有待执行的一次性任务。')
        single = false
        cancel('C')
        render('已取消')
        report('一次性任务已取消并移除。')
      },
    ],
  ])
  experiment(3, '检查与集中清理', '查看当前仍由 Manager 托管的 identifier，或一次性停止并移除所有任务。', [
    [
      '查看活跃 ID',
      '#8e8e93',
      () =>
        report(
          '当前活跃 ID：' +
            ([active >= 0 ? 'A' : '', runningB ? 'B' : '', single ? 'C' : ''].filter(Boolean).join('、') ||
              '无'),
        ),
    ],
    [
      '停止并清空全部',
      '#ff3b30',
      () => {
        clear()
        report('Manager 已清空，所有计数归零。')
      },
    ],
  ])
  box('strong', 32, 1460, 200, 25, '实验日志', 'jw-heading')
  button(270, 1454, 98, 36, '清除日志', () => (log.textContent = ''), 'jw-clear')
  document.addEventListener(
    'visibilitychange',
    () => {
      if (document.hidden) {
        cancel('A')
        cancel('B')
        runningB = false
        report('进入后台，运行中的 A 已暂停，B 已移除。')
      } else if (active >= 0 && !paused) {
        startA()
        report('回到前台，A 已自动恢复。')
      }
    },
    { signal },
  )
}

function worker({ scroll, box, button, field, later, cancel }) {
  scroll(1490, 518)
  box('div', 12, 518, 378, 261, '', 'jw-panel')
  const state = box('div', 28, 518, 346, 24, '', 'jw-summary')
  box('b', 28, 554, 346, 21, '关键词输入（观察 debounce / distinctUntilChanged）', 'jw-clipped')
  const input = field(28, 579, 346, 45, '关键词输入')
  input.placeholder = '请输入搜索词，例如：会员、折扣、年卡'
  box(
    'b',
    28,
    639,
    346,
    21,
    '计数操作（观察 ever / once / interval / skip / take / everAll / combineLatest）',
    'jw-clipped',
  )
  box('div', 12, 791, 378, 270, '', 'jw-group jw-soft')
  box('strong', 28, 808, 346, 26, '本页重点', 'jw-head')
  box(
    'div',
    32,
    842,
    340,
    206,
    'ever：每次变化都响应\nonce：只响应第一次变化\ninterval：指定时间窗口内只接收一次\ndebounce：输入停止一段时间后再响应\neverAll：多个源任意一个变化都会响应\nskip：跳过前 N 次\ntake：只消费前 N 次\ndistinctUntilChanged：重复值不再触发\ncombineLatest：把多个源的最新值合并成一个新状态',
    'jw-rules',
  )
  box('div', 12, 1073, 378, 380, '', 'jw-group jw-soft')
  box('strong', 28, 1090, 346, 26, '实时日志', 'jw-head')
  const feed = box('pre', 28, 1130, 346, 300, '暂无日志。\n\n请点击上方按钮或输入文字开始演示。', 'jw-log')
  let count = 0,
    keyword = '',
    last = -Infinity
  const messages = []
  const log = (msg) => {
    messages.unshift(msg)
    if (messages.length > 150) messages.pop()
    feed.textContent = messages.map((m, i) => '[' + (i + 1) + '] ' + m).join('\n')
    feed.scrollTop = 0
  }
  function summary(changed) {
    const s = 'count = ' + count + '，keyword = ' + (keyword || '<empty>')
    state.textContent = '当前状态：' + s
    if (changed) log('combineLatest → ' + s)
  }
  function increase() {
    count++
    log('ever → count = ' + count)
    if (count === 1) log('once → 首次 count = ' + count)
    const now = performance.now()
    if (now - last >= 1000) {
      last = now
      log('interval → 1 秒窗口内接收 count = ' + count)
    }
    log('everAll → count = ' + count)
    if (count > 2) log('skip(2) → count = ' + count)
    if (count <= 3) log('take(3) → count = ' + count)
    summary(true)
  }
  function change(text) {
    const changed = keyword !== text
    keyword = input.value = text
    log('everAll → keyword = ' + text)
    if (changed) log('distinct → keyword = ' + text)
    later('debounce', 600, () => log('debounce → keyword = ' + text))
    summary(true)
  }
  input.oninput = () => change(input.value)
  const playback = ['a', 'ab', 'abc', 'abc', 'abcd', 'abcd']
  const actions = [
    ['计数 +1', increase],
    [
      '连续触发',
      () => {
        log('开始执行：连续触发 5 次 count 递增')
        for (let i = 1; i <= 5; i++) later('increment' + i, i * 120, increase)
      },
    ],
    [
      '回放输入',
      () => {
        log('开始执行：回放输入序列 ' + playback.join(' → '))
        playback.forEach((v, i) => later('play' + i, i * 150, () => change(v)))
      },
    ],
    [
      '重置演示',
      () => {
        playback.forEach((_, i) => {
          cancel('play' + i)
          cancel('increment' + i)
        })
        cancel('debounce')
        keyword = input.value = ''
        count = messages.length = 0
        last = -Infinity
        summary()
        log('演示已重置')
      },
    ],
  ]
  actions.forEach(([text, fn], i) =>
    button(28 + (i % 3) * 119.5, i === 3 ? 721 : 667, 107, 42, text, fn, 'jw-worker'),
  )
  summary()
}

function number({ box, button, field, frame, cancel }) {
  const display = box('div', 29, 124, 344, 76, '60', 'jw-number')
  const fields = ['起点（默认 60）', '终点（默认 0）'].map((title, i) => {
    const el = field(16 + 191 * i, 275, 179, 44, title, '', 'jw-digits')
    el.inputMode = 'numeric'
    el.placeholder = title
    el.oninput = () => {
      el.value = el.value.replace(/\D/g, '').slice(0, 15)
      if (!i) {
        stop()
        display.textContent = el.value || '60'
      }
    }
    return el
  })
  let remaining = 0,
    target = 0,
    paused = false
  function stop() {
    cancel('numbers')
    paused = false
    pause.textContent = '停止'
    pause.disabled = true
  }
  function run(start, duration) {
    const begin = performance.now()
    pause.disabled = false
    pause.textContent = '停止'
    paused = false
    frame('numbers', (now) => {
      remaining = Math.max(0, duration - Math.max(0, now - begin))
      display.textContent = Math.round(target + ((start - target) * remaining) / duration)
      if (!remaining) {
        stop()
        return false
      }
    })
  }
  button(
    16,
    331,
    179,
    44,
    '启动',
    () => {
      target = +(fields[1].value || 0)
      run(+(fields[0].value || 60), 2500)
    },
    'jw-action',
  )
  const pause = button(
    207,
    331,
    179,
    44,
    '停止',
    () => {
      if (paused) run(+display.textContent, remaining)
      else {
        cancel('numbers')
        paused = true
        pause.textContent = '继续'
      }
    },
    'jw-action jw-pause',
  )
  pause.disabled = true
}

function prices({ field, button, frame, toast }) {
  const fields = [
    [99, 199],
    [199, 99],
    [99, 299],
    [199, 9],
  ].map((pair, i) =>
    pair.map((value, k) => {
      const el = field(
        16 + 130 * k,
        [153, 296, 451, 598][i],
        120,
        36,
        '第' + (i + 1) + '组' + (k ? '终点' : '起点'),
        '',
        'jw-price-field',
      )
      el.placeholder = '默认：' + value
      el.inputMode = 'decimal'
      el.oninput = () => {
        el.value = el.value
          .replace(/[^0-9.]/g, '')
          .replace(/(\..*)\./, '$1')
          .slice(0, 10)
      }
      return () => (Number.isFinite(+el.value) && el.value !== '' ? +el.value : value)
    }),
  )
  const text = [
    '¥99',
    '会员价格\n原价 ¥199 /月',
    '★  ¥99 /月',
    '◷  限时折扣\n倒计时 199 秒',
    '◷  限时折扣\n倒计时 199 秒',
  ]
  text.forEach((title, i) => {
    const btn = button(
      16,
      [199, 342, 497, 644, 720][i],
      370,
      [52, 65, 56, 65, 65][i],
      '',
      () => {
        const [from, to] = fields[Math.min(i, 3)].map((read) => read())
        const start = performance.now()
        frame(btn, (now) => {
          const p = Math.min(1, Math.max(0, (now - start) / 10000))
          const n = from + (to - from) * p
          const value = n.toLocaleString('en-US', {
            minimumFractionDigits: i < 3 ? 2 : 0,
            maximumFractionDigits: i < 3 ? 2 : 0,
          })
          btn.textContent = [
            '¥' + value,
            '会员价格\n原价 ¥' + value + ' /月',
            '★  ¥' + value + ' /月',
            '◷  限时折扣\n倒计时 ' + value + ' 秒',
          ][Math.min(i, 3)]
          if (p === 1) {
            toast('动画结束')
            return false
          }
        })
      },
      'jw-action jw-price',
    )
    btn.ariaLabel = title
    btn.style.setProperty('--fill', [palette[0], '#333', palette[1], palette[4], palette[4]][i])
  })
}

function rotation({ button, box }) {
  let index = 0
  const label = button(
    121,
    186,
    160,
    160,
    '输入的内容',
    () => {
      index++
      label.style.transform = 'rotate(' + (-90 + 90 * index) + 'deg)'
      note.textContent = '文字方向：朝' + ['左', '上', '右', '下'][index % 4]
    },
    'jw-rotate',
  )
  label.ariaLabel = '切换文字方向'
  const note = box('output', 81, 404, 240, 30, '文字方向：朝左', 'jw-direction')
}

function cards({ box, button, later }) {
  box('div', 0, 200, 402, 595, '', 'jw-white')
  const stack = Array.from({ length: 6 }, () => box('div', 24, 246, 354, 430, '', 'jw-card'))
  const hint = box('strong', 25, 26, 100, 42, '', 'jw-stamp', stack[0])
  const hit = button(24, 246, 354, 430, '', () => {}, 'jw-hot jw-swipe')
  let current = 0,
    start,
    moving = false
  const degrees = (i) => i * (i % 2 ? -2.2 : 2.2)
  function render(x = 0, y = 0, animate = false) {
    const p = Math.min(1, Math.abs(x) / 100)
    stack.forEach((card, i) => {
      if (!card.firstChild || card.firstChild === hint) card.prepend(document.createTextNode(''))
      card.firstChild.nodeValue = (current + i) % 10
      card.style.transition = animate && !reduced() ? 'transform .25s ease-out,opacity .25s' : 'none'
      card.style.zIndex = 6 - i
      card.style.opacity = i === 5 ? p : 1
      const shift = i - p
      const angle = degrees(i) * (1 - p) + degrees(i - 1) * p
      card.style.transform = i
        ? 'translateY(' + shift * 15 + 'px) rotate(' + angle + 'deg) scale(' + (1 - shift * 0.035) + ')'
        : 'translate(' + x + 'px,' + y + 'px) rotate(' + (x / 402) * 15 + 'deg)'
    })
    hint.style.opacity = p
    hint.textContent = x < 0 ? 'LEFT' : 'RIGHT'
    hint.classList.toggle('jw-right', x > 0)
    hit.ariaLabel = '卡片 ' + current + '，左右拖动或按方向键切换'
  }
  function drop(dir) {
    if (moving) return
    moving = true
    render(dir * 562, 30, true)
    stack[0].style.opacity = 0
    later('slide', reduced() ? 0 : 250, () => {
      current = (current + 1) % 10
      moving = false
      render()
    })
  }
  hit.onpointerdown = (e) => {
    if (e.button || moving || start) return
    start = { x: e.offsetX, y: e.offsetY, id: e.pointerId }
    hit.setPointerCapture(e.pointerId)
  }
  hit.onpointermove = (e) => {
    if (e.pointerId === start?.id) render(e.offsetX - start.x, e.offsetY - start.y)
  }
  hit.onpointerup = (e) => {
    if (e.pointerId !== start?.id) return
    const x = e.offsetX - start.x
    start = null
    if (Math.abs(x) >= 100) drop(Math.sign(x))
    else render(0, 0, true)
  }
  hit.onlostpointercapture = () => {
    if (start) {
      start = null
      render(0, 0, true)
    }
  }
  hit.onkeydown = (e) => {
    if (['ArrowLeft', 'ArrowRight'].includes(e.key)) {
      e.preventDefault()
      drop(e.key === 'ArrowLeft' ? -1 : 1)
    }
  }
  render()
}

function likes({ button, box, later, cancel, signal }) {
  const thumb =
    '<svg viewBox="0 0 24 24" aria-hidden="true"><path fill="currentColor" d="M7.5 20.4C6 19 5.3 17 5.3 15c0-2.7 1.4-5 3.8-7.1L14 1.7c.7-1 2.7-.3 2.6 1.6l-.8 5.2h4.5c2.7 0 2.6 3.1 1.1 4 1 1.3.6 3.1-.8 3.8.7 1.5-.1 2.8-1.3 3.1.4 1.7-.8 2.9-2.4 2.9h-4.3c-2 0-3.9-.7-5.1-1.9M4.7 10C.6 10 0 20 5.8 21 3 18 2.4 14 4.7 10"/></svg>'
  let active = false,
    pointer,
    consumed = false
  const like = button(
    153,
    250,
    96,
    96,
    '',
    (e) => {
      if (!consumed || !e.detail) select(!active)
      consumed = false
    },
    'jw-like',
  )
  like.innerHTML = thumb
  like.ariaLabel = '点赞，长按连续冒泡'
  function select(value) {
    active = value
    like.ariaPressed = String(active)
  }
  function emit() {
    if (pointer == null) return
    consumed = true
    select(true)
    like.classList.add('jw-press')
    if (reduced()) return
    const bubble = box('span', 184, 249, 34, 34, '', 'jw-bubble')
    bubble.innerHTML = thumb
    const dx = Math.random() * 116 - 58
    const anim = bubble.animate(
      [
        { opacity: 0, transform: 'scale(.5)' },
        { opacity: 1, offset: 0.18 },
        { opacity: 0, transform: 'translate(' + dx + 'px,-190px) scale(1.25)' },
      ],
      { duration: 920, easing: 'ease-out' },
    )
    anim.onfinish = () => bubble.remove()
    later('emit', 160, emit)
  }
  select(false)
  like.oncontextmenu = (e) => e.preventDefault()
  like.onpointerdown = (e) => {
    if (e.button || pointer != null) return
    consumed = false
    pointer = e.pointerId
    like.setPointerCapture(pointer)
    later('emit', 320, emit)
  }
  function end() {
    pointer = null
    cancel('emit')
    like.classList.remove('jw-press')
  }
  like.onlostpointercapture = end
  window.addEventListener('blur', end, { signal })
}

function hit(button, x, y, w, h, name, fn, cls = '', parent) {
  const target = button(x, y, w, h, '', fn, cls, parent)
  target.setAttribute('aria-label', name)
  return target
}

function taskCenter({ box, button, scroll, later, cancel, toast }) {
  scroll(1490, 807)
  const heartbeat = box('div', 26, 527, 350, 89, '', 'jw-task')
  const metrics = box('div', 26, 580, 350, 37, '', 'jw-task jw-metrics')
  box('div', 16, 803, 370, 121, '', 'jw-task-bg')
  const burst = box('div', 26, 808, 350, 68, '', 'jw-task')
  box('div', 16, 940, 370, 477, '', 'jw-task-bg')
  box('div', 31, 957, 344, 25, '演示三：观察流 = statusChanges + executionStream', 'jw-clipped')
  box(
    'div',
    31,
    992,
    341,
    64,
    '打开观察后，这个页面会同时监听 Manager 级状态变化流、heartbeat 和 burst 的执行流。',
    'jw-note',
  )
  const status = box('div', 31, 1064, 340, 25, '观察状态：未开启', 'jw-caption')
  const logs = box('div', 31, 1148, 340, 246, '--', 'jw-log jw-task-logs')
  const history = []
  let state = 'paused',
    count = 0,
    observing = false,
    left = null,
    burstState = '尚未创建'
  const time = (seconds = 0) => new Date(Date.now() + seconds * 1000).toTimeString().slice(0, 8)
  function log(s) {
    history.push(time() + '  ' + s)
    if (history.length > 120) history.shift()
    logs.textContent = history.join('\n') || '--'
    logs.scrollTop = logs.scrollHeight
  }
  function update() {
    const [life, manager] = {
      paused: ['suspended / 已挂起', 'suspend / 暂停'],
      running: ['running / 运行中', 'running / 运行中'],
      removed: ['--', '--'],
    }[state]
    heartbeat.textContent =
      'Component.lifecycle: ' +
      life +
      '\nManager.status: ' +
      manager +
      '\nnextFireDate: ' +
      (state === 'running' ? time(1) : '--')
    metrics.textContent = '累计执行：' + count + ' 次\nattach tag: TaskCenterDemo.heartbeat'
  }
  function fire() {
    if (state === 'removed') return toast('请先重建心跳任务')
    count++
    log((observing ? '执行流 [heartbeat] ' : 'heartbeat ') + '第 ' + count + ' 次触发')
    update()
  }
  function beat() {
    if (state !== 'running') return
    fire()
    later('heartbeat', 1000, beat)
  }
  function transition(next) {
    if (next === state && next === 'running') return
    if (state === 'removed' && next === 'paused') return
    cancel('heartbeat')
    cancel('async')
    state = next
    if (next === 'new' || next === 'removed') count = 0
    if (next === 'new') state = 'paused'
    log((observing ? '状态流 ' : '') + 'heartbeat → ' + next)
    if (next === 'running') beat()
    update()
  }
  function displayBurst(delay = 0) {
    burst.textContent =
      '状态：' +
      burstState +
      '\n剩余次数：' +
      (left ?? '--') +
      '\n下次触发：' +
      (delay ? time(delay) : '--') +
      '\nattach tag: TaskCenterDemo.burst'
  }
  function runBurst() {
    left--
    log((observing ? '执行流 [burst] ' : 'burst ') + '第 ' + (3 - left) + ' 次触发')
    burstState = left ? '运行中' : '已完成'
    displayBurst(left ? 1 : 0)
    if (left) later('burst', 1000, runBurst)
  }
  function observe(on) {
    observing = on
    status.textContent = '观察状态：' + (on ? '已开启' : '已停止')
    log(status.textContent)
  }
  function controls(y, arr, actions) {
    arr.forEach((label, i) => button(28 + 115 * i, y, 115, 37, label, actions[i], 'jw-link jw-task-control'))
  }
  controls(621, ['开始', '暂停', '立即执行'], [() => transition('running'), () => transition('paused'), fire])
  controls(
    659,
    ['异步触发', '重建', '移除'],
    [() => later('async', 100, fire), () => transition('new'), () => transition('removed')],
  )
  controls(
    879,
    ['启动', '终止', '重建'],
    [
      () => {
        left = 3
        burstState = '等待执行'
        displayBurst(2)
        log('burst 将在 2 秒后开始')
        later('burst', 2000, runBurst)
      },
      () => {
        cancel('burst')
        burstState = '已终止'
        displayBurst()
        log('burst 已终止')
      },
      () => {
        cancel('burst')
        left = 3
        burstState = '已重建'
        displayBurst()
        log('burst 已重建')
      },
    ],
  )
  controls(
    1095,
    ['开启观察', '停止观察', '清空日志'],
    [
      () => observe(true),
      () => observe(false),
      () => {
        history.length = 0
        logs.textContent = '--'
      },
    ],
  )
  update()
  displayBurst()
}

function marquee({ box, button, scroll, field, toast, layer }) {
  const view = scroll(1280, 0)
  view.style.height = '691px'
  const groups = [],
    samples = []
  const positions = [110, 172, 234, 296, 370, 432, 494, 556, 630, 692, 766, 828, 890]
  const arrows = ['⬆', '⬇', '⬅', '➡']
  const directions = ['向上', '向下', '向左', '向右']
  for (const [i, y] of positions.entries()) {
    const count = i === 8 ? 1 : i === 9 ? 2 : i === 10 ? 0 : 3
    const vertical = i < 8 && i % 4 < 2
    const axis = vertical ? 'Y' : 'X'
    const step = vertical ? 50 : i === 2 || i === 3 ? 150 : 370
    const move = i < 8 && i % 2 === 1 ? 1 : -1
    const pane = box('div', 16, y, 370, 50, '', 'jw-banner')
    const track = box('div', 0, 0, 370, 50, '', '', pane)
    const names = []
    for (let n = 1; n <= count; n++) {
      const title =
        i < 8
          ? directions[i % 4] + (i < 4 ? '连续' : '间隔') + ' · ' + (i < 6 ? '公告 ' : 'Banner ') + n
          : i === 8
            ? '极端 · 只有 1 个按钮'
            : i === 9
              ? '极端 · 按钮 ' + n + '/2'
              : '我是UIButton主标题@' + (i === 11 ? 'SDWebImage' : 'Kingfisher')
      const subtitle =
        i < 4
          ? '更多内容 ' + n
          : i < 6
            ? '每 1 秒翻页'
            : i < 8
              ? '轮播图' + (i === 6 ? '左弹' : '右弹')
              : i === 8
                ? '测试少量数据源'
                : i === 9
                  ? '测试 2 个按钮'
                  : (i === 11 ? 'SDWebImage' : 'Kingfisher') + ' ' + n
      names.push([title, subtitle])
      samples.push({ i, n, title, subtitle })
    }
    const draw = (origin) => {
      track.replaceChildren()
      for (let j = -count; j < (i === 2 || i === 3 ? 2 : 1) * count; j++) {
        const [name, subtitle] = names[((move > 0 ? -j : j) + origin + 2 * count) % count]
        const tile = button(
          vertical ? 0 : j * step,
          vertical ? j * step : 0,
          vertical ? 370 : step,
          50,
          '',
          () => toast(name),
          'jw-banner-item',
          track,
        )
        const icon = document.createElement('b')
        icon.textContent = i < 8 ? arrows[i % 4] : i === 8 ? '❶' : '❷'
        const label = document.createElement('span')
        label.textContent = name
        const sub = document.createElement('small')
        sub.textContent = subtitle
        label.append(sub)
        tile.append(icon, label)
        if (j < 0 || j >= count) tile.tabIndex = -1
      }
    }
    draw(0)
    let anim
    if (count > 1 && !reduced()) {
      const continuous = i < 4 || i === 9
      const seconds = continuous ? step / (vertical || i === 9 ? 40 : 60) : i === 6 || i === 7 ? 1.5 : 1
      const keyframes = []
      for (let n = 0; n <= count; n++) {
        const transform = 'translate' + axis + '(' + move * step * n + 'px)'
        keyframes.push({ transform, offset: n / count })
        if (!continuous && n < count)
          keyframes.push({ transform, offset: (n + 0.75) / count, easing: 'ease-in-out' })
      }
      anim = track.animate(keyframes, { duration: seconds * count * 1000, iterations: Infinity })
    }
    groups.push({ draw, anim })
  }
  const template = button(
    12,
    728,
    378,
    64,
    samples[0].title + '\n' + samples[0].subtitle,
    () => toast(template.textContent),
    'jw-template',
    layer,
  )
  box('div', 12, 792, 378, 77, '', 'jw-banner jw-toolbar', layer)
  const input = field(12, 796, 212, 40, '原按钮序号', '0')
  layer.append(input)
  input.inputMode = 'numeric'
  function inspect() {
    const sample = samples[Number(input.value)]
    if (!sample) return toast('请输入 0 ～ ' + (samples.length - 1) + ' 的序号')
    groups.forEach((g) => {
      if (g.anim) {
        g.anim.pause()
        g.anim.currentTime = 0
      }
    })
    groups[sample.i].draw(sample.n - 1)
    template.textContent = sample.title + '\n' + sample.subtitle
    view.scrollTop = Math.max(positions[sample.i] - 320, 0)
    again.hidden = false
  }
  button(224, 795, 168, 44, '巡检原按钮 / 显示 clone', inspect, 'jw-link jw-inspect', layer)
  const again = button(
    12,
    840,
    378,
    28,
    '恢复滚动',
    () => {
      groups.forEach((g) => g.anim?.play())
      again.hidden = true
    },
    'jw-link',
    layer,
  )
  again.hidden = true
  input.onkeydown = (e) => {
    if (e.key === 'Enter') {
      input.blur()
      inspect()
    }
  }
}

// Pointer coordinates are projected from the phone back into UIKit points.
function pan(el, onChange, onEnd) {
  let origin
  el.onpointerdown = (e) => {
    if (!e.isPrimary || e.button !== 0) return
    const rect = el.getBoundingClientRect()
    origin = { x: e.clientX, y: e.clientY, k: el.offsetWidth / rect.width, id: e.pointerId }
    e.target.setPointerCapture(e.pointerId)
  }
  const move = (e) => [(e.clientX - origin.x) * origin.k, (e.clientY - origin.y) * origin.k]
  el.onpointermove = (e) => {
    if (e.pointerId === origin?.id) onChange(...move(e))
  }
  el.onpointerup = el.onpointercancel = (e) => {
    if (e.pointerId !== origin?.id) return
    const result = move(e)
    origin = null
    onEnd(...result, e.type === 'pointercancel')
  }
}

function avatar({ box, button, toast, later }) {
  const icons = ['☀︎', '❧', '☾', '➤']
  const colors = ['#ff9500', '#34c759', '#af52de', '#00c3d0']
  const names = ['太阳', '绿叶', '月亮', '纸飞机']
  let current = 0,
    history = [1, 2, 3],
    active = 0
  const gallery = box('div', 0, 101, 402, 739)
  const cover = hit(
    button,
    0,
    101,
    402,
    739,
    '下拉头像查看历史',
    (e) => {
      if (!e.detail) show()
    },
    'jw-drag',
  )
  const icon = box('div', 159, 105, 84, 88, '', 'jw-avatar')
  function render() {
    icon.textContent = icons[current]
    icon.style.color = colors[current]
    icon.hidden = current === 0
    icon.style.transform = ''
  }
  const collapse = () => {
    gallery.replaceChildren()
    icon.hidden = false
    cover.hidden = false
    render()
  }
  function show() {
    if (!history.length) return toast('没有更多历史头像')
    cover.hidden = true
    icon.hidden = true
    const panel = box('div', 0, 0, 402, 739, '', 'jw-white', gallery)
    hit(button, 0, 483, 402, 256, '收起头像历史', collapse, '', panel)
    const page = button(24, 24, 354, 354, '', choose, 'jw-avatar jw-drag', panel)
    const dots = box('div', 0, 386, 402, 25, '', 'jw-avatar-dots', panel)
    const select = button(122, 412, 158, 45, '设为当前头像', choose, 'jw-action', panel)
    function choose() {
      const [id] = history.splice(active, 1)
      history.unshift(current)
      current = id
      active = 0
      collapse()
      toast('已设为当前头像 · ' + names[current])
    }
    function turn(d) {
      active = (active + history.length + d) % history.length
      page.textContent = icons[history[active]]
      page.style.color = colors[history[active]]
      dots.textContent = history.map((_, i) => (i === active ? '●' : '○')).join('  ')
      select.setAttribute('aria-label', '设为当前头像 · ' + names[history[active]])
    }
    button(14, 412, 90, 45, '上一张', () => turn(-1), 'jw-link', panel)
    button(298, 412, 90, 45, '下一张', () => turn(1), 'jw-link', panel)
    button(
      126,
      466,
      150,
      45,
      '删除',
      () => {
        history.splice(active, 1)
        if (history.length) turn(0)
        else collapse()
      },
      'jw-clear',
      panel,
    )
    let moved = false
    page.onclick = (e) => {
      if (!moved || e.detail === 0) choose()
    }
    pan(
      page,
      (x, y) => {
        moved = Math.hypot(x, y) > 12
        page.style.transform = 'translate(' + x * 0.5 + 'px,' + Math.min(y * 0.25, 0) + 'px)'
      },
      (x, y, cancelled) => {
        page.style.transform = ''
        if (!cancelled && y < -55) collapse()
        else if (!cancelled && Math.abs(x) > 35) turn(x > 0 ? -1 : 1)
        later('drag', 0, () => {
          moved = false
        })
      },
    )
    turn(0)
  }
  pan(
    cover,
    (_, y) => {
      icon.hidden = false
      icon.style.transform =
        'translateY(' +
        Math.min(100, Math.max(0, y * 0.55)) +
        'px) scale(' +
        (1 + Math.min(2, Math.max(0, y / 65))) +
        ')'
    },
    (_, y, cancelled) => {
      render()
      if (!cancelled && (y > 52 || Math.abs(y) < 6)) show()
    },
  )
  render()
}

function bullets({ button, toast }) {
  const samples = [
    [
      '• 我是中国人我是中国人我是中国人我是中国人我是中国人',
      '• 你是日本人你是日本人你是日本人你是日本人你是日本人',
    ],
    [
      'Your deposit will be successfully credited to your wallet once the transaction completed.',
      'In case you meet any problem in deposit, please contact our CS.',
      'Additional information can be found on our website.',
    ],
  ]
  for (const [i, strings] of samples.entries()) {
    const top = i === 0 ? 128 : 213
    const target = hit(
      button,
      101,
      top,
      200,
      i === 0 ? 67 : 118,
      '切换' + (i ? '英文' : '中文') + '悬挂缩进',
      () => {
        if (target.childElementCount) {
          target.replaceChildren()
          toast('已恢复悬挂缩进')
        } else {
          strings.forEach((text) => {
            const row = document.createElement('span')
            row.textContent = text
            target.append(row)
          })
          toast('普通换行 · 再点恢复悬挂缩进')
        }
      },
      'jw-bullets ' + (i ? 'jw-english' : ''),
    )
  }
}

function fold({ button, scroll }) {
  const view = scroll(2000, 0)
  const rows = []
  function layout() {
    let y = 118
    for (const row of rows) {
      row.style.top = y + 'px'
      const expanded = row.getAttribute('aria-expanded') === 'true'
      row.style.height = expanded ? '244px' : '76px'
      y += expanded ? 260 : 92
    }
    view.firstElementChild.style.height = y + 36 + 'px'
  }
  for (let i = 0; i < 20; i++) {
    const row = button(
      16,
      118 + i * 92,
      370,
      76,
      '',
      () => {
        row.setAttribute('aria-expanded', String(row.getAttribute('aria-expanded') !== 'true'))
        layout()
      },
      'jw-fold',
    )
    row.setAttribute('aria-expanded', 'false')
    const title = document.createElement('b')
    title.textContent = 'Row ' + i
    const small = document.createElement('small')
    small.textContent = 'Tap to fold / unfold'
    const detail = document.createElement('span')
    detail.textContent = '展开区域内容（可换成任意自定义 UI）\n\nIndex = ' + i
    row.append(title, small, detail)
    rows.push(row)
  }
  layout()
}

function subpage({ layer, button, box }, title) {
  const panel = box('div', 0, 56, 402, 818, '', 'jw-subpage', layer)
  box('div', 75, 0, 252, 45, title, 'jw-subtitle', panel)
  const view = box('div', 0, 45, 402, 773, '', 'jw-scroll jw-panel', panel)
  button(0, 0, 74, 45, '‹ 返回', () => panel.remove(), 'jw-link', panel)
  if (!reduced())
    panel.animate([{ transform: 'translateX(100%)' }, { transform: 'none' }], {
      duration: 260,
      easing: 'ease-out',
    })
  return view
}

function wallet(ui) {
  const { button, box, toast } = ui
  const brands = ['VISA', 'Mastercard', 'VISA', 'UnionPay', 'Debit', 'Credit', 'VISA']
  const banks = ['上海银行', '国泰世华', '台湾银行', '嘉华银行', '包头银行', '成都银行', '南充商业银行']
  const gradients = [
    [4, 0],
    [5, 6],
    [2, 0],
    [3, 2],
    [1, 2],
    [5, 6],
    [0, 1],
  ]
  for (const [mode, title] of ['只开合点击的卡片', '开合全部卡片'].entries()) {
    hit(button, 16, 135 + 86 * mode, 370, 86, title, () => {
      const view = subpage(ui, title)
      box('div', 26, 29, 350, 26, '我的银行卡', 'jw-head', view)
      box('div', 26, 57, 350, 20, '点击银行卡，可展开查看', 'jw-note', view)
      const cards = banks.map((name, i) => {
        const el = button(
          16,
          93 + i * 62,
          370,
          188,
          '',
          () => {
            const next = el.getAttribute('aria-expanded') !== 'true'
            for (const card of cards)
              if (mode || card === el) card.setAttribute('aria-expanded', String(next))
            arrange()
          },
          'jw-wallet',
          view,
        )
        el.setAttribute('aria-expanded', 'false')
        const [a, b] = gradients[i]
        el.style.background = 'linear-gradient(120deg,' + palette[a] + ',' + palette[b] + ')'
        box('b', 24, 19, 215, 24, name, '', el)
        box('span', 235, 21, 112, 22, brands[i], 'jw-brand', el)
        box('span', 24, 89, 326, 30, '••••   ••••   ••••   ••••', 'jw-masked', el)
        box('span', 24, 142, 100, 24, 'Jobs', '', el)
        return el
      })
      const more = box('div', 16, 668, 370, 132, '更多操作', 'jw-note', view)
      button(
        0,
        83,
        370,
        54,
        '＋  添加新的银行卡',
        () => toast('📇 点击添加新的银行卡'),
        'jw-white jw-link',
        more,
      )
      function arrange() {
        let top = 93
        let bottom = top
        for (const el of cards) {
          el.style.top = top + 'px'
          bottom = top + 188
          top += el.getAttribute('aria-expanded') === 'true' ? 206 : 62
        }
        more.style.top = bottom - 7 + 'px'
      }
      arrange()
    })
  }
}

function transparent({ box, button }) {
  box('div', 0, 101, 402, 773, '', 'jw-white')
  box('div', 16, 400, 370, 200, 'iOS-UIView设置阴影效果', 'jw-shadow')
  const mask = hit(button, 0, 101, 402, 773, '拖动镂空区域', () => {}, 'jw-drag jw-cutout')
  let x = 201,
    y = 121,
    round = true
  function draw(cx, cy) {
    const path = round ? 'circle 100px' : 'ellipse 142px 84px'
    mask.style.maskImage =
      'radial-gradient(' + path + ' at ' + cx + 'px ' + cy + 'px,transparent 99%,#000 100%)'
  }
  function set(cx, cy) {
    x = Math.min(392, Math.max(10, cx))
    y = Math.min(763, Math.max(10, cy))
    draw(x, y)
  }
  mask.onkeydown = (e) => {
    if (e.key.startsWith('Arrow')) {
      e.preventDefault()
      set(
        x + (e.key === 'ArrowRight' ? 15 : e.key === 'ArrowLeft' ? -15 : 0),
        y + (e.key === 'ArrowDown' ? 15 : e.key === 'ArrowUp' ? -15 : 0),
      )
    }
  }
  let pointer
  mask.addEventListener('pointerdown', (e) => {
    pointer = [e.offsetX, e.offsetY]
  })
  pan(
    mask,
    (dx, dy) => draw(pointer[0] + dx, pointer[1] + dy),
    (dx, dy, cancelled) => {
      if (cancelled) draw(x, y)
      else set(pointer[0] + dx, pointer[1] + dy)
    },
  )
  mask.onclick = (e) => {
    if (!e.detail) {
      round = !round
      draw(x, y)
    }
  }
  draw(x, y)
}

function douyin({ button, box, cancel, later }) {
  const view = box('div', 98, 255, 206, 120, '', 'jw-refresh')
  const label = box('div', 0, 81, 206, 24, '正在刷新…', 'jw-refresh-label', view)
  const balls = ['#ff375f', '#28f0e5'].map((color, i) => {
    const dot = box('div', 79 + i * 33, 34, 15, 15, '', 'jw-orb', view)
    dot.style.backgroundColor = color
    const keyframes = Array.from({ length: 49 }, (_, k) => {
      const rad = (k * Math.PI) / 24
      const x = (i ? -1 : 1) * 16.5 * (1 - Math.cos(rad))
      const jump = Math.max(0, Math.sin(rad + i * Math.PI))
      const scale = 1 + Math.sin(rad + i * Math.PI) * 0.2
      return { transform: 'translate(' + x + 'px,' + -19 * jump + 'px) scale(' + scale + ')' }
    })
    const motion = dot.animate(keyframes, { duration: 1200, iterations: Infinity })
    if (reduced()) motion.pause()
    return motion
  })
  function set(state) {
    cancel('finish')
    label.textContent = ['正在刷新…', '刷新已暂停', '刷新已停止', '刷新完成，点击按钮可再次演示'][state]
    for (const anim of balls) {
      if (state === 0 && !reduced()) anim.play()
      else if (state === 1) anim.pause()
      else anim.cancel()
    }
  }
  ;['开始 / 继续', '暂停', '停止'].forEach((s, i) => hit(button, 28 + 119 * i, 414, 109, 50, s, () => set(i)))
  hit(button, 28, 477, 346, 52, '模拟一次 2 秒刷新', () => {
    set(0)
    later('finish', 2000, () => set(3))
  })
}

function sphere({ box, button, frame, toast }) {
  const cloud = box('div', 0, 110, 402, 320, '', 'jw-cloud')
  const colors = [
    '#b3b633',
    '#9398a3',
    '#76d572',
    '#f6ea24',
    '#c59b8b',
    '#5e1c4c',
    '#ad3bca',
    '#3279b0',
    '#812447',
    '#85ae40',
    '#c7bda3',
    '#627677',
    '#5452cb',
    '#b9fa88',
    '#df4a8c',
    '#aca3ac',
    '#d18a29',
    '#be5a91',
  ]
  const tags = colors.map((color, i) => {
    const node = button(
      177,
      139,
      48,
      42,
      String(i + 1),
      () => {
        if (moved) return
        node.setAttribute('aria-pressed', String(node.getAttribute('aria-pressed') !== 'true'))
        toast(String(i + 1))
      },
      'jw-tag',
      cloud,
    )
    node.style.backgroundColor = color
    const y = 1 - ((i + 0.5) * 2) / colors.length
    const r = Math.sqrt(1 - y * y),
      phi = i * Math.PI * (3 - Math.sqrt(5))
    return { node, x: r * Math.cos(phi), y, z: r * Math.sin(phi) }
  })
  let yaw = 1.22,
    pitch = 0.07,
    zoom = 1,
    dx = 0,
    dy = 0,
    moved = false,
    prev = 0,
    pinch = 0
  const pointers = new Map()
  function draw() {
    const sy = Math.sin(yaw),
      cy = Math.cos(yaw),
      sx = Math.sin(pitch),
      cx = Math.cos(pitch)
    for (const tag of tags) {
      const x = cy * tag.x + sy * tag.z
      const z = cy * tag.z - sy * tag.x
      const y = cx * tag.y - sx * z,
        depth = sx * tag.y + cx * z
      const scale = 0.35 + (0.65 * (depth + 1)) / 2
      const d = (76 * zoom * 2.2) / (2.2 - depth)
      const style = tag.node.style
      style.transform = 'translate(' + x * d + 'px,' + y * d + 'px) scale(' + scale * zoom + ')'
      style.opacity = scale
      style.zIndex = Math.round(scale * 100)
    }
  }
  function changeZoom(z) {
    zoom = Math.max(0.6, Math.min(1.6, z))
    draw()
  }
  const distance = () => {
    const [a, b] = pointers.values()
    return Math.hypot(a.x - b.x, a.y - b.y)
  }
  cloud.onpointerdown = (e) => {
    if (e.button !== 0) return
    e.target.setPointerCapture(e.pointerId)
    pointers.set(e.pointerId, { x: e.clientX, y: e.clientY })
    moved = pointers.size > 1
    dx = dy = 0
    if (pointers.size === 2) pinch = distance()
  }
  cloud.onpointermove = (e) => {
    const old = pointers.get(e.pointerId)
    if (!old) return
    pointers.set(e.pointerId, { x: e.clientX, y: e.clientY })
    if (pointers.size === 2) {
      const d = distance()
      if (pinch > 0) changeZoom((zoom * d) / pinch)
      pinch = d
    } else {
      const k = 402 / cloud.getBoundingClientRect().width
      dx = (e.clientX - old.x) * k * 0.008
      dy = (e.clientY - old.y) * k * 0.008
      if (Math.abs(dx) + Math.abs(dy) > 0.012) moved = true
      yaw += dx
      pitch -= dy
      draw()
    }
  }
  cloud.onpointerup = cloud.onpointercancel = (e) => {
    pointers.delete(e.pointerId)
  }
  cloud.onwheel = (e) => {
    e.preventDefault()
    changeZoom(zoom * Math.exp(-e.deltaY * 0.003))
  }
  cloud.onkeydown = (e) => {
    if (e.key === '+' || e.key === '-') changeZoom(zoom * (e.key === '+' ? 1.08 : 0.92))
    if (e.key.startsWith('Arrow')) {
      e.preventDefault()
      yaw += e.key === 'ArrowRight' ? 0.2 : e.key === 'ArrowLeft' ? -0.2 : 0
      pitch += e.key === 'ArrowDown' ? -0.2 : e.key === 'ArrowUp' ? 0.2 : 0
      draw()
    }
    moved = false
  }
  draw()
  if (!reduced())
    frame('rotate', (time) => {
      const dt = Math.min(40, time - prev)
      prev = time
      if (pointers.size) return
      yaw += dx + dt * 0.0008
      pitch -= dy
      dx *= 0.94
      dy *= 0.94
      draw()
    })
}

function shapes({ button }) {
  const paths = [
    [20, 110, 120, 50, '0 0,100% 0,75% 42%,0 100%'],
    [120, 110, 120, 50, '0 100%,25% 0,100% 0,75% 100%'],
    [220, 110, 120, 50, '25% 100%,100% 0,100% 100%'],
    [20, 180, 150, 150, '43.33% 25%,50% 0,56.67% 25%,56.67% 75%,50% 100%,43.33% 75%'],
    [200, 180, 150, 150, '0 0,100% 0,0 100%,100% 100%'],
    [20, 360, 330, 150, '0 100%,66.67% 33.33%,66.67% 0,100% 50%,66.67% 100%,66.67% 66.67%,0 66.67%'],
  ]
  for (const [i, [x, y, w, h, polygon]] of paths.entries()) {
    let tone = Math.random() * 360
    const target = hit(
      button,
      x,
      y,
      w,
      h,
      '按钮 ' + (i + 1) + ' · 随机换色',
      () => {
        tone = (tone + 85 + Math.random() * 190) % 360
        target.style.backgroundColor = 'hsl(' + tone + ' 80% 45%)'
        target.textContent = '按钮'
      },
      'jw-shape',
    )
    target.style.clipPath = 'polygon(' + polygon + ')'
  }
}

function docking({ box, button, layer }) {
  const viewport = box('div', 0, 100, 402, 774, '', 'jw-dock-mask')
  const panel = hit(
    button,
    0,
    337,
    402,
    774,
    '向上吸顶，向下回到底部',
    (e) => {
      if (!e.detail) snap(offset ? 0 : 337)
    },
    'jw-dock jw-drag',
    viewport,
  )
  panel.style.backgroundImage = 'url("' + layer.parentNode.querySelector('.shot').src + '")'
  let offset = 337
  function snap(y) {
    offset = y
    panel.style.transition = 'top .45s cubic-bezier(.22,.9,.3,1.08)'
    panel.style.top = y + 'px'
    panel.setAttribute('aria-expanded', String(y === 0))
  }
  pan(
    panel,
    (_, dy) => {
      panel.style.transition = 'none'
      panel.style.top = Math.max(0, Math.min(337, offset + dy)) + 'px'
    },
    (_, dy, cancelled) => snap(cancelled ? offset : dy < 0 ? 0 : dy > 0 ? 337 : offset ? 0 : 337),
  )
}

// An iOS refresh attaches to the edge reached by the gesture. Handle drags
// in points so a scaled-down CSS3D screen keeps its original thresholds.
function pull(view, horizontal, trigger, action) {
  const pos = horizontal ? 'scrollLeft' : 'scrollTop'
  const limit = () =>
    horizontal ? view.scrollWidth - view.clientWidth : view.scrollHeight - view.clientHeight
  let start = 0,
    pull = 0,
    drag = false
  view.classList.add('jw-pull')
  view.addEventListener('pointerdown', () => {
    start = view[pos]
    drag = false
    pull = 0
  })
  view.addEventListener(
    'click',
    (e) => {
      if (drag && e.detail) {
        e.preventDefault()
        e.stopPropagation()
      }
    },
    true,
  )
  pan(
    view,
    (x, y) => {
      const delta = horizontal ? x : y
      if (Math.abs(delta) > 5) drag = true
      const next = start - delta
      view[pos] = next
      pull = next < 0 ? next : Math.max(0, next - limit())
      const value = Math.sign(pull) * Math.min(50, Math.abs(pull) * 0.5)
      view.style.transform = 'translate' + (horizontal ? 'X' : 'Y') + '(' + -value + 'px)'
    },
    (_, __, cancelled) => {
      view.style.transform = ''
      if (!cancelled && Math.abs(pull) >= trigger) action(pull < 0)
    },
  )
  view.onwheel = (e) => {
    const delta = horizontal ? e.deltaX || e.deltaY : e.deltaY
    if (!delta) return
    e.preventDefault()
    const before = view[pos]
    if (Math.abs(delta) >= trigger && ((delta < 0 && before <= 0) || (delta > 0 && before >= limit() - 1)))
      action(delta < 0)
    else view[pos] += delta
  }
}

function emptyTable({ box, button, scroll, toast, later, layer }) {
  const view = scroll(874, 874)
  const page = view.firstElementChild
  let count = 0
  function load(n) {
    if (n === count) return toast('没有更多数据了')
    count = n
    page.style.height = Math.max(874, 198 + count * 68) + 'px'
    page.querySelectorAll('button').forEach((b) => b.remove())
    page.firstElementChild.hidden = !!n
    if (!n) {
      view.scrollTop = 0
      hit(button, 87, 418, 228, 144, '点我填充示例数据', () => load(10))
      return
    }
    for (let i = 0; i < n; i++) {
      const row = button(
        16,
        125 + 68 * i,
        370,
        68,
        'Row ' + (i + 1),
        () => toast('Section 0 · Row ' + i),
        'jw-list-row',
      )
      const sub = document.createElement('small')
      sub.textContent = 'Section 0 · Row ' + i
      row.append(sub)
    }
    button(
      126,
      134 + 68 * n,
      150,
      49,
      count >= 30 ? '没有更多数据了' : '加载更多',
      () => load(Math.min(30, n + 6)),
      'jw-link',
    )
  }
  hit(button, 87, 418, 228, 144, '点我填充示例数据', () => load(10))
  const menu = hit(
    button,
    336,
    57,
    56,
    43,
    '空数据刷新 / 数据刷新',
    () => {
      const existing = layer.querySelector('.jw-empty-menu')
      if (existing) {
        existing.remove()
        return
      }
      const popup = box('div', 195, 104, 189, 104, '', 'jw-help jw-empty-menu', layer)
      button(
        4,
        3,
        181,
        48,
        '空数据刷新',
        () => {
          popup.remove()
          load(0)
        },
        '',
        popup,
      )
      button(
        4,
        52,
        181,
        48,
        '数据刷新',
        () => {
          popup.remove()
          load(count ? Math.min(30, count + 6) : 12)
        },
        '',
        popup,
      )
    },
    '',
    layer,
  )
  menu.setAttribute('aria-haspopup', 'true')
  pull(view, false, 60, (top) => {
    toast(top ? '正在刷新…' : '正在加载…')
    later('refresh', 500, () => load(top || !count ? 12 : Math.min(30, count + 6)))
  })
}

function roundedRows({ button, box, scroll, toast }) {
  scroll(1270, 0)
  let y = 120
  for (const [i, n] of [1, 3, 5, 2].entries()) {
    box('div', 0, y, 402, 44, 'Section ' + i + ' (' + n + ' rows)', 'jw-section')
    y += 44
    for (let j = 0; j < n; j++) {
      const kind = n === 1 ? 'single' : j === 0 ? 'first' : j === n - 1 ? 'last' : 'middle'
      const row = button(
        24,
        y,
        354,
        72,
        'Section ' + i + ' · Row ' + j,
        () => {
          toast(kind + ' · 边距 24 · 圆角 18')
          row.animate([{ background: '#d5d5da' }, { background: '#fff' }], { duration: reduced() ? 0 : 420 })
        },
        'jw-corner jw-' + kind,
      )
      const small = document.createElement('small')
      small.textContent = '左右边距 24 · 圆角 18'
      row.append(small)
      y += 72
    }
    y += 22
  }
}

function emptyCollection({ button, box, toast, layer }) {
  const grids = []
  function make(horizontal) {
    const y = horizontal ? 591 : 110
    const h = horizontal ? 250 : 481
    const grid = box('div', 0, y, 402, h, '', 'jw-scroll jw-white' + (horizontal ? ' jw-horizontal' : ''))
    let count = 0
    const render = () => {
      grid.replaceChildren()
      if (!count) {
        grid.hidden = true
        return
      }
      grid.hidden = false
      for (let i = 0; i < count; i++) {
        const name = (horizontal ? 'Card ' : 'Item ') + (i + 1)
        const x = horizontal ? 12 + 132 * i : 10 + (i % 2) * 196
        button(
          x,
          horizontal ? 12 : 10 + Math.floor(i / 2) * 74,
          horizontal ? 120 : 186,
          horizontal ? h - 30 : 64,
          name,
          () => toast(name),
          'jw-tile',
          grid,
        )
      }
      if (!horizontal) button(101, 10 + count * 37, 200, 50, '加载更多', add, 'jw-link', grid)
    }
    function add() {
      count += horizontal ? 5 : 6
      render()
    }
    hit(
      button,
      80,
      horizontal ? 644 : 245,
      240,
      140,
      horizontal ? '点我填充横向示例数据' : '暂无数据，点击重试',
      add,
    )
    layer.append(grid)
    pull(grid, horizontal, 65, (top) => {
      if (top) count = 0
      else count += horizontal ? 5 : 6
      render()
    })
    render()
    grids.push({
      clear: () => {
        count = 0
        render()
      },
      add,
    })
  }
  make(false)
  make(true)
  hit(button, 336, 57, 56, 43, '清空或追加两个列表', () => {
    const existing = layer.querySelector('.jw-grid-menu')
    if (existing) {
      existing.remove()
      return
    }
    const popup = box('div', 195, 104, 189, 104, '', 'jw-help jw-grid-menu')
    button(
      4,
      3,
      181,
      48,
      '清空两个列表',
      () => {
        popup.remove()
        grids.forEach((g) => g.clear())
      },
      '',
      popup,
    )
    button(
      4,
      52,
      181,
      48,
      '追加两个列表',
      () => {
        popup.remove()
        grids.forEach((g) => g.add())
      },
      '',
      popup,
    )
  })
}

function comments(ui) {
  const { button, box, toast, later } = ui
  const examples = [
    [
      'Jobs',
      '这是一级评论：不需要显示回复谁，只表达对整个新闻事件的观点。',
      [
        [
          '江左小白',
          '网易风格里这种回复会留在当前评论块里，不需要再打开新页面。',
          [
            ['北海有风', '我更关心后续有没有把时间线补齐，第三层这里不再继续缩进，但会显示回复对象。'],
            ['AAA', '我这里是对二级回复的继续回复，缩进和二级保持一致，但要标出回复对象。'],
          ],
        ],
        ['咖啡续杯', '这个数据结构清楚：replyID 指向上一级，展示时再按模式决定缩进。'],
        ['时间线同学', '这条用于演示模式三的固定展示数量。'],
        ['评论观察员', '超过默认 3 条以后，下面会出现显示更多入口。'],
        ['尾巴补充', '点击显示更多以后，这条也会展开出来。'],
      ],
    ],
    [
      '产品同学',
      '模式二适合评论主线和回复详情分开，列表会更轻。',
      [['月台来信', '今日头条模式下，主列表只露出入口，点进去单开回复页。']],
    ],
    ['晴天脚本', '模式三主要看层级：二级缩进，三级以后回到主缩进并显示回复对象。'],
  ]
  function open(mode, title, detail) {
    const view = subpage(ui, title)
    const panel = view.parentNode
    const list = detail ? [detail] : [...examples]
    const expanded = new Set()
    let newer = 0,
      older = 0,
      busy = false
    if (mode !== 1) {
      panel.classList.add('jw-sheet')
      const handle = button(
        105,
        0,
        192,
        44,
        title,
        () => {
          panel.classList.toggle('jw-full')
        },
        'jw-grabber',
        panel,
      )
      pan(
        handle,
        () => {},
        (_, y) => {
          if (y > 90 && !panel.classList.contains('jw-full')) panel.remove()
          else panel.classList.toggle('jw-full', y < 0)
        },
      )
      pull(view, false, 62, refresh)
    }
    function refresh(top) {
      if (busy) return
      busy = true
      toast(top ? '正在刷新…' : '正在加载…')
      later(panel, 600, () => {
        if (!panel.isConnected) return
        busy = false
        if (top)
          list.unshift([
            '刷新来的评论' + ++newer,
            '这条是下拉刷新插入的新一级评论，用来验证模式一/三的刷新入口。',
          ])
        else
          list.push([
            '加载来的评论' + ++older,
            '这条是上拉加载追加的新一级评论，用来验证模式一/三的加载入口。',
          ])
        render()
        if (!top) view.scrollTop = view.scrollHeight
      })
    }
    function render() {
      view.replaceChildren()
      let y = 9
      function comment(item, level, reply) {
        const [name, copy, children = []] = item
        const x = 16 + (level && (level === 1 || mode !== 2) ? 34 : 0)
        const width = 402 - 2 * 16 - (x - 16)
        const height = 60 + Math.ceil(copy.length / Math.floor((width - 28) / 15)) * 22
        const thread = mode === 1 && children.length && !detail
        const row = button(
          x,
          y,
          width,
          height,
          '',
          () => (thread ? open(1, '回复详情', item) : toast(name)),
          'jw-comment',
          view,
        )
        box('b', 13, 11, width - 26, 24, name + (reply ? '  回复  ' + reply : ''), '', row)
        box('span', 13, 37, width - 26, height - 41, copy, '', row)
        y += height + 5
        if (!children.length) return
        const more = mode === 2 && children.length > 3
        if (!thread) {
          const replies = more && !expanded.has(item) ? children.slice(0, 3) : children
          for (const child of replies) comment(child, level + 1, level === 0 ? '' : name)
        }
        if (thread || more) {
          const label = thread
            ? '查看 ' + children.length + ' 条回复'
            : expanded.has(item)
              ? '收起回复'
              : '显示更多回复'
          button(
            50,
            y,
            300,
            36,
            label,
            () => {
              if (thread) return open(1, '回复详情', item)
              if (expanded.has(item)) expanded.delete(item)
              else expanded.add(item)
              render()
            },
            'jw-link',
            view,
          )
          y += 40
        }
      }
      for (const item of list) comment(item, 0)
      if (mode !== 1) button(51, y, 300, 60, '加载更多', () => refresh(false), 'jw-link', view)
    }
    render()
  }
  ;['网易评论模式', '今日头条评论模式', '自定义回复模式'].forEach((title, i) => {
    hit(button, 16, 148 + 72 * i, 370, 72, title, () => open(i, title))
  })
}

function navigation({ box, button }) {
  const labels = ['单行标题 · 普通文本', '单行标题 · 富文本', '主副标题 · 普通文本', '主副标题 · 富文本']
  const title = box('div', 96, 61, 210, 46, '', 'jw-nav-title')
  title.hidden = true
  const lines = [
    [['系统导航栏 Demo']],
    [['合理', '的', '语法糖']],
    [['系统导航栏'], ['主标题 / 副标题']],
    [
      ['系统', '导航栏'],
      ['主标题', ' · ', '副标题'],
    ],
  ]
  for (const [i, label] of labels.entries()) {
    hit(button, 32, 361 + 62 * i, 338, 49, label, () => {
      title.hidden = i === 1
      title.replaceChildren()
      for (const line of lines[i]) {
        const row = document.createElement('div')
        for (const [j, part] of line.entries()) {
          const segment = document.createElement('span')
          segment.textContent = part
          if (i === 3) segment.style.color = j === line.length - 1 ? '#ff3b30' : '#0088ff'
          row.append(segment)
        }
        title.append(row)
      }
      if (!reduced()) title.animate([{ opacity: 0.5 }, { opacity: 1 }], { duration: 200 })
    })
  }
}

function refresher({ button, box, toast, later }) {
  const titles = ['今日头条', '抖音双球', '单图', '多图定时轮播', 'GIF', 'Lottie', '系统菊花']
  const descriptions = [
    '蝴蝶结与尖角轮廓连续形变',
    '红绿双球交叉换位',
    '一张 UIImage 静态展示',
    '多张 UIImage 由 JobsTimer 定时换帧',
    '运行时生成 GIF Data 并循环播放',
    '下拉进度驱动 Lottie，刷新态循环播放',
    'UIActivityIndicatorView 系统动画',
  ]
  const section = button(15, 188, 371, 54, '', () => toggle(!picker.hidden), 'jw-plugin')
  const picker = box('div', 12, 243, 378, 144, '', 'jw-scroll jw-picker')
  const body = box('div', 0, 242, 402, 632, '', 'jw-white')
  let selected = 0,
    cards = 18,
    rows = 20
  const loading = new Set()
  const horizontal = box('div', 12, 20, 378, 134, '', 'jw-scroll jw-horizontal', body)
  const vertical = box('div', 12, 178, 378, 448, '', 'jw-scroll jw-panel', body)
  box('div', 12, 0, 378, 25, '横向刷新', 'jw-caption', body)
  box('div', 12, 152, 378, 25, '竖向刷新', 'jw-caption', body)
  function toggle(hide) {
    picker.hidden = hide
    body.style.top = (hide ? 242 : 386) + 'px'
    vertical.style.height = (hide ? 448 : 304) + 'px'
    section.textContent = '动画插件 · ' + titles[selected] + (hide ? '  〉' : '  ﹀')
    section.setAttribute('aria-expanded', String(!hide))
    Array.from(picker.children).forEach((item, i) =>
      item.setAttribute('aria-pressed', String(i === selected)),
    )
  }
  for (const [i, title] of titles.entries()) {
    const item = button(
      7,
      48 * i,
      364,
      48,
      title,
      () => {
        selected = i
        toggle(true)
        refresh(false, true, true)
      },
      'jw-list-row',
      picker,
    )
    const desc = document.createElement('small')
    desc.textContent = descriptions[i]
    item.append(desc)
  }
  function render(axis) {
    if (axis) {
      horizontal.replaceChildren()
      for (let i = 0; i < cards; i++) {
        button(12 + i * 124, 12, 112, 110, 'Card ' + i, () => toast('Card ' + i), 'jw-tile', horizontal)
      }
    } else {
      vertical.replaceChildren()
      for (let i = 0; i < rows; i++) {
        button(4, 107 + i * 48, 370, 48, 'Row ' + i, () => toast('Row ' + i), 'jw-refresh-row', vertical)
      }
      const header = button(4, 0, 370, 107, '', () => refresh(false, true), 'jw-trigger', vertical)
      header.setAttribute('aria-label', '下拉刷新')
      indicator(header)
      button(
        4,
        107 + rows * 48,
        370,
        56,
        rows >= 60 ? '没有更多数据了' : '上拉加载更多',
        () => refresh(false, false),
        'jw-link',
        vertical,
      )
    }
  }
  function indicator(node) {
    const glyph = box(
      'span',
      node.offsetWidth / 2 - 22,
      node.offsetHeight / 2 - 22,
      44,
      44,
      ['⋈', '● ●', '☀︎', '✦', '♧', '✺', '◌'][selected],
      'jw-glyph',
      node,
    )
    if (selected === 1) glyph.classList.add('jw-double')
    if (reduced() || selected === 2) return
    const motions = [
      [{ transform: 'scaleX(.35)' }, { transform: 'scaleX(1.5)' }, { transform: 'scaleX(.35)' }],
      [{ transform: 'rotateY(0deg)' }, { transform: 'rotateY(360deg)' }],
      [],
      ['#0088ff', '#ff9500', '#ff3b30', '#34c759'].map((color) => ({ color })),
      [{ transform: 'scale(.45)' }, { transform: 'scale(1.3)' }, { transform: 'scale(.45)' }],
      [
        { transform: 'rotate(0) scale(.75)' },
        { transform: 'rotate(180deg) scale(1)' },
        { transform: 'rotate(360deg) scale(.75)' },
      ],
      [{ transform: 'rotate(0)' }, { transform: 'rotate(360deg)' }],
    ]
    glyph.animate(motions[selected], {
      duration: 900,
      iterations: Infinity,
      easing: selected === 3 ? 'steps(3)' : 'linear',
    })
  }
  function refresh(side, leading, force = false) {
    if (loading.has(side) && !force) return
    if (!side && !leading && rows === 60) return toast('没有更多数据了')
    loading.add(side)
    const target = side ? horizontal : vertical
    if (!side && leading) target.scrollTop = 0
    const key = side ? 'side' : 'vertical'
    body.querySelector('.jw-loading-' + key)?.remove()
    const loader = box(
      'div',
      side ? (leading ? 12 : 328) : 18,
      side ? 53 : leading ? 183 : 127 + vertical.offsetHeight,
      side ? 62 : 366,
      side ? 64 : leading ? 93 : 55,
      '',
      'jw-loader jw-loading-' + key,
      body,
    )
    indicator(loader)
    later(key, side ? 900 : 1000, () => {
      loading.delete(side)
      loader.remove()
      if (side) cards = leading ? Math.max(8, cards - 1) : cards + 3
      else rows = leading ? 20 : Math.min(60, rows + 20)
      render(side)
      if (side) toast(cards + ' 张卡片')
      else if (!leading) toast('已加载 ' + rows + ' 行')
    })
  }
  pull(horizontal, true, 70, (leading) => refresh(true, leading))
  pull(vertical, false, 66, (leading) => refresh(false, leading))
  toggle(true)
  render(true)
  render(false)
  refresh(false, true)
}
