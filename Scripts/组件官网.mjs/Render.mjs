import {read,block} from './Component.mjs'
import {marked} from 'marked'
import {build} from 'esbuild'
import {chromium} from 'playwright-core'
import {join} from 'node:path'
import {createRequire} from 'node:module'
import {existsSync} from 'node:fs'

const here=import.meta.dirname
const require=createRequire(import.meta.url)
const esc=s=>String(s).replaceAll('&','&amp;').replaceAll('<','&lt;').replaceAll('>','&gt;').replaceAll('"','&quot;')
const css=read(join(here,'Site.css'))
const menu=[['environment','适用环境'],['install','接入示例'],['design','架构与流程'],['score','工程评分'],['reference','详细文档']]
const ext='target="_blank" rel="noopener noreferrer"'

export async function bundle() {
  const result=await build({
    stdin:{contents:"import './Reader.js';import './Logo.js'",resolveDir:here},
    bundle:true,format:'iife',minify:true,write:false,target:'es2020',legalComments:'inline'
  })
  const license=read(join(here,'node_modules/three/LICENSE'))
  return '/*! Three.js r180\n'+license+'*/\n'+result.outputFiles[0].text
}

export async function browser() {
  const launch=process.env.CHROME_PATH ? {executablePath:process.env.CHROME_PATH}:{channel:'chrome'}
  const engine=await chromium.launch({headless:true,...launch})
  const page=await engine.newPage({offline:true})
  await page.route('**/*',route=>route.abort())
  await page.addScriptTag({path:require.resolve('dompurify').replace('purify.cjs.js','purify.min.js')})
  await page.addScriptTag({path:join(here,'node_modules/mermaid/dist/mermaid.min.js')})
  return {engine,page}
}

function legacy(md){
  return md.replace(block,'').replace(/<iframe\b[\s\S]*?<\/iframe>/gi,'')
    .replace(/^!\[Jobs出品.*$|^\[toc\]\s*$|^>\s*当前总行数：.*$|^# .*$/gm,'')
    .replace(/<a [^>]*href="#(?:前言|🔚)"[^>]*>.*?<\/a>/g,'')
    .replace(/\[([^\]]+)\]\(https?:\/\/example\.local\/[^)]+\)/g,'$1')
    .replace(/^\s*---\s*$/gm,'').trim()
}

async function renderDiagrams(page,graphs,documentHTML) {
  return page.evaluate(async({graphs,documentHTML})=>{
    const c=document.createElement('article')
    c.innerHTML=DOMPurify.sanitize(documentHTML,{
      USE_PROFILES:{html:true},FORBID_TAGS:['style','img','audio','video','input','button','form','textarea','select','source'],
      FORBID_ATTR:['style','class','name','srcset'],ALLOW_DATA_ATTR:false
    })
    c.querySelectorAll('h1,h2').forEach(h=>{
      const child=document.createElement('h3')
      child.innerHTML=h.innerHTML
      h.replaceWith(child)
    })
    c.querySelectorAll('[id]').forEach(el=>el.id='doc-'+el.id)
    c.querySelectorAll('a[href]').forEach(el=>{
      const href=el.getAttribute('href')
      if(href==='./官网/index.html'){el.setAttribute('href','#top')} else if(href.startsWith('#')){
        el.setAttribute('href',href==='#前言'?'#top':href==='#🔚'?'#bottom':href==='#component-guide'?'#install':'#doc-'+href.slice(1))
      } else if(/^https?:\/\//.test(href)||!/^(?:\/|[a-z]+:)/i.test(href)){
        if(!href.startsWith('http')) el.setAttribute('href','../'+href)
        el.target='_blank'
        el.rel='noopener noreferrer'
      } else el.removeAttribute('href')
    })
    const svg=[]
    for(const [i,graph] of graphs.entries()){
      mermaid.initialize({startOnLoad:false,securityLevel:'strict',theme:'base',deterministicIds:true,deterministicIDSeed:'jobs',
        themeVariables:{fontFamily:'Arial, sans-serif',fontSize:'16px',primaryColor:'#ebf0ff',primaryBorderColor:'#546dcc',primaryTextColor:'#132756',lineColor:'#6c82b2'},
        flowchart:{htmlLabels:false,useMaxWidth:false,curve:'basis',nodeSpacing:26,rankSpacing:30,padding:13}})
      const result=await mermaid.render('diagram'+i,graph)
      const el=new DOMParser().parseFromString(result.svg,'image/svg+xml').documentElement
      if(el.localName!=='svg')throw Error('图形输出无效')
      el.removeAttribute('width')
      el.removeAttribute('height')
      el.removeAttribute('style')
      svg.push(el.outerHTML)
    }
    return {svg,article:c.innerHTML}
  },{graphs,documentHTML})
}

function chart(title,svg,source) {
  return `<div class="chart"><div class="chartbar"><strong>${title}</strong>
<div class="tools"><output>100%</output><button aria-label="缩小">−</button><button aria-label="适应窗口">⊡</button><button aria-label="放大">+</button></div></div>
<div class="viewport" tabindex="0" aria-label="${title}，加减键缩放，方向键平移，数字零复位">${svg}</div>
<details><summary>Mermaid 源码</summary><pre><code>${esc(source)}</code></pre></details></div>`
}

function code(lang,text) {
  return `<div class="code"><div><span>${esc(lang)}</span><button class="copy">复制</button></div><pre><code>${esc(text)}</code></pre></div>`
}

