import { MathUtils, Matrix4, Object3D, Plane, Raycaster, Vector2, Vector3 } from 'three'
import { icon, read, save, goLab } from './common.js'
import './home.css'

// The hero and the larger lab share a single simulated app session.
const changes = new EventTarget()
const clockOrigin = new Vector2(15, 109)
const clockPosition = clockOrigin.clone()
let clockVisible = read('clockVisible', 'true') !== 'false'
let following = read('drawerMode', 'following') !== 'fixed'
const firstOpen = read('firstOpen', '') || new Date().toLocaleString('sv-SE').replaceAll('-', '.')
save('firstOpen', firstOpen)
function showClock(value) {
  clockVisible = value
  save('clockVisible', String(value))
  changes.dispatchEvent(new Event('refresh'))
}

export function homeSettings(screen) {
  function toggle(name, y, label, update) {
    const row = document.createElement('button')
    row.className = 'home-pref'
    row.dataset.pref = name
    row.style.top = y + 'px'
    row.textContent = label()
    row.onclick = () => {
      update()
      row.textContent = label()
    }
    screen.append(row)
  }
  const returnToTop = () => read('returnToTop', 'true') === 'true'
  toggle(
    'returnToTop',
    170,
    () => '返回：' + (returnToTop() ? '回顶部并刷新' : '保持原样'),
    () => save('returnToTop', String(!returnToTop())),
  )
  toggle(
    'clock',
    222,
    () => '悬浮时间：' + (clockVisible ? '开' : '关'),
    () => showClock(!clockVisible),
  )
  toggle(
    'drawer',
    326,
    () => '侧滑菜单：内容' + (following ? '跟随' : '固定'),
    () => {
      following = !following
      save('drawerMode', following ? 'following' : 'fixed')
      changes.dispatchEvent(new Event('refresh'))
    },
  )
}

function drawerMarkup() {
  const items = [
    ['Contact', '用户信息', 'profile'],
    ['TriangleAlert', '崩溃日志', 'logs'],
    ['History', '最近使用', 'RootRecentDemosVC'],
    ['Settings', '设置', 'RootListSettingsVC'],
    ['Info', '关于', 'about'],
  ].map(([symbol, label, action]) => {
    const content = icon(symbol, 24) + label + icon('ChevronRight', 18)
    return action.endsWith('VC')
      ? `<a draggable="false" href="#lab/${action}">${content}</a>`
      : `<button data-panel="${action}">${content}</button>`
  })
  return `<button type="button" class="drawer-edge" tabindex="-1" aria-hidden="true"></button>
    <button class="drawer-shade" aria-label="收起侧栏" hidden></button>
    <nav class="ios-drawer" aria-label="我的" inert>
      <div class="drawer-profile">
        <img src="./Media/JobsAppIcon.webp" width="52" height="52" alt="Jobs" draggable="false">
        <time title="本浏览器首次体验时间"></time>
      </div>${items.join('')}
    </nav><output class="drawer-note" hidden></output>`
}

// Invert the same camera and device pose used by CSS3DRenderer. The screen and
// the phone share a centre; the upper-left UI origin has a downward Y axis.
function screenProjector(viewport, phone, camera, screen) {
  const ray = new Raycaster()
  const inverse = new Matrix4()
  const plane = new Plane(new Vector3(0, 0, 1), 0)
  const hit = new Vector3()
  const ndc = new Vector2()
  return (event) => {
    const box = viewport.getBoundingClientRect()
    ndc.set(
      (2 * (event.clientX - box.left)) / box.width - 1,
      1 - (2 * (event.clientY - box.top)) / box.height,
    )
    ray.setFromCamera(ndc, camera)
    inverse.copy(phone.matrixWorld).invert()
    if (!ray.ray.applyMatrix4(inverse).intersectPlane(plane, hit)) return null
    return new Vector2(screen.clientWidth / 2 + hit.x, screen.clientHeight / 2 - hit.y)
  }
}

// Child layers stay inside the rounded display. CSS3DRenderer attaches separate
// CSS3DObjects to its own viewport, which would bypass the glass clipping mask.
function layer(parent, element) {
  const node = new Object3D()
  parent.add(node)
  const move = (x, y = 0) => {
    node.position.set(x, -y, 0)
    node.updateMatrix()
    const [dx, dy] = node.matrix.elements.slice(12, 14)
    element.style.transform = `translate3d(${dx}px,${-dy}px,0)`
  }
  return { node, move }
}

