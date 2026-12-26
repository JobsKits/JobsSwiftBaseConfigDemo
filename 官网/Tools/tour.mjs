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
  page.on('popup', () => errors.push('示例打开了新窗口'))
  page.on('console', (m) => {
    if (m.type() === 'error') errors.push(m.text())
  })
  const destination = process.argv[2]
  const url = destination?.startsWith('https://') ? destination :
    destination ? pathToFileURL(resolve(destination, 'index.html')).href : new URL('index.html', source).href
  await page.goto(new URL('#lab', url).href)
  await page.waitForSelector('section#lab[data-demo="RootListVC"] #device .screen')
  const start = await page.evaluate(() => performance.timeOrigin)
  for (const id of ids) {
    await page.evaluate((id) => (location.hash = 'lab/' + id), id)
    await page.waitForFunction(
      (id) =>
        document.querySelector('section#lab')?.dataset.demo === id &&
        document.querySelector('#route-results .active')?.hash === '#lab/' + id &&
        document.querySelector('#device .iphone'),
      id,
      { timeout: 5000 },
    )
    assert.equal(await page.locator(':modal').count(), 0, id + ' 不应占用模态层')
    const mode = await page.locator('#experience .mode').innerText()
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
  await page.locator('#nav [href="#home"]').click()
  await page.waitForFunction(() => location.hash === '#home' && scrollY <= 1)
  // Exercise every registered item through the actual on-phone menu and return control.
  for (const [i, group] of data('routes').groups.entries()) {
    for (const { id } of group.entries) {
      const active = await page.evaluate(({ i, id }) => {
        const phone = document.querySelector('#stage')
        const section = phone.querySelector('[data-group="' + i + '"]')
        if (section.getAttribute('aria-expanded') !== 'true') section.click()
        phone.querySelector('[href="#lab/' + id + '"]').click()
        return phone.dataset.demo
      }, { i, id })
      assert.equal(active, id)
      const shot = page.locator('#stage .shot')
      if (await shot.count()) await shot.evaluate((img) => img.decode())
      await page.locator('#stage .ios-back').evaluate((button) => button.click())
      assert(await page.evaluate(() => location.hash === '#home' && scrollY <= 1 &&
        document.querySelector('#stage').dataset.demo === 'RootListVC'), id)
    }
  }
  assert.equal(await page.evaluate(() => performance.timeOrigin), start, '遍历示例不应重新加载文档')
  assert.equal(await page.locator('section#lab #device .screen').count(), 1)
  console.log({ routes: ids.size, registered: demos.length, readOnly, models, inspect, errors })
  assert.deepEqual(errors, [])
  assert.deepEqual(readOnly, [])
  assert.deepEqual(inspect, [])
} finally {
  await browser.close()
}
