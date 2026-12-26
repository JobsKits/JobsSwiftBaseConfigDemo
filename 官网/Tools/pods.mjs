// Read the commit being published. Untracked demos and working-tree changes stay private.
import { execFileSync } from 'node:child_process'
import { mkdirSync, readFileSync, writeFileSync } from 'node:fs'
import { fileURLToPath } from 'node:url'
import { basename, dirname, join } from 'node:path'
import { strict as assert } from 'node:assert'
import guides from './pod-guides.mjs'

const root = fileURLToPath(new URL('../../', import.meta.url))
const output = join(root, '官网/Data/pods.json')
const report = 'PodspecDependencyReport/PodspecDependencies'
const git = (args, input) => execFileSync('git', args, { cwd: root, input, maxBuffer: 128 * 1024 * 1024 })
const revision = git(process.argv.includes('--index') ? ['write-tree'] : ['rev-parse', 'HEAD'])
  .toString()
  .trim()
const entries = git([
  'ls-tree',
  '-rz',
  revision,
  '--',
  'JobsByPods',
  'Podfile.deps',
  'JobsAppIconRibbon.config',
  'JobsSwiftBaseConfigDemo',
  'PodspecDependencyReport',
])
  .toString()
  .split('\0')
  .filter(Boolean)
const blobs = new Map(
  entries.map((entry) => {
    const [meta, path] = entry.split('\t')
    return [path, meta.split(' ')[2]]
  }),
)
const paths = Array.from(blobs.keys())
const specs = paths.filter((path) => /^JobsByPods\/[^/]+@Pods\/(?:[^/]+\/)?[^/]+\.podspec$/.test(path))
const host = paths.filter((path) => /^JobsSwiftBaseConfigDemo\/.*\.swift$/.test(path))
const testFiles = paths.filter((path) => /^JobsByPods\/[^/]+@Pods\/Tests\/.*Tests\.swift$/.test(path))
const inputs = [
  ...specs,
  ...host,
  ...testFiles,
  ...specs.map((path) => dirname(path) + '/README.md').filter((path) => blobs.has(path)),
  'Podfile.deps',
  report + '.md',
  report + '_all.dot',
  report + '_internal.dot',
]

// Git object IDs keep paths with spaces, Chinese text and emoji out of the batch protocol.
const raw = git(
  ['cat-file', '--batch'],
  inputs
    .map((path) => {
      assert(blobs.has(path), 'No tracked source for ' + path)
      return blobs.get(path)
    })
    .join('\n') + '\n',
)
const files = new Map()
let cursor = 0
for (const path of inputs) {
  const headerEnd = raw.indexOf(10, cursor)
  const [oid, type, size] = raw.toString('ascii', cursor, headerEnd).split(' ')
  assert(oid === blobs.get(path) && type === 'blob' && /^\d+$/.test(size), 'Invalid blob for ' + path)
  cursor = headerEnd + 1
  files.set(path, raw.toString('utf8', cursor, cursor + Number(size)))
  cursor += Number(size) + 1
}

function readGraph() {
  const source = report + '.md'
  const md = files.get(source)
  const field = (key) => {
    const value = md.split('- ' + key + '：`')[1]?.split('`')[0]
    assert(value, 'Missing report field ' + key)
    return value
  }
  const dot = (type) => {
    const text = files.get(report + '_' + type + '.dot')
    const nodes = Array.from(text.matchAll(/^\s*"([^"]+)";/gm), (m) => m[1])
    const edges = Array.from(text.matchAll(/^\s*"([^"]+)" -> "([^"]+)";/gm), (m) => [m[1], m[2]])
    assert.equal(new Set(nodes).size, nodes.length)
    assert.equal(new Set(edges.map((pair) => JSON.stringify(pair))).size, edges.length)
    assert(edges.every((pair) => pair.every((name) => nodes.includes(name))))
    return { nodes, edges }
  }
  const { nodes, edges } = dot('all')
  const { nodes: internal, edges: local } = dot('internal')
  assert(internal.every((name) => nodes.includes(name)))
  assert.equal(internal.length, +field('Podspec 数量'))
  assert.equal(edges.length, +field('全部依赖边数量'))
  assert.equal(local.length, +field('仓库内 Pod 依赖边数量'))
  assert.deepEqual(
    local,
    edges.filter(([from, to]) => internal.includes(from) && internal.includes(to)),
  )
  return {
    nodes,
    edges,
    internal,
    source,
    internalEdgeCount: local.length,
    date: field('生成时间'),
    fallback: +field('静态兜底解析 Podspec 数量'),
    cycles: +field('Pod 间循环依赖数量'),
  }
}

