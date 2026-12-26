import { build } from 'esbuild'
import { catalog } from '../Source/catalog.js'
import { siSwift } from 'simple-icons'
import { execFileSync } from 'node:child_process'
import { mkdirSync, readFileSync, lstatSync, writeFileSync, copyFileSync } from 'node:fs'
import { fileURLToPath } from 'node:url'
import { join, resolve, dirname } from 'node:path'
import assert from 'node:assert/strict'
const site = fileURLToPath(new URL('../', import.meta.url))
const root = dirname(resolve(site))
const read = (file) => readFileSync(join(site, file), 'utf8')
const data = (name) => JSON.parse(read('Data/' + name + '.json'))
const { screens } = data('screens')
const { groups } = data('routes')
const { rubric, pods: records } = data('pods')
const graphFile = 'Dependencies/graph.json'
const graph = JSON.parse(read(graphFile))
assert.equal(graph.schemaVersion, 1)
for (const layer of [graph, graph.resolved].filter(Boolean)) {
  const nodes = new Set(layer.nodes)
  assert.equal(nodes.size, layer.nodes.length)
  assert.equal(new Set(layer.edges.map((edge) => JSON.stringify(edge))).size, layer.edges.length)
  for (const [from, to] of layer.edges) assert(nodes.has(from) && nodes.has(to) && from !== to)
}
const internal = new Set(graph.internal)
assert.equal(graph.internalEdgeCount, graph.edges.filter(([a, b]) => internal.has(a) && internal.has(b)).length)
for (const p of records) assert(internal.has(p.name), 'Missing Podspec in dependency data: ' + p.name)
if (graph.resolved) {
  const { direct, nodes, versions } = graph.resolved
  assert(direct.every((name) => nodes.includes(name)))
  assert(nodes.every((name) => typeof versions[name] === 'string' && versions[name]))
}
const pods = catalog(records, graph)
const publicFiles = ['index.html', 'style.css', 'Media/JobsAppIcon.webp', ...screens.map((s) => s.image)]
const pages = process.argv.includes('--pages')
const dest = pages ? resolve(process.env.RUNNER_TEMP, 'swift-site') : site
const git = (args, input) => execFileSync('git', args, { cwd: root, input, maxBuffer: 32e6 })
const bundle = await build({
  absWorkingDir: site,
  entryPoints: ['Source/main.js'],
  bundle: true,
  format: 'iife',
  target: 'es2020',
  outdir: dest,
  entryNames: 'site',
  minify: true,
  legalComments: 'inline',
  metafile: true,
  write: false,
})
const inputs = Object.keys(bundle.metafile.inputs).filter((name) => !name.startsWith('node_modules/'))
const files = [...publicFiles, ...inputs]
for (const name of files) {
  assert(
    /^(index\.html|style\.css|Source\/[\w.-]+\.(js|css)|Data\/[\w.-]+\.json|Dependencies\/graph\.json|Media\/JobsAppIcon\.webp|Media\/Screens\/[\w-]+\.webp)$/.test(
      name,
    ),
    name,
  )
  const info = lstatSync(join(site, name))
  assert(info.isFile() && info.size > 0, name)
  if (name.endsWith('.webp'))
    assert.equal(readFileSync(join(site, name)).toString('ascii', 8, 12), 'WEBP', name)
}
if (pages) {
  const paths = git(['ls-files', '-z', '--', '官网']).toString()
  const attrs = git(['check-attr', '--cached', '-z', '--stdin', 'jobs-pages'], paths).toString().split('\0')
  const filtered = []
  for (let i = 0; i < attrs.length - 1; i += 3) if (attrs[i + 2] === 'set') filtered.push(attrs[i])
  assert.deepEqual(
    filtered.sort(),
    files.map((n) => '官网/' + n).sort(),
    'jobs-pages must match all first-party bundle inputs and public assets',
  )
  git(['diff', '--exit-code', '--', '官网'])
}
const demos = groups.flatMap((g) => g.entries)
assert(new Set(demos.map((e) => e.id)).size === demos.length && demos.length > 0)
assert(new Set(screens.map((s) => s.id)).size === screens.length)
for (const s of screens)
  for (const l of s.links ?? [])
    if (l.id)
      assert(
        screens.some((t) => t.id === l.id),
        l.id,
      )
for (const p of pods)
  if (!p.external)
    assert.equal(
      rubric.reduce((n, r) => n + p.breakdown[r.name], 0),
      p.score,
    )
for (const lang of ['engineering', 'engineering.en']) {
  const chapters = data(lang).chapters
  assert.equal(chapters.length, 7)
  assert(
    chapters
      .find((c) => c.id === 'workflow')
      .sections.slice(0, 2)
      .every((s) => s.diagram),
  )
}
if (pages) {
  assert(graph.resolved, 'Pages requires a lockfile snapshot')
  const trackedSpecs = git(['ls-files', '-z', '--', '*.podspec', '*.podspec.json']).toString().split('\0').filter(Boolean)
  for (const spec of graph.specs) {
    assert(trackedSpecs.includes(spec.path), 'Untracked Podspec in public graph: ' + spec.path)
  }
  mkdirSync(dest)
  for (const file of [...publicFiles, graphFile]) {
    mkdirSync(dirname(join(dest, file)), { recursive: true })
    copyFileSync(join(site, file), join(dest, file))
  }
}
for (const file of bundle.outputFiles) writeFileSync(file.path, file.contents)
copyFileSync(join(site, 'node_modules/mermaid/dist/mermaid.min.js'), join(dest, 'mermaid.min.js'))
const licenses = ['three', 'lucide', 'mermaid', 'simple-icons'].map(
  (n) => n + '\n' + read('node_modules/' + n + '/LICENSE' + (n === 'simple-icons' ? '.md' : '')),
)
writeFileSync(join(dest, 'licenses.txt'), licenses.join('\n\n'))
writeFileSync(
  join(dest, 'swift.svg'),
  '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24"><defs><linearGradient id="a" x2="0" y2="1"><stop stop-color="#ff913e"/><stop offset=".48" stop-color="#ff5827"/><stop offset="1" stop-color="#f33424"/></linearGradient></defs><rect width="24" height="24" fill="white" rx="5.7"/><path d="' +
    siSwift.path +
    '" fill-rule="evenodd" fill="url(#a)"/></svg>',
)
console.log({ dest, files: files.length, pods: pods.length, demos: demos.length, screens: screens.length })
