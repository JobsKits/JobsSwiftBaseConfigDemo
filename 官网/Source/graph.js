import graphText from '../Dependencies/graph.json' with { type: 'text' }
import { pods } from '../Data/pods.json'
import { copy, esc, icon, src, t, tr } from './common.js'
import './graph.css'

// Share one copy of the exact published bytes between the catalog, chart and offline download.
export const graph = JSON.parse(graphText)
const local = new Set(graph.internal)
const catalog = new Map(pods.map((p) => [p.name, p]))
const specs = new Map(graph.specs.map((spec) => [spec.name, spec.path]))
const roots = new Set(graph.resolved?.direct)
const graphLink = (name, installed) => '#graph/' + encodeURIComponent(name) + (installed ? '/installed' : '')
const podLink = (name) => '#pods/' + encodeURIComponent(name)
const neighbors = (name, links) => [
  links.filter(([, to]) => to === name).map(([from]) => from),
  links.filter(([from]) => from === name).map(([, to]) => to),
]
const clamp = (value, max) => Math.max(-max, Math.min(value, max))

function graphView(installed) {
  const data = installed ? graph.resolved : graph
  // Directness is relative to the app's DEPENDENCIES, not the selected Pod.
  const kind = (name) => {
    if (local.has(name)) return 'internal'
    if (!installed) return 'external'
    return roots.has(name) ? 'direct' : 'transitive'
  }
  const labels = {
    internal: tr('仓库内', 'Internal'),
    external: tr('外部', 'External'),
    direct: tr('直接第三方', 'Direct third-party'),
    transitive: tr('传递第三方', 'Transitive third-party'),
  }
  return {
    nodes: data?.nodes ?? [],
    edges: data?.edges ?? [],
    kind,
    labels,
    version: (name) => data?.versions?.[name],
    href: (name) => graphLink(name, installed),
  }
}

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

function card(view, name, x, y, width, main = false, more = 0) {
  const height = main ? 54 : 41
  const text = more ? tr('再看 ' + more + ' 项', more + ' more') : name
  const size = Math.min(main ? 16 : 14, (width - 22) / (text.length * 0.57))
  const href = more ? '' : main && catalog.has(name) ? podLink(name) : view.href(name)
  const version = !more && view.version(name)
  const style = main ? 'graph-current' : more ? 'graph-extra' : local.has(name) ? '' : 'graph-outside'
  const cell = `<g class="graph-node ${style}" data-kind="${view.kind(name)}" transform="translate(${x},${y})">
    <title>${esc(text)}${version ? ' · ' + esc(version) : ''}</title>
    <rect x="${-width / 2}" y="${-height / 2}" rx="9" width="${width}" height="${height}"/>
    <text font-size="${size.toFixed(1)}" text-anchor="middle" y="${version ? -7 : 0}" dy=".34em">${esc(text)}</text>
    ${version ? `<text class="graph-node-version" text-anchor="middle" y="${main ? 15 : 12}">${esc(version)}</text>` : ''}
    </g>`
  if (main && !catalog.has(name)) return cell
  return `<a tabindex="-1" ${more ? 'href="#graph-neighbors" data-more=""' : 'href="' + href + '"'}>${cell}</a>`
}

// Focus view has two layouts. All names remain available below, including dense fan-in.
function focusChart(view, name, sides, mobile) {
  const id = mobile ? 'graph-tip-v' : 'graph-tip-h'
  const width = mobile ? 406 : 822
  const cap = 6
  const rows = sides.map((group) => Math.ceil(Math.min(cap, group.length) / 2))
  const height = mobile ? 126 + rows.reduce((a, b) => a + b) * 55 : 368
  const cx = width / 2
  const cy = mobile ? 63 + rows[0] * 55 : height / 2
  const title = tr('箭头指向依赖项', 'Arrows point to dependencies')
  const cards = [card(view, name, cx, cy, 224, true)]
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
      cards.push(card(view, group[i], x, y, mobile ? 182 : 218, false, more))
    }
  })
  return `<svg class="graph-focus ${mobile ? 'graph-portrait' : 'graph-wide'}" viewBox="0 0 ${width} ${height}" aria-label="${title}">
    <defs><marker id="${id}" viewBox="0 0 10 10" refX="9" refY="5" markerWidth="5" markerHeight="5" orient="auto-start-reverse"><path d="M0 0L10 5L0 10Z" fill="var(--graph-edge)"/></marker></defs>
    <g fill="none" stroke="var(--graph-edge)" stroke-width="1.7">${paths.join('')}</g>${cards.join('')}
  </svg>`
}

