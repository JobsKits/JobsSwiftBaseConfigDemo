import { createServer } from 'node:http'
import { readFile } from 'node:fs/promises'
import { extname } from 'node:path'
const root = new URL('../Dist/', import.meta.url)
const types = {
  '.html': 'text/html',
  '.js': 'text/javascript',
  '.css': 'text/css',
  '.webp': 'image/webp',
  '.svg': 'image/svg+xml',
  '.txt': 'text/plain',
}
const server = createServer(async (req, res) => {
  try {
    const { pathname } = new URL(req.url, 'http://localhost')
    const file = pathname === '/' ? '/index.html' : pathname
    if (!/^\/(?:[\w.-]+|Media\/Screens\/[\w-]+\.webp)$/.test(file) || !types[extname(file)]) throw Error()
    const bytes = await readFile(new URL(file.slice(1), root))
    res.writeHead(200, { 'content-type': types[extname(file)], 'cache-control': 'no-cache' })
    res.end(bytes)
  } catch {
    res.writeHead(404)
    res.end('Not found')
  }
})
server.listen(Number(process.argv[2] || 8765), '127.0.0.1', () =>
  console.log('http://127.0.0.1:' + server.address().port + '/'),
)
