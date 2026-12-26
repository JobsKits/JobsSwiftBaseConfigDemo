// Local, opt-in captures of the project's existing simulator build.
// node Tools/screens.mjs capture RootListVC TimerDemoVC
// Review the temporary PNGs before importing only the approved screens.
// node Tools/screens.mjs import /path/to/reviewed/PNGs RootListVC TimerDemoVC
import { execFileSync } from 'node:child_process'
import {
  readFileSync,
  existsSync,
  readdirSync,
  realpathSync,
  mkdirSync,
  mkdtempSync,
  rmSync,
  renameSync,
} from 'node:fs'
import { fileURLToPath } from 'node:url'
import { join, resolve } from 'node:path'
import { tmpdir } from 'node:os'
import { createHash } from 'node:crypto'
import assert from 'node:assert/strict'

const site = fileURLToPath(new URL('../', import.meta.url))
const metadata = JSON.parse(readFileSync(join(site, 'Data/screens.json'), 'utf8'))
const { width, height, screens } = metadata
const known = new Map(screens.map((s) => [s.id, s]))
const media = join(site, 'Media/Screens')
const [command = 'check', ...args] = process.argv.slice(2)
const run = (bin, argv, options = {}) =>
  execFileSync(bin, argv, {
    encoding: 'utf8',
    timeout: 120000,
    stdio: ['ignore', 'pipe', 'pipe'],
    ...options,
  }).trim()
const digest = (file) => createHash('sha256').update(readFileSync(file)).digest('hex')

function check() {
  assert.equal(known.size, screens.length, '重复的页面标识')
  for (const { id, image, links } of screens) {
    assert.match(id, /^[A-Za-z0-9_]+$/)
    assert.equal(image, 'Media/Screens/' + id + '.webp')
    const data = readFileSync(join(site, image))
    assert.equal(data.toString('ascii', 8, 12), 'WEBP', id)
    assert.equal(data.toString('ascii', 12, 16), 'VP8 ', id)
    assert.equal(data.readUInt16LE(26) & 16383, width, id)
    assert.equal(data.readUInt16LE(28) & 16383, height, id)
    for (const { x, y, w, h, action, id: target, label } of links) {
      assert.ok(label && action && w > 0 && h > 0 && x >= 0 && y >= 0 && x + w <= 1 && y + h <= 1, id)
      if (action === 'open') assert.ok(known.has(target), target)
    }
  }
  const files = readdirSync(media)
    .filter((f) => !f.startsWith('.'))
    .sort()
  assert.deepEqual(files, Array.from(known.keys(), (id) => id + '.webp').sort())
  console.log(
    screens.length + ' 张实屏，' + screens.flatMap((s) => s.links).length + ' 个热区，尺寸和跳转校验通过',
  )
}

function selection(ids) {
  assert.ok(ids.length, '请显式指定 screens.json 中的一个或多个页面 ID')
  for (const id of ids) assert.ok(known.has(id), '未登记页面 ' + id)
  return [...new Set(ids)]
}

function capture(ids) {
  const archive = join(site, '../build/模拟器.ipa')
  assert.ok(existsSync(archive), '请先用工程已有打包流程生成 build/模拟器.ipa')
  const tmp = realpathSync(mkdtempSync(join(tmpdir(), 'JobsSwift-Screens-')))
  const devices = join(tmp, 'Devices'),
    output = join(tmp, 'Review')
  const app = join(tmp, 'Payload/JobsSwiftBaseConfigDemo.app')
  mkdirSync(devices)
  mkdirSync(output)
  const sim = (...argv) => run('xcrun', ['simctl', '--set', devices, ...argv])
  let device
  try {
    run('ditto', ['-x', '-k', archive, tmp])
    const bundle = run('plutil', ['-extract', 'CFBundleIdentifier', 'raw', join(app, 'Info.plist')])
    assert.equal(bundle, 'com.jobs.JobsSwiftBaseConfigDemo.JobsSwiftBaseConfigDemo')
    const runtime = process.env.JOBS_IOS_RUNTIME || 'com.apple.CoreSimulator.SimRuntime.iOS-27-3'
    assert.match(runtime, /^com\.apple\.CoreSimulator\.SimRuntime\.iOS-[0-9-]+$/)
    device = sim('create', 'JobsSwiftPreview', 'com.apple.CoreSimulator.SimDeviceType.iPhone-17-Pro', runtime)
    assert.match(device, /^[A-Fa-f0-9-]{36}$/)
    sim('boot', device)
    sim('bootstatus', device, '-b')
    sim('install', device, app)
    const installed = sim('get_app_container', device, bundle, 'app')
    for (const name of ['JobsSwiftBaseConfigDemo', 'JobsSwiftBaseConfigDemo.debug.dylib']) {
      assert.equal(digest(join(installed, name)), digest(join(app, name)), name)
    }
    sim(
      'status_bar',
      device,
      'override',
      '--time',
      '9:41',
      '--dataNetwork',
      'wifi',
      '--cellularMode',
      'active',
      '--cellularBars',
      '4',
      '--batteryLevel',
      '100',
    )
    sim('privacy', device, 'revoke', 'microphone', bundle)
    for (const id of ids) {
      run(
        'xcrun',
        [
          'simctl',
          '--set',
          devices,
          'launch',
          '--terminate-running-process',
          device,
          bundle,
          '--jobs-coverage-route',
          id,
          '-AppleLanguages',
          '(zh-Hans)',
          '-AppleLocale',
          'zh_CN',
        ],
        { env: { ...process.env, SIMCTL_CHILD_JOBS_HOSTED_TESTS: '1' } },
      )
      run('sleep', ['3'])
      sim('io', device, 'screenshot', join(output, id + '.png'))
      console.log(id)
    }
    console.log('待人工核对的 PNG 位于 ' + output)
    console.log('逐页排除白屏、权限框、个人信息、设备路径与调试信息。只将审核通过的 ID 传给 import。')
  } finally {
    if (device) {
      try {
        sim('shutdown', device)
      } catch {}
      sim('delete', device)
    }
    // Only remove the extracted build from the fresh directory owned by this run.
    rmSync(join(tmp, 'Payload'), { recursive: true, force: true })
  }
}

function publish(dir, ids) {
  const stage = mkdtempSync(join(media, '.review-'))
  try {
    for (const id of ids) {
      const png = join(dir, id + '.png')
      const data = readFileSync(png)
      assert.equal(data.toString('ascii', 1, 4), 'PNG')
      assert.equal(data.readUInt32BE(16), width, id)
      assert.equal(data.readUInt32BE(20), height, id)
      run('cwebp', ['-quiet', '-q', '90', '-m', '4', '-sharp_yuv', png, '-o', join(stage, id + '.webp')])
    }
    for (const id of ids) renameSync(join(stage, id + '.webp'), join(media, id + '.webp'))
    check()
    console.log('已替换选定实屏。请同步核对 Data/screens.json 的来源、日期和热区。')
  } finally {
    rmSync(stage, { recursive: true, force: true })
  }
}

if (command === 'check') check()
else if (command === 'capture') capture(selection(args))
else if (command === 'import' && args.length > 1) publish(resolve(args[0]), selection(args.slice(1)))
else throw new Error('用法：screens.mjs check | capture ID ... | import <已审核 PNG 目录> ID ...')
