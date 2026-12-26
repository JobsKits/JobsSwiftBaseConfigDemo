// The registered Home list is authoritative. Coverage also contains support controllers.
import { execFileSync } from 'node:child_process'
import { readFileSync, writeFileSync } from 'node:fs'
import assert from 'node:assert/strict'

const root = new URL('../../', import.meta.url)
const git = (...args) => execFileSync('git', args, { cwd: root, encoding: 'utf8', maxBuffer: 12e6 })
const path =
  'JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Demo@功能列表根目录/Demo@功能列表根目录.swift'
const rev = process.argv.includes('--index') ? git('write-tree').trim() : 'HEAD'
const swift = git('ls-tree', '-r', '--name-only', '-z', rev, '--', 'JobsSwiftBaseConfigDemo')
  .split('\0')
  .filter((file) => file.endsWith('.swift'))
const raw = execFileSync('git', ['cat-file', '--batch'], {
  cwd: root,
  input: swift.map((file) => rev + ':' + file).join('\n') + '\n',
  maxBuffer: 64e6,
})
const sources = new Map()
let offset = 0
for (const file of swift) {
  const end = raw.indexOf(10, offset)
  const [, kind, length] = raw.toString('ascii', offset, end).split(' ')
  assert.equal(kind, 'blob', file)
  sources.set(file, raw.toString('utf8', end + 1, end + 1 + Number(length)))
  offset = end + 2 + Number(length)
}
const read = (file) => sources.get(file)
const src = read(path).replace(/^\s*\/\/.*$/gm, '')
const extract = (str) =>
  [...str.matchAll(/\("(.+?)"(?:\.tr)?,\s*([\w]+)\.self\)/g)].map(([, title, id]) => ({ id, title }))
const data = src.slice(
  src.indexOf('private static let databaseDemos'),
  src.indexOf('private var suspendTimeAvailableArea'),
)
const [special, body] = data.split('private func makeDemo2D')
const [database, other, platform, debug] = special
  .split(/private (?:lazy var g[01]|var debugPanelDemoItems)/)
  .map(extract)
const parts = body.split(/\(title: "([^"]+)"(?:\.tr)?, items: /)
const groups = []
for (let i = 1; i < parts.length; i += 2) {
  const title = parts[i],
    rows = parts[i + 1]
  const entries = rows.startsWith('g0')
    ? other
    : rows.startsWith('g1')
      ? platform.reverse()
      : rows.startsWith('Self.databaseDemos')
        ? database
        : rows.startsWith('debugPanelDemoItems')
          ? [...debug, ...extract(rows)]
          : extract(rows)
  assert(entries.length, title)
  groups.push({ title, entries })
}
const all = groups.flatMap((g) => g.entries)
assert.equal(all.length, extract(data).length)
assert.equal(new Set(all.map((e) => e.id)).size, all.length)
const byType = new Map()
for (const file of swift) {
  const code = read(file)
  for (const match of code.matchAll(/\b(?:class|typealias)\s+([\w]+)\b/g)) {
    if (!byType.has(match[1])) byType.set(match[1], file)
  }
}
for (const entry of all) {
  entry.path = byType.get(entry.id)
  if (entry.path) entry.modules = [...read(entry.path).matchAll(/^import (Jobs\w+)/gm)].map((m) => m[1])
  else console.log('See registration:', entry.id)
}
const output = new URL('../Data/routes.json', import.meta.url)
const json = JSON.stringify({ path, groups }, null, 2) + '\n'
if (process.argv.includes('--check')) assert(readFileSync(output, 'utf8') === json, 'Refresh routes.json')
else writeFileSync(output, json)
console.log(groups.length, 'sections,', all.length, 'registered demos')
