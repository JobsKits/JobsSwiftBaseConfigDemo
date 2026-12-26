import { esc, read, save, locales, goLab } from './common.js'
const storage = new Map()
const pos = (x, y, w, h) => `left:${x}px;top:${y}px;width:${w}px;height:${h}px`
export function activate(root, item, links, special) {
  const id = item.id
  if (special) return special(root, id)
  let timer,
    amount = 0,
    reverse = false
  let messageTimer
  const create = (tag, style, html = '') => {
    const el = document.createElement(tag)
    el.style.cssText = 'position:absolute;' + style
    el.innerHTML = html
    root.append(el)
    return el
  }
  const label = create(
    'div',
    pos(32, 569, 338, 60) +
      ';display:none;background:#18181de8;color:white;border-radius:14px;align-items:center;justify-content:center;font-size:18px',
  )
  const toast = (text) => {
    label.textContent = text
    label.style.display = 'flex'
    clearTimeout(messageTimer)
    messageTimer = setTimeout(() => (label.style.display = 'none'), 1600)
  }
  const world = id === 'RootWorldClockVC'
  const clock =
    world &&
    create(
      'div',
      pos(29, 255, 327, 77) + ';text-align:left;padding:6px;background:#8df8dc;font-size:30px;color:#075755',
    )
  const showClock = () =>
    (clock.textContent = new Date().toLocaleTimeString('en-US', { hour12: read('hour', '12') === '12' }))
  if (world) {
    showClock()
    timer = setInterval(showClock, 1000)
  }
  const progress = id === 'JobsProgressDemoVC'
  const slider = root.querySelector('input[type=range]')
  const status =
    links.some((l) => l.action === 'play') &&
    create(
      'output',
      pos(30, progress ? 574 : 135, 342, 62) +
        ';border-radius:14px;display:none;font-size:20px;line-height:62px;background:#eff4ff;color:#1473db',
    )
  function renderTime() {
    status.style.display = 'block'
    if (slider) slider.value = amount
    status.textContent = progress
      ? Math.round(amount) + '%'
      : id === 'TimerDemoVC'
        ? (amount / 10).toFixed(1) + ' s'
        : (10 - amount / 10).toFixed(1) + ' s'
    status.style.background = 'linear-gradient(90deg,#aee4ff ' + amount + '%,#eff4ff 0%)'
    if (id === 'JobsImageRotationDemoVC') {
      status.style.top = '113px'
      status.innerHTML = [1, -1]
        .map(
          (n) =>
            `<b style="display:inline-block;font-size:40px;transform:rotate(${amount * n * 6}deg)">◷</b>`,
        )
        .join('　　　 ')
    }
  }
  const rows = storage.get(id) || []
  storage.set(id, rows)
  function table() {
    root.querySelector('.sample-table')?.remove()
    if (!rows.length) return
    const pane = create('div', pos(13, 328, 376, 230) + ';background:white;overflow:auto')
    pane.className = 'sample-table'
    pane.innerHTML = rows
      .map(
        (row, i) =>
          `<button style="display:flex;width:100%;padding:16px;justify-content:space-between;border-bottom:1px solid #ddd">${esc(row)} <b>删除</b></button>`,
      )
      .join('')
    Array.from(pane.children).forEach(
      (el, i) =>
        (el.onclick = () => {
          rows.splice(i, 1)
          table()
        }),
    )
  }
  if (links.some((l) => l.action === 'add')) table()
  function action(l, el) {
    switch (l.action) {
      case 'open':
        goLab(l.id, root)
        break
      case 'language': {
        const picker = create(
          'div',
          pos(15, 340, 372, 450) + ';padding:20px;border-radius:20px;background:#f3f3f9;overflow:auto',
        )
        picker.innerHTML = Object.values(locales)
          .map(([name]) => `<button style="width:100%;padding:12px">${name}</button>`)
          .join('')
        picker.onclick = (e) => {
          if (e.target.tagName === 'BUTTON') {
            el.textContent = e.target.textContent
            el.style.background = 'white'
            picker.remove()
          }
        }
        break
      }
      case 'toggle': {
        const active = el.dataset.on !== 'true'
        el.dataset.on = active
        if (id === 'RootListSettingsVC') {
          el.setAttribute('aria-checked', String(active))
          save('collapse', String(active))
          break
        }
        el.style.background = active ? '#31c960' : '#ddd'
        el.textContent = active ? '✓' : '—'
        if (world) {
          save('hour', active ? '24' : '12')
          showClock()
        } else if (slider) slider.disabled = !active
        break
      }
      case 'refresh':
        table()
        toast('查询结果 · ' + rows.length)
        break
      case 'add': {
        const form = create(
          'form',
          pos(29, 252, 344, 220) + ';padding:24px;background:#eeeef5;border-radius:18px',
        )
        form.innerHTML =
          '<h3>添加用户</h3><input placeholder="姓名" value="Jobs" required maxlength="24"><input type="number" min="0" max="120" value="28" required><button type="button">取消</button>　<button>保存</button>'
        form.querySelector('button').onclick = () => form.remove()
        form.onsubmit = (e) => {
          e.preventDefault()
          rows.push(form.elements[0].value + ' · ' + form.elements[1].value)
          form.remove()
          table()
        }
        break
      }
      case 'clear':
        rows.length = 0
        table()
        toast(l.label)
        break
      case 'play':
        clearInterval(timer)
        reverse = l.label === '回退'
        if (amount >= 100 && !reverse) amount = 0
        renderTime()
        timer = setInterval(() => {
          amount = Math.max(0, Math.min(100, amount + (reverse ? -1 : 1)))
          renderTime()
          if (amount === 100 || amount === 0) clearInterval(timer)
        }, 100)
        break
      case 'pause':
        clearInterval(timer)
        break
      case 'stop':
        clearInterval(timer)
        amount = 0
        renderTime()
        break
      case 'slider':
        amount = +el.value
        renderTime()
        break
    }
  }
  root.querySelectorAll('.hot').forEach((el, i) => {
    const link = links[i]
    if (link.action === 'toggle') {
      el.dataset.on = world ? String(read('hour') === '24') : slider ? 'true' : read('collapse', 'true')
      if (id === 'RootListSettingsVC') {
        el.style.cssText = pos(298, 485, 73, 46)
        el.classList.add('home-collapse')
        el.setAttribute('role', 'switch')
        el.setAttribute('aria-checked', el.dataset.on)
      }
    }
    el[link.action === 'slider' ? 'oninput' : 'onclick'] = () => action(link, el)
  })
  return () => {
    clearInterval(timer)
    clearTimeout(messageTimer)
  }
}