const graph = readGraph()
const rubric = [
  {
    name: '打包',
    max: 20,
    rule: 'Podspec 有版本及 iOS 声明得 10 分。本地 Package.swift 或构建专用 script_phase 再得 10 分。',
    en: {
      name: 'Packaging',
      rule: '10 for version and iOS declarations. Another 10 for Package.swift or a build script phase.',
    },
  },
  {
    name: '宿主接入',
    max: 20,
    rule: 'Podfile.deps 本地路径声明得 12 分。宿主 Swift 直接导入或构建脚本有对应配置再得 8 分。',
    en: {
      name: 'Integration',
      rule: '12 for a local declaration in Podfile.deps. 8 for a direct host import or build script configuration.',
    },
  },
  {
    name: '文档',
    max: 15,
    rule: '组件 README 得 10 分，含 Swift 或 Ruby 示例代码块再得 5 分。',
    en: { name: 'Documentation', rule: '10 for a README. Another 5 for a Swift or Ruby example block.' },
  },
  {
    name: '自动测试',
    max: 30,
    rule: 'Stability 同时在 Podspec 和 Podfile.deps 声明得 10 分。Tests 目录每个 XCTest 测试方法得 5 分，最多加 20 分。',
    en: {
      name: 'Test sources',
      rule: '10 for Stability in both the Podspec and Podfile.deps. 5 for each XCTest method in Tests, capped at 20 extra points.',
    },
  },
  {
    name: '依赖成本',
    max: 15,
    rule: '按报告的直接依赖数计。0 项得 15 分，每项扣 1 分，最低为 0 分。报告无记录时本项暂记 0 分。',
    en: {
      name: 'Dependency cost',
      rule: 'Start at 15 and subtract one per direct dependency, down to zero. Unreported modules receive zero here.',
    },
  },
]
const references = new Map()
for (const path of host) {
  for (const match of files.get(path).matchAll(/^\s*(?:@\w+\s+)*import\s+(\w+)/gm)) {
    const name = match[1]
    const list = references.get(name) ?? []
    list.push(path)
    references.set(name, list)
  }
}
const declarations = files
  .get('Podfile.deps')
  .split('\n')
  .map((line) => line.split('#')[0].trim().replace(/,\s+:/g, ', :'))
  .filter((line) => /^pod\s+['"]/.test(line))

function entry(spec) {
  const ruby = files.get(spec)
  const folder = dirname(spec)
  const name = basename(spec, '.podspec')
  const external = folder.startsWith('JobsByPods/ManualBySwiftPods@Pods/')
  const module =
    name === 'JobsAppIconRibbon' ? null : ruby.match(/\.module_name\s*=\s*['"]([^'"]+)/)?.[1] || name
  const version = ruby.match(/\.version\s*=\s*['"]([^'"]+)/)?.[1]
  const ios = ruby.match(
    /(?:\.platform\s*=\s*:ios,|(?:\.ios\.deployment_target|\bios_deployment_target)\s*=)\s*['"]([\d.]+)/,
  )?.[1]
  const readme = folder + '/README.md'
  const docs = files.get(readme) || ''
  const stability = testFiles.filter((path) => path.startsWith(folder + '/Tests/'))
  const tests = stability.reduce(
    (count, path) =>
      count +
      (files.get(path).match(/^\s*(?:(?:public|final|override)\s+)*func test\w+\s*\(\s*\)/gm) || []).length,
    0,
  )
  const code = declarations
    .filter((line) => line.includes("'" + folder + "'") || line.includes('"' + folder + '"'))
    .join('\n')
  const imports = references.get(module) ?? []
  const example =
    imports.find((path) => path.includes('Demo@' + name + '/')) ??
    imports.find((path) => path.includes('Demo@')) ??
    imports[0] ??
    stability[0] ??
    readme
  const inReport = graph.internal.includes(name)
  const dependencies = graph.edges.filter(([from]) => from === name).map(([, to]) => to)
  const script = ruby.includes('.script_phase')
  const evidence = {
    package: blobs.has(folder + '/Package.swift'),
    script,
    hostImports: imports.length,
    buildConfig: script && blobs.has(name + '.config'),
    docs: !!docs,
    snippet: /^```(?:swift|ruby)\s*$/im.test(docs),
    stability: /\.test_spec\s+['"]Stability/.test(ruby) && /:testspecs.*['"]Stability/.test(code),
    inReport,
  }
  const values = [
    (version && ios ? 10 : 0) + (evidence.package || script ? 10 : 0),
    (code ? 12 : 0) + (imports.length || evidence.buildConfig ? 8 : 0),
    (evidence.docs ? 10 : 0) + (evidence.snippet ? 5 : 0),
    (evidence.stability ? 10 : 0) + Math.min(tests * 5, 20),
    inReport ? Math.max(0, 15 - dependencies.length) : 0,
  ]
  const breakdown = external ? {} : Object.fromEntries(rubric.map(({ name }, i) => [name, values[i]]))
  const score = external ? null : values.reduce((a, b) => a + b, 0)
  const guide = guides[name]
  assert(guide, 'Write a bilingual entry for ' + name + ' in pod-guides.mjs')
  assert(version && ios && code && blobs.has(example), 'Review metadata and Podfile.deps for ' + name)
  assert(external || /\.authors?\s*=.*Jobs/i.test(ruby), 'Review authorship for ' + name)
  return {
    name,
    ...guide,
    folder,
    spec,
    version,
    ios,
    module,
    code,
    example,
    dependencies,
    external,
    score,
    breakdown,
    tests,
    evidence,
  }
}

const pods = specs.map(entry).sort((a, b) => (a.name < b.name ? -1 : a.name > b.name ? 1 : 0))
assert.equal(new Set(pods.map((p) => p.name)).size, specs.length)
const folders = new Set(
  paths.filter((p) => p.startsWith('JobsByPods/') && p.split('/').length > 2).map((p) => p.split('/')[1]),
)
assert.deepEqual(
  new Set(pods.map((p) => p.folder.split('/')[1])),
  folders,
  'Review new directories under JobsByPods',
)
assert.equal(
  rubric.reduce((sum, { max }) => sum + max, 0),
  100,
)
const data = JSON.stringify({ pods, rubric, graph }, null, 2) + '\n'
if (process.argv.includes('--check')) {
  assert(readFileSync(output, 'utf8') === data, 'Refresh the site with node 官网/Tools/pods.mjs')
} else {
  mkdirSync(dirname(output), { recursive: true })
  writeFileSync(output, data)
}
console.log(
  `Pods: ${folders.size} directories, ${pods.length} entries, ${pods.filter((p) => !p.external).length} scored. Report: ${graph.nodes.length} nodes, ${graph.edges.length} edges.`,
)
