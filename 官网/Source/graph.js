import { graph, pods } from '../Data/pods.json'
import { esc, icon, src, t, tr } from './common.js'
import './graph.css'

const { nodes, edges, internal } = graph
const local = new Set(internal)
const catalog = new Set(pods.map((p) => p.name))
const graphLink = (name) => '#graph/' + encodeURIComponent(name)
const podLink = (name) => '#pods/' + encodeURIComponent(name)
const neighbors = (name, links) => [
  links.filter(([, to]) => to === name).map(([from]) => from),
  links.filter(([from]) => from === name).map(([, to]) => to),
]
const clamp = (value, max) => Math.max(-max, Math.min(value, max))

// The transformed surface is a child of the fixed viewport. No document-level listeners.
export function attachPanZoom(viewport, surface, { onZoom } = {}) {
  const points = new Map()
  let z = 1,
    x = 0,
    y = 0,
    moved = false,
    pivot = [0, 0]
  const draw = () => {
    x = clamp(x, ((z + 0.65) * viewport.clientWidth) / 2)
    y = clamp(y, ((z + 0.65) * viewport.clientHeight) / 2)
    surface.style.transform = `translate(${x}px,${y}px) scale(${z})`
    onZoom?.(z)
  }
  function reset() {
    x = y = 0
    z = 1
    draw()
  }
  function zoom(factor, dx = 0, dy = 0) {
    const next = Math.max(0.35, Math.min(18, z * factor))
    x = dx + ((x - dx) * next) / z
    y = dy + ((y - dy) * next) / z
    z = next
    draw()
  }
  const position = (event) => {
    const bounds = viewport.getBoundingClientRect()
    return [event.clientX - bounds.left - bounds.width / 2, event.clientY - bounds.top - bounds.height / 2]
  }
  const gap = ([a, b]) => Math.hypot(a.clientX - b.clientX, a.clientY - b.clientY) || 1
  viewport.onwheel = (event) => {
    event.preventDefault()
    const delta =
      event.deltaY * (event.deltaMode === 1 ? 16 : event.deltaMode === 2 ? viewport.clientHeight : 1)
    zoom(Math.exp(-clamp(delta * 0.0025, 1.2)), ...position(event))
  }
  viewport.ondragstart = () => false
  viewport.onpointerdown = (event) => {
    if (event.button > 1) return
    if (event.button === 1) {
      event.preventDefault()
      pivot = position(event)
    }
    if (!points.size) moved = false
    points.set(event.pointerId, event)
    if (points.size > 1) moved = true
    // Capture the actual target so an ordinary click can still activate an SVG link.
    event.target.setPointerCapture(event.pointerId)
  }
  viewport.onpointermove = (event) => {
    const prev = points.get(event.pointerId)
    if (!prev) return
    const dx = event.clientX - prev.clientX
    const dy = event.clientY - prev.clientY
    if (!moved && Math.hypot(dx, dy) < 4) return
    moved = true
    const old = [...points.values()]
    points.set(event.pointerId, event)
    if (points.size === 2) {
      const next = [...points.values()]
      const [ax, ay] = position(next[0])
      const [bx, by] = position(next[1])
      x += dx / 2
      y += dy / 2
      zoom(gap(next) / gap(old), (ax + bx) / 2, (ay + by) / 2)
    } else if (event.buttons & 4) {
      zoom(Math.exp(-dy * 0.01), ...pivot)
    } else {
      x += dx
      y += dy
      draw()
    }
  }
  const release = (event) => points.delete(event.pointerId)
  viewport.onpointerup = viewport.onpointercancel = viewport.onlostpointercapture = release
  viewport.onclick = (event) => {
    if (!moved || !event.detail) return
    event.preventDefault()
    event.stopPropagation()
  }
  viewport.onkeydown = (event) => {
    if (event.ctrlKey || event.metaKey || event.altKey) return
    switch (event.key) {
      case '+':
      case '=':
        zoom(1.3)
        break
      case '-':
      case '_':
        zoom(1 / 1.3)
        break
      case '0':
        reset()
        break
      case 'ArrowRight':
        x -= 42
        draw()
        break
      case 'ArrowLeft':
        x += 42
        draw()
        break
      case 'ArrowDown':
        y -= 42
        draw()
        break
      case 'ArrowUp':
        y += 42
        draw()
        break
      default:
        return
    }
    event.preventDefault()
  }
  draw()
  return { reset, zoom }
}

