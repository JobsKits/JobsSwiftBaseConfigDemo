import { attachPanZoom } from './graph.js'
import { $, $$, esc, t, btn, tr, copy } from './common.js'
let pending,
  serial = 0
function load() {
  return (pending ??= new Promise((resolve, reject) => {
    const script = document.createElement('script')
    script.src = './mermaid.min.js'
    script.onload = resolve
    script.onerror = () => {
      pending = null
      reject(new Error('Mermaid'))
    }
    document.head.append(script)
  }))
}

export function figure(diagram) {
  return `<figure class="chart"><div class="chart-tools">
    <b>Mermaid</b>${btn('minus', 'Minus', t('zoomOut'))}${btn('reset', 'RotateCcw', t('reset'))}
    ${btn('plus', 'Plus', t('zoomIn'))}${btn('copyChart', 'Copy', t('copy'))}${btn('full', 'Maximize', t('enlarge'))}</div>
    <div class="viewport" tabindex="0"><div>${tr('绘制流程图…', 'Rendering…')}</div></div>
    <details><summary>Mermaid · ${t('source')}</summary><pre>${esc(diagram)}</pre></details></figure>`
}

function interactions(node, svg) {
  const viewport = node.querySelector('.viewport')
  const surface = viewport.firstElementChild
  const canvas = surface.querySelector('svg')
  canvas.removeAttribute('style')
  const { width, height } = canvas.viewBox.baseVal
  canvas.setAttribute('width', '100%')
  canvas.setAttribute('height', '100%')
  const { zoom, reset } = attachPanZoom(viewport, surface)
  function fit() {
    reset()
    // Long charts open at the first step. Reset fits the entire diagram.
    const scale = Math.min(1.05, (viewport.clientWidth - 18) / width)
    const ratio = (scale * height) / viewport.clientHeight
    if (ratio > 1.25) zoom(ratio, 0, -viewport.clientHeight / 2 + 6)
  }
  const observer = new ResizeObserver(fit)
  observer.observe(viewport)
  node.cleanup = () => observer.disconnect()
  node.onclick = (e) => {
    const act = e.target.closest('button')?.dataset.act
    if (act === 'plus') zoom(1.3)
    if (act === 'minus') zoom(1 / 1.3)
    if (act === 'reset') reset()
    if (act === 'copyChart') copy(node.querySelector('pre').textContent)
    if (act === 'full') {
      const modal = $('#large')
      if (modal.open) {
        modal.close()
        return
      }
      const big = node.cloneNode(true)
      big.querySelector('.viewport > div').innerHTML = svg
      big.querySelector('[data-act=full]').outerHTML = btn('full', 'X', t('close'))
      modal.replaceChildren(big)
      modal.showModal()
      modal.onclose = () => {
        big.cleanup()
        modal.replaceChildren()
      }
      interactions(big, svg)
    }
  }
}
async function draw(node) {
  const id = 'flow' + ++serial
  node.dataset.id = id
  node.cleanup?.()
  const source = node.querySelector('pre').textContent
  const target = node.querySelector('.viewport > div')
  try {
    await load()
    const dark = document.documentElement.dataset.theme === 'night'
    window.mermaid.initialize({
      startOnLoad: false,
      securityLevel: 'strict',
      theme: 'base',
      flowchart: { htmlLabels: false, useMaxWidth: false, curve: 'basis', nodeSpacing: 28, rankSpacing: 36 },
      themeVariables: {
        fontFamily: 'Arial, PingFang SC, sans-serif',
        fontSize: '15px',
        primaryColor: dark ? '#462c24' : '#fff2ea',
        primaryBorderColor: '#ef8057',
        primaryTextColor: dark ? '#fff' : '#30241f',
        lineColor: dark ? '#d5c8bd' : '#897c75',
        edgeLabelBackground: dark ? '#211f1d' : '#fff',
      },
    })
    const { svg } = await window.mermaid.render(id, source)
    if (!node.isConnected || node.dataset.id !== id) return
    target.innerHTML = svg
    interactions(node, svg)
  } catch (error) {
    console.error(error)
    target.innerHTML = btn('retry', 'RotateCcw', t('reset'), tr('图表加载失败，点此重试', 'Retry chart'))
    target.firstElementChild.onclick = () => draw(node)
    node.querySelector('details').open = true
  }
}
let previous = []
export function charts() {
  for (const chart of previous) chart.cleanup?.()
  previous = $$('#article .chart')
  previous.forEach(draw)
}
export function refreshCharts() {
  if ($('#large').open) $('#large').close()
  charts()
}