function section(i,content){
  const [id,label]=menu[i]
  return `<section id="${id}"><h2><small>0${i+1}</small>${label}</h2>${content}</section>`
}

export async function site(page,m,md,dir) {
  const markup=marked.parse(legacy(md),{gfm:true})
  const graphs=[...m.graphs]
  if (/^flowchart LR\b/.test(graphs[1])) graphs.push(graphs[1].replace(/^flowchart LR/,'flowchart TD'))
  const {svg,article}=await renderDiagrams(page,graphs,markup)
  const detail=article.replace(/href="\.\.\/([^"]+)"/g,(match,href)=>{
    const file=decodeURI(href.split('#')[0])
    if(file.startsWith('../'))return ''
    return existsSync(join(dir,file))?match:''
  })
  const [primary,light]=m.pub?['#006656','#60e6c9']:m.platform==='Swift'?['#234cd0','#98b3ff']:['#ab3a1b','#ffa487']
  const short=m.name.replace(/^jobs_?/i,'').replace(/^(?:Swift|OC)(?=[A-Z])/,'')
  const initials=(m.pub?short.split('_').map(s=>s[0]).join(''):short.replace(/[^A-Z0-9]/g,''))
  const mark=(initials.length<2?short:initials).slice(0,2).toUpperCase()
  const namespace=m.pub?'PUB':'POD'
  const badge=m.pub?'Dart / Flutter':m.platform+' / iOS'
  return `<!doctype html>
<html lang="zh-CN" data-mode="system" style="--primary:${primary};--light:${light}">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<meta name="description" content="${esc(m.summary)}">
<title>${esc(m.name)} · ${esc(m.title)}</title>
<script>try{const mode=localStorage.getItem('jobs-component-theme');if(['light','dark'].includes(mode))document.documentElement.dataset.mode=mode}catch{}</script>
<style>${css}</style>
<script defer src="./Site.js"></script>
</head>
<body id="top">
<header><div class="bar wrap"><a class="brand" href="#top"><svg aria-hidden="true" viewBox="0 0 36 36" fill="none" stroke="currentColor" stroke-width="3" stroke-linejoin="round"><path d="M2 10 18 2 34 10 18 18Z" fill="currentColor"/><path d="m2 18 16 8 16-8M2 26l16 8 16-8"/></svg>Jobs Kits</a>
<nav aria-label="章节">${menu.map(([id,title])=>'<a href="#'+id+'">'+title+'</a>').join('')}</nav>
<select id="theme" aria-label="主题"><option value="light">白天</option><option value="dark">黑夜</option><option value="system" selected>跟随系统</option></select>
</div></header>
<main class="wrap">
<div class="hero">
<div><div class="kicker">${badge}　·　v${esc(m.version)}</div>
<h1>${esc(m.title)}</h1><div class="pkg">${esc(m.name)}</div>
<p class="intro">${esc(m.summary)}</p>
<div class="actions"><a href="#install">开始接入　↗</a><a href="#design">查看架构　↓</a></div></div>
<figure class="stage" data-mark="${esc(mark)}" data-color="${primary}">
<div class="caption">${namespace} / ${esc(mark)}</div>
<div class="fallback">${esc(mark)}</div><canvas tabindex="0" aria-label="${esc(m.name)} 三维标志，拖动或方向键旋转，回车展开，Home 复位"></canvas>
<div class="controls"><span>拖动旋转</span><button aria-pressed="false">展开标志</button></div>
</figure></div>
${section(0,`<div class="facts"><div><strong>${esc(m.name)} · ${esc(m.version)}</strong><p>${esc(m.runtime)}</p></div>
<div><strong>运行条件</strong><p>${esc(m.variant)}</p></div>
<div><strong>清单依赖</strong><p class="deps">${esc(m.depText)}</p></div></div>
<div class="storage" id="storage"><b>数据库与版本</b>${esc(m.storage)}</div>`)}
${section(1,`<div class="columns"><div><h3>安装到宿主</h3><p>${esc(m.instruction)}</p>${code(m.pub?'pubspec.yaml':'Podfile',m.install)}</div>
<div><h3>调用示例</h3><p>${esc(m.note)}</p>${code(m.lang,m.example)}</div></div>`)}
${section(2,'<div class="charts">'+chart('架构图',svg[0],m.graphs[0])+chart('关键流程',svg[1]+(svg[2]??''),m.graphs[1])+'</div>')}
${section(3,`<div class="marks"><div><strong>接入就绪度</strong><div class="total">${m.score}<small> / 100</small></div><p class="rubric">${m.rubric}</p></div>
<div>${m.scores.map(([title,value,max,why,gap])=>`<div class="row"><strong>${esc(title)}</strong><span class="points">${value} / ${max}</span><div>${esc(why)}${gap?'<mark>'+esc(gap)+'</mark>':''}</div></div>`).join('')}</div></div>`)}
${section(4,`<details class="docs"><summary>展开 ${esc(m.name)} 使用说明</summary><article>${detail}</article></details>`)}
</main>
<footer class="wrap" id="bottom"><span>${esc(m.name)} · ${esc(m.version)}</span><span>Three.js r180 · Mermaid 11.17.2</span><a href="../README.md" ${ext}>README.md ↗</a></footer>
<div class="jump" hidden><button aria-label="回到顶部">↑</button><button aria-label="到底部">↓</button></div>
</body></html>
`
}
