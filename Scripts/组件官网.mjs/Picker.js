import {PerspectiveCamera, Scene} from 'three'
import {CSS3DObject, CSS3DRenderer} from 'three/addons/renderers/CSS3DRenderer.js'

const clamp=(n,max)=>Math.max(0,Math.min(n,max))
const pad=n=>String(n).padStart(2,'0')

// 只读示例的数组和初始下标，不执行文档中的代码。
function options(code){
  if(code.includes('BRStringPicker')){
    const source=code.match(/\.byDataSource\(\s*(\[[^\]]*\])/)?.[1]
    let strings
    try{strings=JSON.parse(source)}catch{return null}
    if(!strings.length||strings.some(value=>typeof value!=='string'))return null
    const start=clamp(Number(code.match(/\.bySelectedIndex\(\s*(\d+)/)?.[1]||0),strings.length-1)
    return {
      title:'BRStringPicker',labels:['选项'],start:[start],
      limits:()=>[strings.length-1],
      item:(_,i)=>strings[i],
      result:([i])=>strings[i]
    }
  }
  const now=new Date(),year=now.getFullYear(),base=year-100
  const custom=code.includes('BRDatePicker')
  return {
    title:custom?'BRDatePicker':'BRSystemDatePicker',labels:['年','月','日'],
    start:[year-base,now.getMonth(),now.getDate()-1],
    limits:([y,m])=>[130,11,new Date(base+y,m+1,0).getDate()-1],
    item:(c,i)=>[base+i+'年',i+1+'月',i+1+'日'][c],
    result:([y,m,d])=>[base+y,pad(m+1),pad(d+1)].join('-')
  }
}

export function mountPicker(root,code){
  const data=options(code)
  if(!data){
    root.textContent='此示例需要由宿主提供文本选项。'
    return ()=>root.replaceChildren()
  }
  const pending=code.includes('.awaitResult(')
  const callback=pending?'awaitResult()':'byResult'
  const print=code.match(/print\(\w+\)/)?.[0]
  const reduced=matchMedia('(prefers-reduced-motion: reduce)')
  const panel=document.createElement('div')
  panel.className='brp'
  panel.innerHTML='<div class="brp-bar"><button type="button">取消</button><strong></strong><button type="button">确认</button></div><div class="brp-wheel"></div><output aria-live="polite"></output>'
  root.append(panel)
  panel.querySelector('strong').textContent=data.title
  const [cancel,confirm]=panel.querySelectorAll('button')
  const wheel=panel.querySelector('.brp-wheel')
  const output=panel.querySelector('output')
  const scene=new Scene(),camera=new PerspectiveCamera()
  const renderer=new CSS3DRenderer()
  renderer.domElement.setAttribute('aria-hidden','true')
  wheel.append(renderer.domElement)
  const rows=data.labels.map(()=>{
    // 复用视口内的行，整个年份范围只需一列七个三维对象。
    return Array.from({length:7},()=>{
      const row=new CSS3DObject(document.createElement('span'))
      scene.add(row)
      return row
    })
  })
  const value=data.start.slice(),position=value.slice()
  let limits=data.limits(value)
  let frame=0,drag=null
  const columns=data.labels.map((label,c)=>{
    const column=document.createElement('div')
    column.setAttribute('role','spinbutton')
    column.setAttribute('aria-label',label)
    column.setAttribute('aria-valuemin','1')
    column.tabIndex=0
    wheel.append(column)
    column.onkeydown=e=>{
      const steps={ArrowDown:1,ArrowUp:-1,PageDown:5,PageUp:-5,Home:-Infinity,End:Infinity}
      if(Object.hasOwn(steps,e.key))move(c,value[c]+steps[e.key])
      else if(e.key==='ArrowRight'||e.key==='ArrowLeft'){
        columns[clamp(c+(e.key==='ArrowRight'?1:-1),columns.length-1)].focus()
      }else if(e.key==='Enter')confirm.click()
      else return
      e.preventDefault()
      e.stopPropagation()
    }
    let last=0,delta=0
    column.addEventListener('wheel',e=>{
      if(e.ctrlKey)return
      e.preventDefault()
      if(e.timeStamp-last>150||delta*e.deltaY<0)delta=0
      last=e.timeStamp
      delta+=e.deltaY*(e.deltaMode?40:1)
      if(Math.abs(delta)>=32){
        move(c,value[c]+Math.sign(delta))
        delta=0
      }
    },{passive:false})
    column.onpointerdown=e=>{
      if(!e.isPrimary||e.button!==0)return
      column.setPointerCapture(e.pointerId)
      drag={id:e.pointerId,c,y:e.clientY,from:value[c]}
    }
    column.onpointermove=e=>{
      if(drag?.id!==e.pointerId)return
      move(c,drag.from+(drag.y-e.clientY)/pitch)
    }
    column.onpointerup=e=>{
      if(drag?.id!==e.pointerId)return
      const {from,y}=drag
      drag=null
      const rect=column.getBoundingClientRect()
      const tap=(e.clientY-rect.top-rect.height/2)/pitch
      move(c,from+(Math.abs(y-e.clientY)<5?tap:(y-e.clientY)/pitch))
    }
    column.onlostpointercapture=()=>{
      drag=null
      redraw()
    }
    return column
  })

  function describe(){
    columns.forEach((column,c)=>{
      column.setAttribute('aria-valuemax',limits[c]+1)
      column.setAttribute('aria-valuenow',value[c]+1)
      column.setAttribute('aria-valuetext',data.item(c,value[c]))
    })
    output.textContent=pending?'awaitResult() 正在等待选择':'拖动或点选滚轮，确认后触发 byResult'
  }

  function move(c,next){
    const target=clamp(next,limits[c])
    value[c]=Math.round(target)
    limits=data.limits(value)
    if(columns.length===3)value[2]=Math.min(value[2],limits[2])
    if(drag?.c===c)position[c]=target
    describe()
    redraw()
  }
  confirm.onclick=()=>{
    const result=data.result(value)
    output.textContent=callback+(print?' · '+print:'')+' → '+result+(columns.length===3?'（本地日期）':'')
  }
  cancel.onclick=()=>{
    data.start.forEach((n,c)=>value[c]=n)
    limits=data.limits(value)
    describe()
    output.textContent=pending?'awaitResult() 抛出 BRPickerAwaitError.cancelled':'已取消，未触发 byResult'
    redraw()
  }

  const pitch=43,radius=111,angle=Math.asin(pitch/radius)
  function redraw(){
    if(!frame)frame=requestAnimationFrame(draw)
  }
  function draw(){
    frame=0
    const width=wheel.clientWidth/columns.length
    rows.forEach((faces,c)=>{
      const distance=value[c]-position[c]
      if(reduced.matches||Math.abs(distance)<.005)position[c]=value[c]
      else if(drag?.c!==c){
        position[c]+=distance*.32
        redraw()
      }
      faces.forEach((row,j)=>{
        const i=Math.round(position[c])+j-3
        row.visible=i>=0&&i<=limits[c]
        if(!row.visible)return
        const a=(i-position[c])*angle
        // 滚轮中心的切面与屏幕重合，远离中心时按圆弧转动、缩短。
        row.position.set((c-(columns.length-1)/2)*width,-radius*Math.sin(a),radius*(Math.cos(a)-1))
        row.rotation.x=a
        const label=data.item(c,i)
        if(row.element.textContent!==label)row.element.textContent=label
        row.element.classList.toggle('brp-selected',i===value[c])
        row.element.style.opacity=clamp(2.8-Math.abs(i-position[c]),1)*Math.cos(a)
      })
    })
    renderer.render(scene,camera)
  }
  function resize(){
    const w=wheel.clientWidth,h=wheel.clientHeight
    if(!w||!h)return
    camera.position.z=720
    camera.aspect=w/h
    camera.fov=360/Math.PI*Math.atan(h/(2*camera.position.z))
    camera.updateProjectionMatrix()
    renderer.setSize(w,h)
    redraw()
  }
  const observer=new ResizeObserver(resize)
  observer.observe(wheel)
  describe()
  resize()
  return ()=>{
    observer.disconnect()
    cancelAnimationFrame(frame)
    scene.clear()
    panel.remove()
  }
}