function card(name, x, y, width, main = false, more = 0) {
  const height = main ? 54 : 41
  const text = more ? tr('再看 ' + more + ' 项', more + ' more') : name
  const size = Math.min(main ? 16 : 14, (width - 22) / (text.length * 0.57))
  const href = more ? '' : main && catalog.has(name) ? podLink(name) : graphLink(name)
  const style = main ? 'graph-current' : more ? 'graph-extra' : local.has(name) ? '' : 'graph-outside'
  const cell = `<g class="graph-node ${style}" transform="translate(${x},${y})">
    <rect x="${-width / 2}" y="${-height / 2}" rx="9" width="${width}" height="${height}"/>
    <text font-size="${size.toFixed(1)}" text-anchor="middle" dy=".34em">${esc(text)}</text>
    </g>`
  if (main && !catalog.has(name)) return cell
  return `<a tabindex="-1" ${more ? 'href="#graph-neighbors" data-more=""' : 'href="' + href + '"'}>${cell}</a>`
}

// Focus view has two layouts. All names remain available below, including dense fan-in.
function focusChart(name, sides, mobile) {
  const id = mobile ? 'graph-tip-v' : 'graph-tip-h'
  const width = mobile ? 406 : 822
  const cap = 6
  const rows = sides.map((group) => Math.ceil(Math.min(cap, group.length) / 2))
  const height = mobile ? 126 + rows.reduce((a, b) => a + b) * 55 : 368
  const cx = width / 2
  const cy = mobile ? 63 + rows[0] * 55 : height / 2
  const title = tr('箭头指向依赖项', 'Arrows point to dependencies')
  const cards = [card(name, cx, cy, 224, true)]
  const paths = []
  sides.forEach((group, side) => {
    const total = Math.min(cap, group.length)
    const sign = side ? 1 : -1
    for (let i = 0; i < total; i++) {
      const more = i === cap - 1 && group.length > cap ? group.length - i : 0
      let x, y, route
      if (mobile) {
        const offset = total % 2 && i === total - 1 ? 0 : i % 2 ? 99 : -99
        x = cx + offset
        y = cy + sign * (90 + 55 * Math.floor(i / 2))
        const start = cy + sign * 27
        const end = y - sign * 22
        const hub = cy + sign * 49
        const line = offset === 0 ? `M${cx} ${start}V${end}` : `M${cx} ${start}V${hub}H${x}V${end}`
        // Further rows branch from the center gutter, never passing through another label.
        const branch = offset && i >= 2 ? `M${cx} ${start}V${y}H${cx + Math.sign(offset) * 8}` : line
        route = branch
      } else {
        x = cx + sign * 286
        y = cy + (i - (total - 1) / 2) * 55
        const start = cx + sign * 112
        const end = x - sign * 111
        const middle = (start + end) / 2
        route = `M${start} ${cy} C${middle} ${cy},${middle} ${y},${end} ${y}`
      }
      paths.push(`<path d="${route}" marker-${side ? 'end' : 'start'}="url(#${id})"/>`)
      cards.push(card(group[i], x, y, mobile ? 182 : 218, false, more))
    }
  })
  return `<svg class="graph-focus ${mobile ? 'graph-portrait' : 'graph-wide'}" viewBox="0 0 ${width} ${height}" aria-label="${title}">
    <defs><marker id="${id}" viewBox="0 0 10 10" refX="9" refY="5" markerWidth="5" markerHeight="5" orient="auto-start-reverse"><path d="M0 0L10 5L0 10Z" fill="var(--graph-edge)"/></marker></defs>
    <g fill="none" stroke="var(--graph-edge)" stroke-width="1.7">${paths.join('')}</g>${cards.join('')}
  </svg>`
}