// Arrange all vertices around the same circle so isolated Pods remain selectable.
function network(view, vertices, links) {
  const radius = Math.max(460, (vertices.length * 20) / (2 * Math.PI))
  const extent = radius + Math.max(256, ...vertices.map((v) => v.length * 9 + 30))
  const spots = new Map(
    vertices.map((pod, i) => {
      const theta = (i / vertices.length) * Math.PI * 2 - Math.PI / 2
      return [pod, { x: Math.cos(theta) * radius, y: Math.sin(theta) * radius, angle: (theta * 180) / Math.PI }]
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
    const version = view.version(vertex)
    return `<a href="${view.href(vertex)}" tabindex="-1" data-pod="${esc(vertex)}" data-kind="${view.kind(vertex)}"
      transform="translate(${x} ${y}) rotate(${angle + (left ? 180 : 0)})">
      <title>${esc(vertex)}${version ? ' · ' + esc(version) : ''} · ${view.labels[view.kind(vertex)]}</title>
      <circle r="8" fill="${local.has(vertex) ? 'var(--ink)' : 'var(--graph-kind)'}"/>
      <text x="${left ? -16 : 16}" dy=".34em" text-anchor="${left ? 'end' : 'start'}">${esc(vertex)}</text>
    </a>`
  })
  return `<svg class="graph-network" viewBox="-${extent} -${extent} ${2 * extent} ${2 * extent}" aria-label="${t('graph')}">
    <defs><marker id="graph-net-tip" viewBox="0 0 10 10" refX="13" refY="5" markerWidth="7" markerHeight="7" orient="auto"><path d="M0 0L10 5L0 10Z" fill="var(--accent)"/></marker></defs>
    <g fill="none">${curves.join('')}</g>${labels.join('')}
  </svg>`
}

function search(section, name, view) {
  const field = section.querySelector('input')
  const results = section.querySelector('.graph-results')
  const close = () => {
    results.hidden = true
    field.setAttribute('aria-expanded', 'false')
  }
  function update() {
    const term = field.value.trim().toLowerCase()
    const matches = view.nodes.filter((n) => n.toLowerCase().includes(term))
    results.innerHTML =
      matches
        .map(
          (n) => `<a href="${view.href(n)}" data-kind="${view.kind(n)}" ${n === name ? 'aria-current="page"' : ''}>
      <span>${esc(n)}${view.version(n) ? ` <small>${esc(view.version(n))}</small>` : ''}</span>
      <small>${view.labels[view.kind(n)]}</small></a>`,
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

function modeTabs(name, installed) {
  const modeLink = (key, active, title) =>
    `<a data-graph-mode="${key}" href="${graphLink(name, key === 'installed')}"${active ? ' aria-current="page"' : ''}>${title}</a>`
  return `<div class="graph-header">
    <nav class="graph-modes" aria-label="${tr('依赖数据来源', 'Dependency source')}">
      ${modeLink('declared', !installed, tr('Podspec 声明', 'Podspec declarations'))}
      ${modeLink('installed', installed, tr('实际安装', 'Installed') + ' · Podfile.lock')}
    </nav>
    <a class="graph-download" href="./Dependencies/graph.json" download="graph.json">${icon('ArrowDown', 16)}${tr('下载', 'Download')} graph.json</a>
  </div>`
}

function downloadOffline(event) {
  // Chrome can navigate to a sibling file: URL even when its link has a download attribute.
  event.preventDefault()
  const link = document.createElement('a')
  link.download = event.currentTarget.download
  const url = URL.createObjectURL(new Blob([graphText], { type: 'application/json' }))
  link.href = url
  link.click()
  setTimeout(() => URL.revokeObjectURL(url), 1000)
}

function evidence(name, installed) {
  const pod = catalog.get(name)
  const count = graph.internal.length
  const found = graph.internal.filter((n) => catalog.has(n)).length
  const fallback = graph.fallback
    ? tr(`其中 ${graph.fallback} 份 Podspec 采用静态解析，可能遗漏动态声明。`,
        `Static parsing of ${graph.fallback} specs may miss dynamic declarations.`)
    : ''
  const notes = installed
    ? tr(
        '直接引入的第三方 Pod 列在 Podfile.lock 的 DEPENDENCIES 中，其余第三方 Pod 经其他依赖传递引入。筛选按箭头指向的 Pod 分类。版本取自 PODS，子规格合并到主 Pod。',
        'Direct third-party Pods appear in DEPENDENCIES in Podfile.lock. Other third-party Pods are transitive. Filters classify the target of each arrow. Versions come from PODS, with subspecs grouped by root Pod.',
      )
    : tr(
        `仓库内的 ${count} 个 Pod 中，${found} 个可在 JobsByPods 查看。声明包含可选子规格。检测到 ${graph.cycles} 处跨 Pod 循环。${fallback}`,
        `${found} of ${count} internal Pods have JobsByPods entries. Declarations include optional subspecs. The graph contains ${graph.cycles} cross-Pod cycles. ${fallback}`,
      )
  const cycles = !installed && graph.cyclePaths?.length
    ? `<details><summary>${tr('查看循环路径', 'Show cycle paths')}</summary>
       ${graph.cyclePaths.map((path) => `<p>${esc(Array.isArray(path) ? path.join(' → ') : path)}</p>`).join('')}</details>`
    : ''
  return `<div class="graph-sources">
    <h3>${tr('数据来源', 'Data sources')}</h3>
    <p>${notes}</p>
    ${cycles}
    <div class="links">${src(pod?.spec, name + '.podspec')}${src('Podfile.lock')}</div>
  </div>`
}

function summary(view, name, installed) {
  const [dependents, dependencies] = neighbors(name, view.edges)
  const present = view.nodes.includes(name)
  return JSON.stringify({
    schemaVersion: graph.schemaVersion,
    mode: installed ? 'installed' : 'declared',
    source: installed ? 'Podfile.lock' : 'Podspec',
    name,
    present,
    kind: present ? view.kind(name) : null,
    version: view.version(name) ?? null,
    podspec: specs.get(name) ?? catalog.get(name)?.spec ?? null,
    dependencies,
    dependents,
  }, null, 2)
}

function nodeDetails(view, name, installed, sides, kinds) {
  const version = view.version(name)
  const pod = catalog.has(name)
    ? `<a href="${podLink(name)}">${tr('组件详情', 'Pod details')}${icon('ArrowUpRight', 15)}</a>`
    : ''
  const node = (n) => `<a href="${view.href(n)}" title="${view.labels[view.kind(n)]}" data-kind="${view.kind(n)}" class="${local.has(n) ? '' : 'graph-ext'}">
    ${esc(n)}${view.version(n) ? ` <small>${esc(view.version(n))}</small>` : ''}</a>`
  const groups = sides.map((group, i) => `<div>
    <b>${kinds[i]} · ${group.length}</b>
    ${group.length ? group.map(node).join('') : '<span>—</span>'}
  </div>`)
  return `<div class="graph-name">
    <div class="graph-identity">
      <h3>${esc(name)}</h3>
      ${version ? `<span class="graph-version">${esc(version)}</span>` : ''}
      ${view.nodes.includes(name) ? `<small>${view.labels[view.kind(name)]}</small>` : ''}
    </div>
    ${pod}
  </div>
  <div class="graph-neighbors" tabindex="-1">${groups.join('')}</div>
  <div class="graph-data">
    <button type="button" data-graph="copy">${icon('Copy', 15)}${tr('复制节点 JSON', 'Copy node JSON')}</button>
    <details><summary>${tr('查看完整节点摘要', 'Inspect the full node summary')}</summary>
      <pre tabindex="0"><code>${esc(summary(view, name, installed))}</code></pre>
    </details>
  </div>`
}

export function showGraph(root, slug, mode) {
  const installed = mode === 'installed'
  const view = graphView(installed)
  const { nodes, edges, kind, labels } = view
  const requested = [...graph.nodes, ...(graph.resolved?.nodes ?? []), ...catalog.keys()]
    .find((n) => n === slug || encodeURIComponent(n) === slug)
  const name = requested || (nodes.includes('JobsImageTools') ? 'JobsImageTools' : nodes[0] || graph.nodes[0] || '')
  const source = installed ? 'installed' : 'declared'
  root.innerHTML = `<h2>${t('graph')}</h2>
    <section class="graph-shell" data-mode="${source}">${modeTabs(name, installed)}</section>`
  const shell = root.querySelector('.graph-shell')
  if (location.protocol === 'file:') shell.querySelector('.graph-download').onclick = downloadOffline
  if (!nodes.length) {
    shell.insertAdjacentHTML('beforeend', `<p class="deck" role="status">${installed
      ? tr('当前没有可用的 Podfile.lock 安装记录。可切换到 Podspec 声明查看依赖。', 'No installation data is available from Podfile.lock. Switch to Podspec declarations to inspect dependencies.')
      : tr('当前没有可用的 Podspec 声明。', 'No Podspec declarations are available.')}</p>`)
    return
  }
  const label = tr('查找 Pod', 'Find a Pod')
  const kinds = [tr('被依赖', 'Used by'), tr('直接依赖', 'Depends on')]
  const total = nodes.length
  const count = edges.length
  const internalEdge = ([from, to]) => local.has(from) && local.has(to)
  const legend = installed ? ['internal', 'direct', 'transitive'] : ['internal', 'external']
  const scope = {
    all: tr('全部依赖', 'All edges'),
    internal: tr('仓库内依赖', 'Internal edges'),
    external: tr('外部依赖', 'External edges'),
  }
  if (installed) {
    scope.direct = labels.direct
    scope.transitive = labels.transitive
  }
  const filtered = {
    all: edges,
    internal: edges.filter(internalEdge),
    external: edges.filter((edge) => !internalEdge(edge)),
  }
  if (installed) {
    for (const key of ['direct', 'transitive'])
      filtered[key] = edges.filter(([, to]) => kind(to) === key)
  }
  const internalCount = installed ? filtered.internal.length : graph.internalEdgeCount
  const missing = !nodes.includes(name)
  const tool = (key, glyph, text) =>
    `<button type="button" data-graph="${key}" title="${text}" aria-label="${text}">${icon(glyph, 17)}</button>`
  shell.insertAdjacentHTML('beforeend', `
      <p class="graph-intro">${tr(
        `${total} 个节点，${count} 条直接依赖，其中 ${internalCount} 条连接仓库内的 Pod。箭头从使用方指向依赖项。`,
        `${total} nodes and ${count} direct dependencies, including ${internalCount} internal edges. Arrows point from consumers to dependencies.`,
      )}</p>
      ${missing ? `<p class="graph-missing" role="status"><b>${esc(name)}</b> ${installed
        ? tr('未出现在 Podfile.lock 中。', 'does not appear in Podfile.lock.')
        : tr('未出现在 Podspec 声明图中。', 'does not appear in the Podspec graph.')}</p>` : ''}
      <div class="graph-filters">
        <div class="graph-query">${icon('Search', 17)}<input type="search" placeholder="${label} · ${total}" aria-label="${label}" aria-controls="graph-hits" aria-expanded="false" autocomplete="off">
          <div class="graph-results" id="graph-hits" hidden></div>
        </div>
        <select aria-label="${tr('依赖范围', 'Edge filter')}">
          ${Object.entries(scope).map(([key, text]) => `<option value="${key}">${text} · ${filtered[key].length}</option>`).join('')}
        </select>
        <div class="graph-tabs">
          <button type="button" aria-pressed="true" data-view="focus">${tr('单个 Pod', 'Focus')}</button>
          <button type="button" aria-pressed="false" data-view="network">${tr('全局图谱', 'Network')}</button>
        </div>
      </div>
      <div class="graph-frame">
        <div class="graph-bar">
          <div class="graph-legend">${legend.map((key) => `<span data-kind="${key}">${labels[key]} ${nodes.filter((n) => kind(n) === key).length}</span>`).join('')}</div>
          <div class="graph-tools">${tool('out', 'Minus', t('zoomOut'))}<output>100%</output>${tool('in', 'Plus', t('zoomIn'))}${tool('fit', 'ScanLine', t('reset'))}</div>
        </div>
        <div class="graph-viewport" tabindex="0" aria-label="${tr('可拖动和缩放的依赖图', 'Pan and zoom dependency graph')}"><div class="graph-surface"></div></div>
        <div class="graph-caption"></div>
      </div>
      <div class="graph-detail"></div>
      ${evidence(name, installed)}`)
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
  search(shell.querySelector('.graph-query'), name, view)
  let global = false
  function highlight(vertex) {
    const [incoming, outgoing] = neighbors(vertex, filtered[select.value])
    const active = new Set([vertex, ...incoming, ...outgoing])
    for (const path of surface.querySelectorAll('[data-from]')) {
      path.classList.toggle('graph-highlight', path.dataset.from === vertex || path.dataset.to === vertex)
    }
    for (const anchor of surface.querySelectorAll('[data-pod]')) {
      anchor.classList.toggle('graph-highlight', active.has(anchor.dataset.pod))
      anchor.classList.toggle('graph-selected', anchor.dataset.pod === vertex)
    }
    const version = view.version(vertex)
    caption.textContent = `${vertex}${version ? ' · ' + version : ''}  ·  ${kinds[0]} ${incoming.length}  ·  ${kinds[1]} ${outgoing.length}`
  }
  function render() {
    const links = filtered[select.value]
    const sides = neighbors(name, links)
    viewport.classList.toggle('graph-global', global)
    if (global) {
      const connected = new Set(links.flat())
      const vertices = nodes.filter((n) => select.value === 'all' || connected.has(n) ||
        kind(n) === select.value || (select.value === 'external' && !local.has(n)))
      surface.innerHTML = network(view, vertices, links)
      if (vertices.length) highlight(vertices.includes(name) ? name : vertices[0])
      else caption.textContent = t('noMatch')
    } else {
      const empty = !sides[0].length && !sides[1].length
      surface.innerHTML = focusChart(view, name, sides, false) + focusChart(view, name, sides, true)
      caption.textContent = empty
        ? tr('当前范围内没有直接关联', 'No direct connections in this scope')
        : tr(
            '点击节点切换焦点，拖动平移，滚轮或双指缩放。',
            'Select a node to refocus. Drag to pan and scroll or pinch to zoom.',
          )
    }
    detail.innerHTML = nodeDetails(view, name, installed, sides, kinds)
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
    if (button.dataset.graph === 'copy') copy(detail.querySelector('code').textContent)
    if (button.dataset.graph === 'in') camera.zoom(1.3)
    if (button.dataset.graph === 'out') camera.zoom(1 / 1.3)
    if (button.dataset.graph === 'fit') camera.reset()
  }
  select.onchange = render
  render()
}
