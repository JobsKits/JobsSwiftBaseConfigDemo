import { PerspectiveCamera, Scene, Group } from 'three'
import { CSS3DRenderer, CSS3DObject } from 'three/examples/jsm/renderers/CSS3DRenderer.js'
import { $, icon, t } from './common.js'
import { mountHomeGestures } from './home.js'

// Keep native browser focus and scrolling on the display as it rotates in 3D.
export function mountPhone(root, screen, expanded = false) {
  const renderer = new CSS3DRenderer()
  const camera = new PerspectiveCamera()
  const scene = new Scene()
  const phone = new Group()
  scene.add(phone)
  root.replaceChildren(renderer.domElement)
  const skin = document.createElement('div')
  skin.className = 'iphone'
  skin.innerHTML = '<i></i><i></i><i></i><i></i><div class="glass"></div>'
  skin.lastChild.append(screen)
  phone.add(new CSS3DObject(skin))
  let yaw = 0,
    pitch = 0,
    start,
    moved = false,
    frame
  camera.position.z = 2450
  function fit() {
    const w = root.clientWidth,
      h = root.clientHeight
    if (!w || !h) return
    const units = expanded ? Math.max(944, (450 * h) / w) : Math.max(1080, (1070 * h) / w)
    camera.fov = (2 * Math.atan(units / 4900) * 180) / Math.PI
    camera.aspect = w / h
    camera.updateProjectionMatrix()
    renderer.setSize(w, h)
    render()
  }
  function tile(kind, body, x, y, z, ax, ay, az) {
    const el = document.createElement('div')
    el.className = 'tile ' + kind
    el.innerHTML = body
    const object = new CSS3DObject(el)
    object.position.set(x, y, z)
    object.rotation.set(ax, ay, az)
    scene.add(object)
    return object
  }
  let swift, box
  if (!expanded) {
    swift = tile('swift-tile', '<img src="./swift.svg" alt="">', -283, -157, 204, -0.12, 0.34, 0.22)
    box = tile('code-tile', icon('CodeXml', 92), 335, 207, 60, 0.16, -0.32, -0.23)
  }
  function render() {
    phone.rotation.set(
      (expanded ? 0 : -0.09) + pitch,
      (expanded ? 0 : -0.33) + yaw,
      (expanded ? 0 : -0.155) + yaw * 0.09,
    )
    if (swift) {
      swift.rotation.y = 0.34 + yaw * 0.5
      box.rotation.y = -0.32 + yaw * 0.4
    }
    renderer.render(scene, camera)
  }
  const resize = new ResizeObserver(fit)
  resize.observe(root)
  fit()
  let home = screen.querySelector('.ios-surface') && mountHomeGestures(screen, phone, camera, renderer.domElement)
  const reset = () => {
    yaw = 0
    pitch = 0
    home?.reset()
    render()
  }
  function down(e) {
    if (
      !e.isPrimary ||
      e.button ||
      e.target.closest('.ios-clock, .drawer-edge, .ios-drawer, .drawer-shade, .drawer-page, input, textarea') ||
      ((expanded || !home) && e.target.closest('.screen')) ||
      (!expanded && e.pointerType === 'touch')
    )
      return
    start = { id: e.pointerId, x: e.clientX, y: e.clientY, yaw, pitch }
    moved = false
  }
  function move(e) {
    if (start?.id !== e.pointerId) return
    const dx = e.clientX - start.x,
      dy = e.clientY - start.y
    if (Math.abs(dx) + Math.abs(dy) < 6 && !moved) return
    if (!moved) root.setPointerCapture(e.pointerId)
    moved = true
    yaw = Math.max(-0.86, Math.min(1.13, start.yaw + dx / 190))
    pitch = Math.max(-0.54, Math.min(0.54, start.pitch - dy / 320))
    cancelAnimationFrame(frame)
    frame = requestAnimationFrame(render)
  }
  function up(e) {
    if (start?.id === e.pointerId) start = null
  }
  function stop(e) {
    if (moved) {
      moved = false
      e.preventDefault()
      e.stopPropagation()
    }
  }
  function keys(e) {
    if (e.target !== root) return
    if (e.key === 'Home') reset()
    else if (['ArrowLeft', 'ArrowRight'].includes(e.key)) {
      yaw = Math.max(-0.86, Math.min(1.13, yaw + (e.key === 'ArrowLeft' ? -0.18 : 0.18)))
      render()
    } else return
    e.preventDefault()
  }
  root.tabIndex = 0
  root.setAttribute('aria-label', t('rotate'))
  const bindings = {
    pointerdown: down,
    pointermove: move,
    pointerup: up,
    pointercancel: up,
    click: stop,
    keydown: keys,
  }
  for (const [type, fn] of Object.entries(bindings)) root.addEventListener(type, fn, true)
  return {
    reset,
    show(next) {
      home?.destroy()
      screen.replaceWith(next)
      screen = next
      home = screen.querySelector('.ios-surface') && mountHomeGestures(screen, phone, camera, renderer.domElement)
      start = null
      moved = false
      if (expanded) {
        yaw = pitch = 0
        render()
      }
    },
    destroy() {
      home?.destroy()
      resize.disconnect()
      cancelAnimationFrame(frame)
      for (const [type, fn] of Object.entries(bindings)) root.removeEventListener(type, fn, true)
      renderer.domElement.remove()
    },
  }
}

export function waves() {
  const lines = Array.from({ length: 53 }, (_, i) => {
    const y = i * 4.2
    return (
      '<path d="M-10 ' +
      (610 + y * 0.1) +
      ' C 320 ' +
      (590 + y * 0.27) +
      ' 318 ' +
      (370 - y * 0.5) +
      ' 577 ' +
      (388 + y * 0.6) +
      ' S 891 ' +
      (240 + y * 1.45) +
      ' 1160 ' +
      (38 + y * 0.52) +
      '" />'
    )
  }).join('')
  $('.lines').innerHTML =
    '<svg viewBox="0 0 1140 700" preserveAspectRatio="none" fill="none" stroke="url(#threads)" stroke-width="1.05"><defs><linearGradient id="threads"><stop stop-color="#ff9d6b" stop-opacity="0"/><stop offset=".48" stop-color="#ff773a" stop-opacity=".64"/><stop offset="1" stop-color="#ff6235" stop-opacity=".29"/></linearGradient></defs>' +
    lines +
    '</svg>'
}