// Arrange all vertices around the same circle so isolated Pods remain selectable.
function network(vertices, links) {
  const spots = new Map(
    vertices.map((pod, i) => {
      const theta = (i / vertices.length) * Math.PI * 2 - Math.PI / 2
      return [pod, { x: Math.cos(theta) * 460, y: Math.sin(theta) * 460, angle: (theta * 180) / Math.PI }]
    }),
  )
  const curves = links.map(([a, b]) => {
    const from = spots.get(a),
      to = spots.get(b)
    return `<path data-from="${esc(a)}" data-to="${esc(b)}" d="M${from.x} ${from.y}Q0 0 ${to.x} ${to.y}"/>`
  })
  const labels = vertices.map((vertex) => {
    const { x, y, angle } = spots.get(vertex)
    const left = x < 0
    return `<a href="${graphLink(vertex)}" tabindex="-1" data-pod="${esc(vertex)}"
      transform="translate(${x} ${y}) rotate(${angle + (left ? 180 : 0)})">
      <title>${esc(vertex)}</title>
      <circle r="8" fill="${local.has(vertex) ? 'var(--ink)' : 'var(--graph-blue)'}"/>
      <text x="${left ? -16 : 16}" dy=".34em" text-anchor="${left ? 'end' : 'start'}">${esc(vertex)}</text>
    </a>`
  })
  return `<svg class="graph-network" viewBox="-716 -716 1432 1432" aria-label="${t('graph')}">
    <defs><marker id="graph-net-tip" viewBox="0 0 10 10" refX="13" refY="5" markerWidth="7" markerHeight="7" orient="auto"><path d="M0 0L10 5L0 10Z" fill="var(--accent)"/></marker></defs>
    <g fill="none">${curves.join('')}</g>${labels.join('')}
  </svg>`
}

function search(section, name) {
  const field = section.querySelector('input')
  const results = section.querySelector('.graph-results')
  const close = () => {
    results.hidden = true
    field.setAttribute('aria-expanded', 'false')
  }
  function update() {
    const term = field.value.trim().toLowerCase()
    const matches = nodes.filter((n) => n.toLowerCase().includes(term))
    results.innerHTML =
      matches
        .map(
          (n) => `<a href="${graphLink(n)}" ${n === name ? 'aria-current="page"' : ''}>
      <span>${esc(n)}</span><small>${local.has(n) ? tr('仓库内', 'Internal') : tr('外部', 'External')}</small></a>`,
        )
        .join('') || `<p>${t('noMatch')}</p>`
    results.hidden = false
    results.scrollTop = 0
    field.setAttribute('aria-expanded', 'true')
  }
  field.oninput = field.onfocus = field.onclick = update
  section.onfocusout = (event) => {
    if (!section.contains(event.relatedTarget)) close()
  }
  section.onkeydown = (event) => {
    const active = document.activeElement
    if (event.key === 'Escape') {
      field.focus()
      close()
      event.preventDefault()
    } else if (event.key === 'Enter' && active === field) {
      results.querySelector('a')?.click()
      event.preventDefault()
    } else if (event.key === 'ArrowDown' || event.key === 'ArrowUp') {
      if (results.hidden) update()
      const entries = [...results.querySelectorAll('a')]
      const step = event.key === 'ArrowDown' ? 1 : -1
      const index = active === field ? (step > 0 ? 0 : entries.length - 1) : entries.indexOf(active) + step
      ;(entries[index] || field).focus()
      event.preventDefault()
    }
  }
}

