import { chromium } from 'playwright-core'
import { verifyHomeGestures } from './home-gestures.mjs'
import assert from 'node:assert/strict'
import { pathToFileURL, fileURLToPath } from 'node:url'
import { join, resolve } from 'node:path'
import { readFileSync } from 'node:fs'
const source = new URL('../', import.meta.url)
const data = (name) => JSON.parse(readFileSync(new URL('Data/' + name + '.json', source)))
const dest = process.argv[2] || fileURLToPath(source)
const site = dest.startsWith('https://') ? dest : pathToFileURL(join(resolve(dest), 'index.html')).href
const browser = await chromium.launch({ channel: 'chrome', headless: true })
const errors = []
try {
  const page = await browser.newPage({
    locale: 'zh-CN',
    viewport: { width: 1360, height: 850 },
    colorScheme: 'light',
  })
  page.setDefaultTimeout(15000)
  page.on('pageerror', (e) => errors.push(e.message))
  page.on('popup', () => errors.push('站内导航打开了新窗口'))
  page.on('console', (m) => {
    if (m.type() === 'error') errors.push(m.text())
  })
  const $ = (sel) => page.locator(sel)
  const click = (sel) => $(sel).first().click()
  const active = (id) =>
    page.waitForFunction((id) => document.querySelector('#nav .active')?.dataset.nav === id, id)
  async function checkLab(id) {
    await page.waitForFunction((id) => document.querySelector('section#lab')?.dataset.demo === id, id)
    await active('lab')
    // Playwright 点击会自动滚动。先在用户实际看到的位置检查导航栏与屏幕，避免掩盖遮挡。
    const problems = await page.evaluate(() => {
      const lab = document.querySelector('#lab')
      const header = document.querySelector('#global').getBoundingClientRect()
      const issues = []
      if (lab.previousElementSibling?.id !== 'stats' || getComputedStyle(lab).position === 'fixed')
        issues.push('交互体验未嵌入统计区下方')
      if (document.querySelector(':modal') || getComputedStyle(document.body).overflowY === 'hidden')
        issues.push('页面滚动被锁定')
      if (Math.abs(header.top) > 1) issues.push('导航栏未吸顶')
      for (const selector of ['.lab-bar [data-act="home"]', '#device .screen']) {
        const item = lab.querySelector(selector)
        const rect = item.getBoundingClientRect()
        const x = rect.left + rect.width / 2
        const y = rect.top + rect.height / 2
        if (y < header.bottom || !item.contains(document.elementFromPoint(x, y))) issues.push(selector)
      }
      return issues
    })
    assert.deepEqual(problems, [], id + ' @ ' + page.viewportSize().width)
  }
  const route = async (hash, selector) => {
    await page.evaluate((value) => (location.hash = value), hash)
    await page.waitForFunction((hash) => location.hash === '#' + hash, hash)
    await page.waitForSelector(selector)
  }
  await page.goto(site, { waitUntil: 'load' })
  await page.waitForSelector('#stage .iphone')
  await page.waitForSelector('section#lab[data-demo="RootListVC"] #device .screen')
  const start = await page.evaluate(() => performance.timeOrigin)
  const project = 'JobsSwiftBaseConfigDemo'
  assert((await page.title()).startsWith(project + ' · '))
  for (const sel of ['#global .brand', '#hero h1', 'footer .brand']) {
    assert.equal((await $(sel).textContent()).trim(), project)
  }
  const n = data('routes').groups.flatMap((g) => g.entries).length
  assert.equal(await $('#stats strong').first().innerText(), String(n))
  await click('.actions .primary')
  await checkLab('RootListVC')
  await click('#device [data-group="1"]')
  await click('#device [href="#lab/JobsCoreDataDemoVC"]')
  await click('#device [data-hot="0"]')
  await click('#device form button:last-child')
  await page.waitForSelector('.sample-table button')
  await click('#lab .lab-bar [data-act="home"]')
  await $('#route-search').fill('TimerDemoVC')
  await click('#route-results [href="#lab/TimerDemoVC"]')
  await click('#device [data-hot="0"]')
  await page.waitForSelector('#device output')
  await click('#nav [href="#pods"]')
  await active('pods')
  await $('#podquery').fill('JobsImageTools')
  await click('#podlist [href="#pods/JobsImageTools"]')
  await page.waitForSelector('#podinfo .badge')
  assert.equal(await $('#podinfo h3').innerText(), 'JobsImageTools')
  await click('#nav [href="#lab"]')
  await checkLab('TimerDemoVC')
  assert.equal(await $('#route-search').inputValue(), 'TimerDemoVC')
  assert(await $('#device output').isVisible(), '切换章节后应保留已启动的计时器')
  assert.equal(await $('#podquery').inputValue(), 'JobsImageTools')
  assert.equal(await $('#podinfo h3').innerText(), 'JobsImageTools')

  // 用真实滚动离开交互区，再点相同 hash，覆盖不会产生 hashchange 的路径。
  const labURL = page.url()
  assert.equal(new URL(labURL).hash, '#lab')
  await $('#library').evaluate((node) => node.scrollIntoView({ behavior: 'instant' }))
  await active('pods')
  assert.equal(page.url(), labURL)
  await click('#nav [href="#lab"]')
  await checkLab('TimerDemoVC')
  await page.evaluate(() => scrollTo(0, 0))
  await active('home')
  await $('#library').evaluate((node) => node.scrollIntoView({ behavior: 'instant' }))
  await active('pods')
  assert.equal(await $('#lab').getAttribute('data-demo'), 'TimerDemoVC')
  assert.equal(await $('#podinfo h3').innerText(), 'JobsImageTools')
  assert.equal(await page.evaluate(() => performance.timeOrigin), start, '站内切换不应重新加载文档')
  await route('pods/JobsCallKit', '#podlist [href="#pods/JobsCallKit"].active')
  assert.equal(await $('#podinfo .badge').innerText().then((t) => t.replace(/\s/g, '')), '100/100')
  assert(await $('#podinfo [href="#lab/JobsCallKitDemoVC"]').isVisible())
  await click('#podinfo [href="#lab/JobsCallKitDemoVC"]')
  await checkLab('JobsCallKitDemoVC')
  await click('[data-testid="jobs.callkit.expired"]')
  assert.match(await $('[data-testid="jobs.callkit.status"]').innerText(), /已过期/)
  await click('[data-testid="jobs.callkit.valid"]')
  for (const name of ['接听', '静音', '取消静音', '挂断']) {
    await $('#device').getByRole('button', { name, exact: true }).click()
  }
  assert.match(await $('[data-testid="jobs.callkit.status"]').innerText(), /已结束/)
  await route('pods/JobsImageTools', '#podlist [href="#pods/JobsImageTools"].active')
  await click('#podinfo [href="#graph/JobsImageTools"]')
  await click('[data-view="network"]')
  const graph = JSON.parse(readFileSync(new URL('Dependencies/graph.json', source)))
  assert.equal(await $('.graph-surface [data-from]').count(), graph.edges.length)
  await click('[data-graph="in"]')
  assert.notEqual(await $('.graph-tools output').textContent(), '100%')
  if (graph.resolved) {
    await click('[data-graph-mode="installed"]')
    await page.waitForSelector('.graph-shell[data-mode="installed"]')
    const node = JSON.parse(await $('.graph-data code').textContent())
    assert.equal(node.name, 'JobsImageTools')
    assert.equal(node.version, graph.resolved.versions[node.name])
    const edges = graph.resolved.edges
    assert.deepEqual(node.dependencies.sort(), edges.filter(([a]) => a === node.name).map(([, b]) => b).sort())
    assert.deepEqual(node.dependents.sort(), edges.filter(([, b]) => b === node.name).map(([a]) => a).sort())
    await click('[data-view="network"]')
    assert.equal(await $('.graph-surface [data-from]').count(), edges.length)
    assert.equal(await $('.graph-download').getAttribute('href'), './Dependencies/graph.json')
    await click('[data-graph-mode="declared"]')
    await page.waitForSelector('.graph-shell[data-mode="declared"]')
  }
  await route('workflow/full', '.tabs a[aria-selected=true][href="#workflow/full"]')
  await page.waitForSelector('.chart .viewport svg')
  await click('.tabs [href="#workflow/quick"]')
  await page.waitForSelector('.tabs [aria-selected=true][href="#workflow/quick"]')
  await page.waitForSelector('.chart .viewport svg')
  await click('.chart [data-act="full"]')
  await click('#large [data-act="plus"]')
  await click('#large [data-act="full"]')
  await route('scripts', '#scriptquery')
  await $('#scriptquery').fill('Flutter')
  assert((await $('.record:visible').count()) > 0)
  await click('[data-pick=theme]')
  await click('#theme [value=night]')
  await click('[data-pick=language]')
  await click('#language [value=en]')
  await page.reload()
  await page.waitForSelector('#scriptquery')
  assert.equal(await $('html').getAttribute('data-theme'), 'night')
  assert.equal(await $('html').getAttribute('lang'), 'en')
  for (const lang of ['en', 'zh-Hans']) {
    await click('[data-pick=language]')
    await click('#language [value="' + lang + '"]')
    const { chapters } = data(lang === 'en' ? 'engineering.en' : 'engineering')
    for (const c of chapters.filter((c) => c.sections.some((s) => s.diagram))) {
      await route(c.id, '.chart')
      await page.waitForFunction(
        (title) => document.querySelector('.topic h3')?.textContent === title,
        c.sections[0].title,
      )
      const target = c.id === 'workflow' ? 1 : c.sections.filter((s) => s.diagram).length
      await page.waitForFunction(
        (total) => document.querySelectorAll('.chart .viewport svg').length === total,
        target,
      )
    }
  }
  await click('#nav [href="#home"]')
  await active('home')
  const before = page.url()
  const lower = await $('#lab').getAttribute('data-demo')
  const stage = async (id) => {
    await page.waitForSelector('#stage[data-demo="' + id + '"] .screen')
    assert.equal(page.url(), before, '顶部手机不应改写地址')
    assert.equal(await page.evaluate(() => scrollY), 0, '顶部手机不应滚动正文')
    assert.equal(await $('#lab').getAttribute('data-demo'), lower, '下方的示例不得被替换')
  }
  await click('#stage [data-group="2"]')
  await stage('RootListVC')
  assert.equal(await $('#stage [data-group="2"]').getAttribute('aria-expanded'), 'true')
  await click('#stage [href="#lab/JobsMediaGridMenuVC"]')
  await stage('JobsMediaGridMenuVC')
  await click('#stage [data-hot="0"]')
  await stage('JobsMediaGridDemoVC')
  await click('#stage .ios-back')
  await stage('JobsMediaGridMenuVC')
  await click('#stage .ios-back')
  await stage('RootListVC')
  await click('#stage [data-group="1"]')
  await click('#stage [href="#lab/JobsCoreDataDemoVC"]')
  await stage('JobsCoreDataDemoVC')
  await click('#stage [data-hot="0"]')
  await click('#stage form button:last-child')
  await page.waitForSelector('#stage .sample-table button')
  await click('#stage .ios-back')
  await stage('RootListVC')
  for (const width of [320, 360, 390, 768, 1100, 1440]) {
    await page.setViewportSize({ width, height: 815 })
    for (const hash of ['home', 'pods', 'graph', 'architecture', 'scripts', 'review', 'lab/TimerDemoVC']) {
      await route(hash, hash.startsWith('lab') ? '#device .shot' : '#article h2')
      if (hash.startsWith('lab/')) await checkLab('TimerDemoVC')
      else await active(['home', 'pods', 'graph', 'review'].includes(hash) ? hash : 'docs')
      assert.equal(await $('section#lab #device .screen').count(), 1, width + ' ' + hash)
      if (hash === 'home') {
        assert(
          await page.evaluate(() => {
            const title = document.querySelector('#hero h1')
            const brand = document.querySelector('#global .brand')
            const controls = document.querySelector('#settings').getBoundingClientRect()
            const logo = brand.getBoundingClientRect()
            const singleLine = (element) =>
              element.getBoundingClientRect().height <= parseFloat(getComputedStyle(element).lineHeight) + 1
            return (
              singleLine(title) &&
              singleLine(brand.querySelector('span')) &&
              singleLine(document.querySelector('footer .brand span')) &&
              title.getBoundingClientRect().right <= innerWidth &&
              title.scrollWidth <= title.clientWidth + 1 &&
              logo.right <= controls.left &&
              Math.abs(logo.top + logo.height / 2 - controls.top - controls.height / 2) < 1 &&
              brand.scrollWidth <= brand.clientWidth + 1
            )
          }),
          width + ' project name',
        )
      }
      assert(
        await page.evaluate(() => document.documentElement.scrollWidth <= innerWidth + 1),
        width + ' ' + hash,
      )
    }
  }
  assert.deepEqual(errors, [])
  await page.close()
  await verifyHomeGestures(browser, site)
  console.log(
    'Chrome passed:',
    n,
    'demos, Pods, graph, workflows, scripts, language, theme and responsive layout',
  )
} finally {
  if (errors.length) console.error(errors)
  await browser.close()
}
