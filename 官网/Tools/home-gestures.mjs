// node Tools/home-gestures.mjs [构建目录或 https://站点地址]，默认使用官网根入口。
import assert from 'node:assert/strict'
import { readFileSync } from 'node:fs'
import { join, resolve } from 'node:path'
import { pathToFileURL } from 'node:url'
import { chromium } from 'playwright-core'

const { groups } = JSON.parse(readFileSync(new URL('../Data/routes.json', import.meta.url)))
const targets = groups.flatMap((g) => g.entries.map((e) => '#lab/' + e.id))

// CSS3D 的屏幕是一个透视四边形。用浏览器实际渲染的四角求投影，独立于站点的逆变换实现。
function projection({ border, width, height }) {
  const [x0, y0, x1, y1, x2, y2, x3, y3] = border
  const a = x1 - x2,
    b = x3 - x2,
    c = x0 - x1 + x2 - x3
  const d = y1 - y2,
    e = y3 - y2,
    f = y0 - y1 + y2 - y3
  const det = a * e - b * d
  assert(Math.abs(det) > 1, '屏幕投影面积过小')
  const g = (c * e - b * f) / det,
    h = (a * f - c * d) / det
  return (x = width / 2, y = height / 2) => {
    const u = x / width,
      v = y / height
    const map = (p, q, r) => (p * (1 - u - v) + q * (1 + g) * u + r * (1 + h) * v) / (1 + g * u + h * v)
    return { x: map(x0, x1, x3), y: map(y0, y1, y3) }
  }
}

