import { pathToFileURL } from 'node:url'
import { resolve } from 'node:path'
import { chromium } from 'playwright-core'
import { readFileSync } from 'node:fs'
import assert from 'node:assert/strict'
const source = new URL('../', import.meta.url)
const data = (name) => JSON.parse(readFileSync(new URL('Data/' + name + '.json', source)))
const { screens } = data('screens')
const demos = data('routes').groups.flatMap((group) => group.entries)
const ids = new Set([...demos, ...screens].map((e) => e.id))
const errors = [],
  readOnly = [],
  models = [],
  inspect = []
const browser = await chromium.launch({ channel: 'chrome', headless: true })
try {
  const page = await browser.newPage({ locale: 'zh-CN', viewport: { width: 1360, height: 850 } })
  page.on('pageerror', (e) => errors.push(e.message))
  page.on('console', (m) => {
    if (m.type() === 'error') errors.push(m.text())
  })
  const destination = process.argv[2]
  const url = destination?.startsWith('https://') ? destination :
    destination ? pathToFileURL(resolve(destination, 'index.html')).href : new URL('Dist/index.html', source).href
  await page.goto(url + '#lab')
  for (const id of ids) {
    await page.evaluate((id) => (location.hash = 'lab/' + id), id)
    await page.waitForFunction(
      (id) =>
        document.querySelector('#route-results .active')?.hash === '#lab/' + id &&
        document.querySelector('#device .iphone'),
      id,
      { timeout: 5000 },
    )
    const mode = await page.locator('.mode').innerText()
    if (mode.includes('只读')) readOnly.push(id)
    if (mode.includes('模拟') && !mode.includes('实屏')) models.push(id)
    const controls = page.locator(
      '#device .screen :is(a,button:not(.ios-back),input,textarea,canvas,[role=button],select)',
    )
    if (!(await controls.count())) inspect.push(id)
    const image = page.locator('#device .shot')
    if (await image.count()) await image.evaluate((img) => img.decode())
    assert((await page.locator('#device .screen').count()) === 1, id)
    if (id !== 'RootListVC') assert((await page.locator('#device .ios-back').count()) === 1, id)
  }
  await page.locator('[data-act="close"]').click()
  console.log({ routes: ids.size, registered: demos.length, readOnly, models, inspect, errors })
  assert.deepEqual(errors, [])
  assert.deepEqual(readOnly, [])
  assert.deepEqual(inspect, [])
} finally {
  await browser.close()
}