export function showGraph(root, slug) {
  const name = nodes.find((n) => n === slug || encodeURIComponent(n) === slug) || 'JobsImageTools'
  const label = tr('查找 Pod', 'Find a Pod')
  const kinds = [tr('被依赖', 'Used by'), tr('直接依赖', 'Depends on')]
  const extras = internal.filter((n) => !catalog.has(n))
  const missing = pods.filter((p) => !local.has(p.name)).map((p) => p.name)
  const total = nodes.length
  const inside = internal.length
  const count = edges.length
  const legend = tr('仓库内', 'Internal')
  const outside = tr('外部', 'External')
  const focus = tr('单个 Pod', 'Focus')
  const all = tr('全局图谱', 'Network')
  const tool = (key, glyph, text) =>
    `<button type="button" data-graph="${key}" title="${text}" aria-label="${text}">${icon(glyph, 17)}</button>`
  root.innerHTML = `<h2>${t('graph')}</h2>
    <p class="deck">${tr(
      '报告记录了 ' +
        total +
        ' 个节点和 ' +
        count +
        ' 条直接依赖，其中 ' +
        graph.internalEdgeCount +
        ' 条连接仓库内的 Pod。箭头从使用方指向依赖项。',
      'The report maps ' +
        total +
        ' nodes and ' +
        count +
        ' direct dependencies, including ' +
        graph.internalEdgeCount +
        ' internal edges. Arrows point from consumers to dependencies.',
    )}</p>
    <section class="graph-shell">
      <div class="graph-filters">
        <div class="graph-query">${icon('Search', 17)}<input type="search" placeholder="${label} · ${total}" aria-label="${label}" aria-controls="graph-hits" aria-expanded="false" autocomplete="off">
          <div class="graph-results" id="graph-hits" hidden></div>
        </div>
        <select aria-label="${tr('依赖范围', 'Edge filter')}">
          <option value="all">${tr('全部依赖', 'All edges')} · ${count}</option>
          <option value="internal">${tr('仓库内依赖', 'Internal edges')} · ${graph.internalEdgeCount}</option>
          <option value="external">${tr('外部依赖', 'External edges')} · ${count - graph.internalEdgeCount}</option>
        </select>
        <div class="graph-tabs">
          <button type="button" aria-pressed="true" data-view="focus">${focus}</button>
          <button type="button" aria-pressed="false" data-view="network">${all}</button>
        </div>
      </div>
      <div class="graph-frame">
        <div class="graph-bar">
          <div class="graph-legend"><span>${legend} ${inside}</span><span>${outside} ${total - inside}</span></div>
          <div class="graph-tools">${tool('out', 'Minus', t('zoomOut'))}<output>100%</output>${tool('in', 'Plus', t('zoomIn'))}${tool('fit', 'ScanLine', t('reset'))}</div>
        </div>
        <div class="graph-viewport" tabindex="0" aria-label="${tr('可拖动和缩放的依赖图', 'Pan and zoom dependency graph')}"><div class="graph-surface"></div></div>
        <div class="graph-caption"></div>
      </div>
      <div class="graph-detail"></div>
      <div class="graph-sources">
        <h3>${tr('报告与当前工程', 'Report and project')}</h3>
        <p>${esc(graph.date)} · ${tr(
          '报告收录 ' +
            inside +
            ' 份 Podspec，其中 ' +
            graph.fallback +
            ' 份使用静态解析。记录的跨 Pod 循环为 ' +
            graph.cycles +
            ' 处。',
          'The snapshot includes ' +
            inside +
            ' Podspecs, with ' +
            graph.fallback +
            ' parsed statically and ' +
            graph.cycles +
            ' reported cycles.',
        )}</p>
        <p>${tr(
          '仓库内节点中，' +
            (inside - extras.length) +
            ' 个对应 JobsByPods。' +
            (extras.length ? extras.join('、') + ' 也计入仓库内节点。' : '') +
            (missing.length ? '本次清单中尚未进入报告的组件有 ' + missing.join('、') + '。' : '') +
            '图中包含可选子规格，静态解析可能遗漏动态声明。核对本次安装的实际版本与依赖请查看 Podfile.lock。',
          inside -
            extras.length +
            ' internal nodes match JobsByPods. ' +
            (extras.length ? 'The report also counts ' + extras.join(', ') + ' as internal. ' : '') +
            (missing.length ? 'Missing from the report: ' + missing.join(', ') + '. ' : '') +
            'Optional subspecs appear here and static parsing may miss dynamic declarations. See Podfile.lock for resolved versions and dependencies.',
        )}</p>
        <div class="links">${src(graph.source, tr('分析报告', 'Report'))}${src(graph.source.replace('.md', '_all.dot'), 'Graphviz DOT')}${src(graph.source.replace('.md', '_all.mmd'), 'Mermaid')}${src('Podfile.lock')}</div>
      </div>
    </section>`

  const shell = root.querySelector('.graph-shell')
  const viewport = shell.querySelector('.graph-viewport')
  const surface = shell.querySelector('.graph-surface')
  const caption = shell.querySelector('.graph-caption')
  const detail = shell.querySelector('.graph-detail')
  const select = shell.querySelector('select')
  const output = shell.querySelector('output')
  const camera = attachPanZoom(viewport, surface, {
    onZoom: (z) => {
      output.textContent = Math.round(z * 100) + '%'
    },
  })
  search(shell.querySelector('.graph-query'), name)
  let global = false
  const linksFor = () =>
    edges.filter(([, to]) => select.value === 'all' || local.has(to) === (select.value === 'internal'))
  function highlight(vertex) {
    const [incoming, outgoing] = neighbors(vertex, linksFor())
    const active = new Set([vertex, ...incoming, ...outgoing])
    for (const path of surface.querySelectorAll('[data-from]')) {
      path.classList.toggle('graph-highlight', path.dataset.from === vertex || path.dataset.to === vertex)
    }
    for (const anchor of surface.querySelectorAll('[data-pod]')) {
      anchor.classList.toggle('graph-highlight', active.has(anchor.dataset.pod))
      anchor.classList.toggle('graph-selected', anchor.dataset.pod === vertex)
    }
    caption.textContent = `${vertex}  ·  ${kinds[0]} ${incoming.length}  ·  ${kinds[1]} ${outgoing.length}`
  }
  function render() {
    const links = linksFor()
    const sides = neighbors(name, links)
    const vertices =
      select.value === 'all'
        ? nodes
        : nodes.filter((n) =>
            select.value === 'internal' ? local.has(n) : links.some((pair) => pair.includes(n)),
          )
    viewport.classList.toggle('graph-global', global)
    if (global) {
      surface.innerHTML = network(vertices, links)
      highlight(vertices.includes(name) ? name : vertices[0])
    } else {
      const empty = !sides[0].length && !sides[1].length
      surface.innerHTML = focusChart(name, sides, false) + focusChart(name, sides, true)
      caption.textContent = empty
        ? tr('当前范围内没有直接关联', 'No direct connections in this scope')
        : tr(
            '点击节点切换焦点，拖动平移，滚轮或双指缩放。',
            'Select a node to refocus. Drag to pan and scroll or pinch to zoom.',
          )
    }
    detail.innerHTML = `<div class="graph-name"><h3>${esc(name)}</h3>${catalog.has(name) ? `<a href="${podLink(name)}">${tr('组件详情', 'Pod details')}${icon('ArrowUpRight', 15)}</a>` : ''}</div>
      <div class="graph-neighbors" tabindex="-1">${sides
        .map(
          (group, i) => `<div><b>${kinds[i]} · ${group.length}</b>
        ${group.length ? group.map((n) => `<a href="${graphLink(n)}" class="${local.has(n) ? '' : 'graph-ext'}">${esc(n)}</a>`).join('') : '<span>—</span>'}</div>`,
        )
        .join('')}</div>`
    camera.reset()
  }
  surface.onmouseover = (event) => {
    const anchor = event.target.closest('[data-pod]')
    if (global && anchor) highlight(anchor.dataset.pod)
  }
  shell.onclick = (event) => {
    const button = event.target.closest('button')
    if (event.target.closest('[data-more]')) {
      event.preventDefault()
      const list = detail.querySelector('.graph-neighbors')
      list.focus({ preventScroll: true })
      list.scrollIntoView({ block: 'center' })
    }
    if (!button) return
    if (button.dataset.view) {
      global = button.dataset.view === 'network'
      for (const item of shell.querySelectorAll('[data-view]'))
        item.setAttribute('aria-pressed', String(button === item))
      render()
    }
    if (button.dataset.graph === 'in') camera.zoom(1.3)
    if (button.dataset.graph === 'out') camera.zoom(1 / 1.3)
    if (button.dataset.graph === 'fit') camera.reset()
  }
  select.onchange = render
  render()
}