async function verify(browser, site, root, touch) {
  const label = root + (touch ? ' touch' : ' mouse')
  const stage = root === '#stage'
  const page = await browser.newPage({
    locale: 'zh-CN',
    viewport: touch ? { width: 390, height: 900 } : { width: 1360, height: 900 },
    isMobile: touch,
    hasTouch: touch,
  })
  const errors = []
  await page.addInitScript(() => {
    const events = (window.gestureTrace = [])
    for (const type of ['pointerdown', 'pointerup', 'pointercancel', 'lostpointercapture', 'click']) {
      document.addEventListener(
        type,
        (event) => {
          // 触摸抬起即切屏，原控件被移除时 lostpointercapture 会发到 document。
          const target = event.target.closest?.('button, a') ?? event.target
          events.push([
            Math.round(event.timeStamp),
            type,
            event.pointerType,
            event.pointerId,
            target.className?.toString() ?? target.nodeName,
            event.clientX,
            event.clientY,
          ])
          if (events.length > 12) events.shift()
        },
        true,
      )
    }
  })
  page.on('pageerror', (error) => errors.push(error.message))
  page.setDefaultTimeout(15000)
  const cdp = await page.context().newCDPSession(page)
  const el = (selector) => page.locator(root + ' ' + selector)
  const clock = el('button.ios-clock')
  const screen = el('.screen')
  const menu = el('[data-act="drawer"]')
  const pose = () => el('.iphone').evaluate((phone) => phone.style.transform)
  const peer = page.locator(stage ? '#device' : '#stage')
  const peerClock = peer.locator('button.ios-clock')
  const pageState = () =>
    page.evaluate(() => ({
      url: location.href,
      scrollY,
      lab: document.querySelector('#lab').dataset.demo,
    }))
  let anchor
  const frame = () =>
    page.evaluate(() => new Promise((done) => requestAnimationFrame(() => requestAnimationFrame(done))))
  async function stationary() {
    if (!stage) return
    await frame()
    assert.deepEqual(await pageState(), anchor, label + ' 顶部操作不应跳转、滚动或切换下方示例')
  }
  async function click(locator) {
    if (touch) await locator.tap()
    else await locator.click()
    await stationary()
  }
  async function settled() {
    await frame()
    await el('.screen:not([data-animating])').waitFor()
  }
  async function plane(selector) {
    const { root: doc } = await cdp.send('DOM.getDocument', { depth: 0 })
    const { nodeId } = await cdp.send('DOM.querySelector', {
      nodeId: doc.nodeId,
      selector: root + ' ' + selector,
    })
    assert(nodeId, label + ' 未找到 ' + selector)
    const { model } = await cdp.send('DOM.getBoxModel', { nodeId })
    return projection(model)
  }
  async function pointer(type, point) {
    if (touch) {
      await cdp.send('Input.dispatchTouchEvent', {
        type: 'touch' + type,
        touchPoints: point ? [{ x: point.x, y: point.y, id: 1 }] : [],
      })
    } else if (type === 'Start') {
      await page.mouse.move(point.x, point.y)
      await page.mouse.down()
    } else if (type === 'Move') await page.mouse.move(point.x, point.y)
    else await page.mouse.up()
  }
  async function drag(from, to, onMove) {
    await pointer('Start', from)
    try {
      for (let i = 1; i <= 10; i++) {
        await pointer('Move', {
          x: from.x + ((to.x - from.x) * i) / 10,
          y: from.y + ((to.y - from.y) * i) / 10,
        })
      }
      await frame()
      if (onMove) await onMove()
    } finally {
      await pointer('End')
    }
  }
  async function drawer(open) {
    await page.waitForFunction(
      ({ root, open }) => {
        const button = document.querySelector(root + ' [data-act="drawer"]')
        return button?.getAttribute('aria-expanded') === String(open)
      },
      { root, open },
    )
    await settled()
    await el('.ios-drawer').waitFor({ state: open ? 'visible' : 'hidden' })
    await el('.drawer-shade').waitFor({ state: open ? 'visible' : 'hidden' })
  }
  async function route(id) {
    if (stage) {
      await page.locator(`#stage[data-demo="${id}"]`).waitFor()
      await stationary()
    } else {
      await page.waitForFunction(
        (id) => location.hash === '#lab/' + id && document.querySelector('section#lab')?.dataset.demo === id,
        id,
      )
    }
    await el('.ios-back').waitFor()
  }
  async function back() {
    await click(el('.ios-back'))
    await page.locator(root + '[data-demo="RootListVC"] .ios-surface .ios-list').waitFor()
    await settled()
    if (!stage) assert.equal(new URL(page.url()).hash, '#lab/RootListVC')
  }
  async function home() {
    if (stage) await back()
    else {
      await click(page.locator('#lab .lab-bar [data-act="home"]'))
      await page.waitForSelector('section#lab[data-demo="RootListVC"]')
      await screen.scrollIntoViewIfNeeded()
    }
    await clock.waitFor()
    await settled()
  }
  async function directory() {
    const more = el('[data-act="more"]')
    const fold = el('[data-act="expand"]')
    const open = el('.ios-group [aria-expanded="true"]')
    const links = el('.ios-list a')
    const input = el('.ios-search input')
    const list = el('.ios-list')
    const offset = () => list.evaluate((node) => node.scrollTop)
    async function toggle(expand) {
      await click(more)
      assert.equal(await fold.textContent(), expand ? '全部展开' : '全部收缩')
      // 必须经过真实命中测试。旧版的 elementFromPoint 正确，鼠标却穿透到了列表。
      await click(fold)
      assert.equal(await peer.locator('.ios-list a').count(), 0, label + ' 展开状态应相互独立')
      assert.equal(await el('.ios-pop').count(), 0)
      assert.equal(await open.count(), expand ? groups.length : 0)
      assert.deepEqual(await links.evaluateAll((nodes) => nodes.map((a) => a.hash)), expand ? targets : [])
    }
    await toggle(true)
    await toggle(false)
    await click(more)
    await click(more)
    assert.equal(await el('.ios-pop').count(), 0)
    await click(more)
    await page.keyboard.press('Escape')
    assert.equal(await el('.ios-pop').count(), 0)
    await click(more)
    await click(el('[data-group="4"]'))
    assert.equal(await el('.ios-pop').count(), 0)
    assert.equal(await open.count(), 0)
    await click(el('[data-group="1"]'))
    assert.equal(await open.count(), 1)
    await toggle(false)
    await click(el('[data-group="1"]'))
    await list.evaluate((node) => (node.scrollTop = 80))
    await click(more)
    await click(el('[data-act="find"]'))
    assert(await input.isVisible())
    assert(!(await clock.isVisible()))
    await input.fill('  Label  ')
    assert.equal(await el('[data-group="5"]').getAttribute('aria-expanded'), 'true')
    if (stage) await page.keyboard.press('Tab')
    else await click(page.locator('#route-search'))
    assert(await peer.locator('.ios-search').isHidden(), label + ' 搜索应相互独立')
    assert.equal(await input.inputValue(), '  Label  ')
    await input.fill('第三方数据库')
    assert.equal(await links.count(), 4)
    await input.fill('jobsCoredatademovc')
    assert.equal(await links.count(), 1)
    await click(links)
    await route('JobsCoreDataDemoVC')
    await back()
    assert.equal(await input.inputValue(), 'jobsCoredatademovc')
    await click(el('[data-act="cancel-search"]'))
    assert.equal(await offset(), 80)
    assert.equal(await open.getAttribute('data-group'), '1')
    assert(await clock.isVisible())

    const settings = async () => {
      await click(more)
      await click(el('.ios-pop a'))
      await route('RootListSettingsVC')
    }
    const collapse = el('[role="switch"][aria-label="返回首页时收缩分组"]')
    await settings()
    await back()
    assert.equal(await open.count(), 1)
    assert.equal(await offset(), 80)
    await settings()
    await click(collapse)
    await back()
    await click(links.first())
    await route(groups[1].entries[0].id)
    await back()
    assert.equal(await open.count(), 1)
    assert.equal(await offset(), 80)
    await settings()
    assert.equal(await collapse.getAttribute('aria-checked'), 'false')
    await click(collapse)
    await click(el('[data-pref="returnToTop"]'))
    await back()
    await click(links.first())
    await route(groups[1].entries[0].id)
    await back()
    assert.equal(await open.count(), 0)
    assert.equal(await offset(), 80)
    await settings()
    assert.equal(await el('[data-pref="returnToTop"]').textContent(), '返回：保持原样')
    await click(el('[data-pref="returnToTop"]'))
    await back()
    await click(el('[data-group="1"]'))
    await click(links.first())
    await route(groups[1].entries[0].id)
    await back()
    assert.equal(await open.count(), 0)
    assert.equal(await offset(), 0)
  }
  async function moveClock(side, x, y, endX, endY) {
    const point = await plane('.screen')
    const before = await pose()
    const url = page.url()
    async function near(expected, state) {
      const actual = (await plane('.ios-clock'))()
      const error = Math.hypot(actual.x - expected.x, actual.y - expected.y)
      assert(error <= 3.5, label + ' ' + side + ' ' + state + ' 偏差 ' + error.toFixed(1) + 'px')
    }
    await drag((await plane('.ios-clock'))(), point(x, y), () => near(point(x, y), '拖动'))
    await settled()
    await stationary()
    assert.equal(page.url(), url, label + ' 拖动浮钟不应跳转')
    assert.equal(await pose(), before, label + ' 拖动浮钟不应旋转手机')
    await near(point(endX, endY), '吸附')
    const position = (node) => node.evaluate((el) => getComputedStyle(el).transform)
    assert.equal(await position(peerClock), await position(clock), label + ' 浮钟吸附位置未同步')
  }
  try {
    console.log('检查', label)
    await page.goto(new URL(root === '#device' ? '#lab' : '#home', site).href)
    await clock.waitFor()
    await screen.scrollIntoViewIfNeeded()
    await settled()
    anchor = await pageState()
    assert.equal(await page.locator(root).getAttribute('data-demo'), 'RootListVC')

    await directory()
    const initial = await pose()
    await click(menu)
    await drawer(true)
    const shade = (await plane('.screen'))(302, 437)
    assert(
      await page.evaluate(({ x, y }) => !!document.elementFromPoint(x, y)?.closest('.drawer-shade'), shade),
      label + ' 抽屉蒙层',
    )
    if (touch) await page.touchscreen.tap(shade.x, shade.y)
    else await page.mouse.click(shade.x, shade.y)
    await drawer(false)
    await drag((await plane('.drawer-edge'))(), (await plane('.screen'))(183, 437))
    await drawer(true)
    const display = await plane('.screen')
    await drag(display(164, 560), display(33, 560))
    await drawer(false)
    await click(menu)
    await drawer(true)
    assert.equal(await pose(), initial, label + ' 操作抽屉不应旋转手机')
    await click(el('.ios-drawer a[href="#lab/RootListSettingsVC"]'))
    await route('RootListSettingsVC')
    await home()

    await moveClock('左', 111, 430, 57, 430)
    const front = await pose()
    await page.locator(root).evaluate((node) => node.focus({ preventScroll: true }))
    for (let i = 0; i < 5; i++) await page.keyboard.press('ArrowRight')
    await frame()
    assert.notEqual(await pose(), front, label + ' 方向键未旋转')
    for (const count of [targets.length, 0]) {
      await click(el('[data-act="more"]'))
      await click(el('[data-act="expand"]'))
      assert.equal(await el('.ios-list a').count(), count, label + ' 旋转后菜单操作')
    }
    await moveClock('右', 292, 456, 345, 456)
    await moveClock('上', 201, 145, 201, 87)
    await moveClock('下', 201, 751, 201, 808)
    await click(clock)
    await route('RootWorldClockVC')
    await home()

    // 450 ms 是应用的长按阈值。保持按下时仍显示，抬起后才隐藏。
    await pointer('Start', (await plane('.ios-clock'))())
    const start = await page.evaluate(() => performance.now())
    await page.waitForFunction((start) => performance.now() - start >= 500, start)
    assert(await clock.isVisible(), label + ' 长按松手前浮钟不应消失')
    await pointer('End')
    await clock.waitFor({ state: 'hidden' })
    assert(await peerClock.isHidden(), label + ' 长按隐藏应同步至另一部手机')
    await click(menu)
    await drawer(true)
    await click(el('.ios-drawer a[href="#lab/RootListSettingsVC"]'))
    await route('RootListSettingsVC')
    await click(el('[data-pref="clock"]'))
    await home()
    assert(await clock.isVisible(), label + ' 设置未恢复浮钟')
    assert(await peerClock.isVisible(), label + ' 恢复浮钟应同步至另一部手机')
    if (stage) {
      // 在下方已打开同一路由时，手动滚回顶部再操作，不能触发文档的同锚点重定位。
      await page.evaluate(() => (location.hash = '#lab/RootListSettingsVC'))
      await page.waitForSelector('#lab[data-demo="RootListSettingsVC"] #device .ios-back')
      await screen.evaluate((node) => node.scrollIntoView({ block: 'center' }))
      await settled()
      anchor = await pageState()
      await click(el('[data-act="more"]'))
      await click(el('.ios-pop a'))
      await route('RootListSettingsVC')
      await back()
    }
    assert.deepEqual(errors, [])
    console.log('通过', label)
  } catch (error) {
    const trace = await page
      .evaluate(
        (root) => ({
          hash: location.hash,
          demo: document.querySelector(root)?.dataset.demo,
          lab: document.querySelector('#lab')?.dataset.demo,
          scrollY,
          clock: document
            .querySelector(root + ' .ios-clock')
            ?.getBoundingClientRect()
            .toJSON(),
          events: window.gestureTrace,
        }),
        root,
      )
      .catch(() => null)
    console.error(label, JSON.stringify(trace), errors)
    throw error
  } finally {
    await page.close()
  }
}

export async function verifyHomeGestures(browser, site) {
  for (const touch of [false, true]) {
    for (const root of ['#stage', '#device']) await verify(browser, site, root, touch)
  }
}

if (import.meta.main) {
  const dest = process.argv[2]
  const site = !dest
    ? new URL('../index.html', import.meta.url)
    : dest.startsWith('https://')
      ? new URL(dest)
      : pathToFileURL(join(resolve(dest), 'index.html'))
  const browser = await chromium.launch({ channel: 'chrome', headless: true })

  try {
    await verifyHomeGestures(browser, site)
  } finally {
    await browser.close()
  }
}
