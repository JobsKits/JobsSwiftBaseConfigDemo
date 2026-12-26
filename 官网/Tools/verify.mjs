import { chromium } from 'playwright-core'
import { verifyHomeGestures } from './home-gestures.mjs'
import assert from 'node:assert/strict'
import { pathToFileURL, fileURLToPath } from 'node:url'
import { join, resolve } from 'node:path'
import { readFileSync } from 'node:fs'
const source = new URL('../', import.meta.url)
const data = (name) => JSON.parse(readFileSync(new URL('Data/' + name + '.json', source)))
const dest = process.argv[2] || fileURLToPath(new URL('Dist/', source))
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
  page.on('console', (m) => {
    if (m.type() === 'error') errors.push(m.text())
  })
  const $ = (sel) => page.locator(sel)
  const click = (sel) => $(sel).first().click()
  const route = async (hash, selector) => {
    await page.evaluate((value) => (location.hash = value), hash)
    await page.waitForFunction((hash) => location.hash === '#' + hash, hash)
    await page.waitForSelector(selector)
  }
  await page.goto(site, { waitUntil: 'load' })
  await page.waitForSelector('#stage .iphone')
  const project = 'JobsSwiftBaseConfigDemo'
  assert((await page.title()).startsWith(project + ' · '))
  for (const sel of ['#global .brand', '#hero h1', 'footer .brand']) {
    assert.equal((await $(sel).textContent()).trim(), project)
  }
  const n = data('routes').groups.flatMap((g) => g.entries).length
  assert.equal(await $('#stats strong').first().innerText(), String(n))
  await click('.actions .primary')
  await click('#device [data-group="1"]')
  await click('#device [href="#lab/JobsCoreDataDemoVC"]')
  await click('#device [data-hot="0"]')
  await click('#device form button:last-child')
  await page.waitForSelector('.sample-table button')
  await click('[data-act="home"]')
  await $('#route-search').fill('TimerDemoVC')
  await click('#route-results [href="#lab/TimerDemoVC"]')
  await click('#device [data-hot="0"]')
  await page.waitForSelector('#device output')
  await click('[data-act="close"]')
  await click('#nav [href="#pods"]')
  await $('#podquery').fill('JobsImageTools')
  await click('#podlist [href="#pods/JobsImageTools"]')
  await page.waitForSelector('#podinfo .badge')
  assert.equal(await $('#podinfo h3').innerText(), 'JobsImageTools')
  await click('#podinfo [href="#graph/JobsImageTools"]')
  await click('[data-view="network"]')
  const graph = data('pods').graph
  assert.equal(await $('.graph-surface [data-from]').count(), graph.edges.length)
  await click('[data-graph="in"]')
  assert.notEqual(await $('.graph-tools output').textContent(), '100%')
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
  for (const width of [320, 360, 390, 768, 1100, 1440]) {
    await page.setViewportSize({ width, height: 815 })
    for (const hash of ['home', 'pods', 'graph', 'architecture', 'scripts', 'review', 'lab/TimerDemoVC']) {
      await route(hash, hash.startsWith('lab') ? '#device .shot' : '#article h2')
      await page.waitForFunction(
        (h) =>
          h.startsWith('lab') ? document.querySelector('#lab').open : !document.querySelector('#lab').open,
        hash,
      )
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