function tween(duration, render, complete) {
  const reduced = matchMedia('(prefers-reduced-motion: reduce)').matches
  const start = performance.now()
  let frame
  function tick(now) {
    const t = reduced ? 1 : MathUtils.clamp((now - start) / duration, 0, 1)
    render(1 - Math.pow(1 - t, 3))
    if (t < 1) frame = requestAnimationFrame(tick)
    else complete?.()
  }
  tick(start)
  return () => cancelAnimationFrame(frame)
}

export function mountHomeGestures(screen, phone, camera, viewport) {
  screen.insertAdjacentHTML('beforeend', drawerMarkup())
  const find = (selector) => screen.querySelector(selector)
  const clock = find('.ios-clock')
  const drawer = find('.ios-drawer')
  const trigger = find('[data-act="drawer"]')
  const shade = find('.drawer-shade')
  const content = find('.ios-surface')
  const note = find('.drawer-note')
  content.append(find('.drawer-edge'))
  const point = screenProjector(viewport, phone, camera, screen)
  const surface = layer(phone, content)
  const sidebar = layer(phone, drawer)
  const watch = layer(surface.node, clock)
  const width = screen.clientWidth / 2
  const abort = new AbortController()
  const signal = abort.signal
  drawer.querySelector('time').textContent = firstOpen
  let gesture,
    slide,
    dock,
    noteTimer,
    ignoreClick = false,
    opened = false,
    progress = 0

  const active = new Set()
  function animate(duration, render, complete) {
    active.add(render)
    screen.toggleAttribute('data-animating', true)
    function finish() {
      active.delete(render)
      screen.toggleAttribute('data-animating', active.size > 0)
    }
    const stop = tween(duration, render, () => {
      finish()
      complete?.()
    })
    return () => {
      stop()
      finish()
    }
  }

  function reveal(value) {
    progress = MathUtils.clamp(value, 0, 1)
    sidebar.move((progress - 1) * width)
    surface.move(following ? progress * width : 0)
    shade.hidden = progress === 0
    shade.style.left = progress * width + 'px'
    shade.style.opacity = progress * 0.35
    drawer.style.visibility = progress ? 'visible' : 'hidden'
  }

  function setDrawer(open, focus = false) {
    slide?.()
    opened = open
    trigger.setAttribute('aria-expanded', String(open))
    drawer.inert = !open
    content.inert = open
    const from = progress
    slide = animate(
      280,
      (t) => reveal(MathUtils.lerp(from, Number(open), t)),
      () => {
        if (focus) (open ? drawer.querySelector('button') : trigger).focus({ preventScroll: true })
      },
    )
  }

  const position = () => new Vector2(watch.node.position.x, -watch.node.position.y)
  function constrain(target) {
    const safeTop = find('.status').offsetHeight
    return target.clamp(
      new Vector2(0, safeTop),
      new Vector2(screen.clientWidth - clock.offsetWidth, screen.clientHeight - 34 - clock.offsetHeight),
    )
  }
  function settle(start) {
    const x = start.x + clock.offsetWidth / 2
    const y = start.y + clock.offsetHeight / 2
    const distances = [
      x,
      screen.clientWidth - x,
      y - find('.status').offsetHeight,
      screen.clientHeight - 34 - y,
    ]
    const edge = distances.indexOf(Math.min(...distances))
    const end = start.clone()
    if (edge < 2) end.x = edge ? screen.clientWidth : 0
    else end.y = edge === 2 ? 0 : screen.clientHeight
    constrain(end)
    clockPosition.copy(end)
    changes.dispatchEvent(new Event('position'))
    dock = animate(250, (t) =>
      watch.move(MathUtils.lerp(start.x, end.x, t), MathUtils.lerp(start.y, end.y, t)),
    )
  }
  function refresh() {
    clock.hidden = !clockVisible
    watch.move(clockPosition.x, clockPosition.y)
    reveal(progress)
  }
  changes.addEventListener('refresh', refresh, { signal })
  changes.addEventListener(
    'position',
    () => {
      dock?.()
      watch.move(clockPosition.x, clockPosition.y)
    },
    { signal },
  )

  function down(e) {
    if (!e.isPrimary || e.button !== 0 || gesture) return
    ignoreClick = false
    const isClock = clock.contains(e.target)
    if (!isClock && !e.target.closest('.drawer-edge, .drawer-shade, .ios-drawer')) return
    if (find('.ios-pop, .ios-search:not([hidden])')) return
    const start = point(e)
    if (!start) return
    if (isClock) dock?.()
    // Keep the initial target. Switching targets mid-swipe can fire lostpointercapture before release.
    e.target.setPointerCapture(e.pointerId)
    gesture = {
      id: e.pointerId,
      isClock,
      start,
      origin: position(),
      from: progress,
      time: e.timeStamp,
      moved: false,
    }
  }

  function move(e) {
    if (gesture?.id !== e.pointerId) return
    const { start, origin, isClock } = gesture
    const current = point(e)
    if (!current) return
    const delta = current.sub(start)
    if (!gesture.moved) {
      if ((isClock ? delta.length() : Math.abs(delta.x)) < 8) return
      gesture.moved = true
      if (isClock) clock.classList.add('moving')
      else slide?.()
    }
    if (isClock) {
      const next = constrain(delta.add(origin))
      watch.move(next.x, next.y)
    } else {
      gesture.delta = delta.x
      reveal(gesture.from + delta.x / width)
    }
  }

  function up(e) {
    if (gesture?.id !== e.pointerId) return
    const cancelled = e.type !== 'pointerup'
    if (!cancelled && gesture.moved) move(e)
    const { isClock, time, moved, delta } = gesture
    gesture = null
    const elapsed = e.timeStamp - time
    ignoreClick = moved || cancelled
    if (isClock) {
      clock.classList.remove('moving')
      if (moved) settle(position())
      else if (!cancelled && elapsed >= 450) {
        ignoreClick = true
        showClock(false)
      } else if (!cancelled && e.pointerType === 'touch') {
        // A tap can be retargeted when the browser synthesizes click after a drag.
        ignoreClick = true
        goLab('RootWorldClockVC', screen)
      }
    } else if (moved) {
      const velocity = (delta * 1000) / Math.max(1, elapsed)
      const change = Math.abs(delta) > 0.28 * width || Math.abs(velocity) >= 360
      setDrawer(!cancelled && change ? delta > 0 : opened)
    }
  }

  function panel(id) {
    if (id === 'about') {
      note.textContent = '关于'
      note.hidden = false
      clearTimeout(noteTimer)
      noteTimer = setTimeout(() => (note.hidden = true), 1500)
      return
    }
    content.inert = true
    const profile = id === 'profile'
    const title = profile ? '用户信息' : '崩溃日志'
    const detail = profile ? '访客 · 本地演示' : '暂无崩溃日志'
    screen.insertAdjacentHTML(
      'beforeend',
      `<section class="drawer-page">
      <button aria-label="返回首页">${icon('ChevronLeft', 23)}返回</button>
      <strong>${title}</strong><p>${detail}</p><small>网页模拟 · 不读取设备数据</small></section>`,
    )
    const page = find('.drawer-page')
    page.querySelector('button').onclick = () => {
      page.remove()
      content.inert = false
    }
  }

  function click(e) {
    const target = e.target.closest('a, button')
    if (ignoreClick && e.detail) {
      ignoreClick = false
      e.preventDefault()
      e.stopImmediatePropagation()
      return
    }
    // 菜单打开时，点外侧只负责关闭菜单。
    if (find('.ios-pop')) return
    if (target === trigger || target === shade || target === clock || target?.dataset.panel) {
      e.stopImmediatePropagation()
      if (target === trigger) setDrawer(!opened, !e.detail)
      else if (target === clock) goLab('RootWorldClockVC', screen)
      else {
        setDrawer(false, !e.detail)
        if (target.dataset.panel) panel(target.dataset.panel)
      }
    } else if (drawer.contains(e.target)) {
      if (target?.hash) setDrawer(false)
      else e.stopImmediatePropagation()
    } else if (e.target.closest('.drawer-edge') || (!target && e.target.closest('.drawer-page'))) {
      e.stopImmediatePropagation()
    }
  }

  screen.addEventListener('pointerdown', down, { signal })
  screen.addEventListener('pointermove', move, { signal })
  for (const name of ['pointerup', 'pointercancel', 'lostpointercapture'])
    screen.addEventListener(name, up, { signal })
  screen.addEventListener('click', click, { capture: true, signal })
  screen.addEventListener(
    'contextmenu',
    (e) => {
      if (clock.contains(e.target)) e.preventDefault()
    },
    { signal },
  )
  screen.addEventListener(
    'keydown',
    (e) => {
      if (e.key === 'Escape' && opened) {
        e.preventDefault()
        e.stopPropagation()
        setDrawer(false, true)
      }
    },
    { signal },
  )
  trigger.setAttribute('aria-expanded', 'false')
  refresh()
  return {
    reset() {
      dock?.()
      clockPosition.copy(clockOrigin)
      changes.dispatchEvent(new Event('refresh'))
      setDrawer(false)
      find('.drawer-page')?.remove()
    },
    destroy() {
      abort.abort()
      clearTimeout(noteTimer)
      slide?.()
      dock?.()
      phone.remove(surface.node, sidebar.node)
    },
  }
}
