import * as T from 'three'
import { RoundedBoxGeometry } from 'three/addons/geometries/RoundedBoxGeometry.js'

function logo(stage) {
  const canvas=stage.querySelector('canvas'), button=stage.querySelector('button')
  const reduce=matchMedia('(prefers-reduced-motion: reduce)')
  const gl=canvas.getContext('webgl2',{alpha:true,antialias:true})
  if (!gl) return
  const renderer=new T.WebGLRenderer({canvas,context:gl,alpha:true,antialias:true})
  const scene=new T.Scene(), camera=new T.OrthographicCamera(-3,3,3,-3,0.1,50)
  camera.position.z=10
  scene.add(new T.HemisphereLight(0xffffff,0x899acc,2.35))
  const key=new T.DirectionalLight(0xffffff,2.5)
  key.position.set(-3,6,4)
  scene.add(key)
  const group=new T.Group()
  scene.add(group)
  const ink=stage.dataset.color
  const material=(color,metalness=.15)=>new T.MeshStandardMaterial({color,roughness:.32,metalness})
  const layers=[]
  function plate(y,color,thick) {
    const mesh=new T.Mesh(new RoundedBoxGeometry(2.94,thick,2.94,6,.15),material(color))
    mesh.position.y=y
    group.add(mesh)
    layers.push(mesh)
    return mesh
  }
  const base=plate(-.63,0x19223d,.35)
  plate(-.15,0xc6d5f3,.28)
  const lid=plate(.4,ink,.48)
  const accent=material(0x7effe4)
  for (let k=0;k<3;k++) {
    const dot=new T.Mesh(new T.SphereGeometry(.044,16,10),accent)
    dot.position.set(-.94+k*.19,0,1.472)
    base.add(dot)
  }
  const art=document.createElement('canvas')
  art.width=art.height=512
  const pen=art.getContext('2d')
  pen.fillStyle='white'
  pen.textAlign='center'
  pen.textBaseline='middle'
  pen.font='bold 244px Arial,sans-serif'
  pen.fillText(stage.dataset.mark,256,266,430)
  const texture=new T.CanvasTexture(art)
  texture.anisotropy=Math.min(8,renderer.capabilities.getMaxAnisotropy())
  const label=new T.Mesh(new T.PlaneGeometry(2.78,2.78),
    new T.MeshBasicMaterial({map:texture,transparent:true,depthWrite:false}))
  label.rotation.x=-Math.PI/2
  label.position.y=.246
  lid.add(label)
  const rails=new T.Mesh(new T.CylinderGeometry(.036,.036,1.8,16),material(0x94a9da,.5))
  for(const x of [-1.08,1.08]) for(const z of [-1.08,1.08]){
    const pin=rails.clone()
    pin.position.set(x,0,z)
    group.add(pin)
  }
  let x=.79,y=-.58,drag,open=false,spread=0,visible=false,frame,time=0,last=0
  function paint(now) {
    frame=0
    if (!visible||document.hidden) return
    const dt=Math.min(50,now-last)
    last=now
    if(!drag&&!reduce.matches) time+=dt*.0007
    spread+=((open?1:0)-spread)*(reduce.matches?1:.19)
    group.rotation.set(x,y+Math.sin(time)*.11,-.07,'XYZ')
    group.position.y=Math.sin(time*1.4)*.065
    layers.forEach((mesh,i)=>mesh.position.y=[-.64,-.14,.4][i]+(i-1)*(.22+spread*.59))
    group.children.slice(3).forEach(pin=>pin.scale.y=.85+spread*.55)
    renderer.render(scene,camera)
    if(!reduce.matches || Math.abs(spread-Number(open))>.001) request()
  }
  function request(){ if(!frame&&visible&&!document.hidden) frame=requestAnimationFrame(paint) }
  function expand(){
    open=!open
    button.textContent=open?'合拢标志':'展开标志'
    button.setAttribute('aria-pressed',String(open))
    request()
  }
  button.onclick=expand
  canvas.onpointerdown=e=>{
    canvas.setPointerCapture(e.pointerId)
    drag={sx:e.clientX,sy:e.clientY,x,y}
  }
  canvas.onpointermove=e=>{
    if(!drag)return
    y=drag.y+(e.clientX-drag.sx)*.012
    x=drag.x+(e.clientY-drag.sy)*.012
    request()
  }
  canvas.onpointerup=e=>{
    if(drag&&Math.hypot(e.clientX-drag.sx,e.clientY-drag.sy)<5) expand()
    drag=null
  }
  canvas.onlostpointercapture=()=>drag=null
  canvas.onkeydown=e=>{
    if(e.key==='ArrowLeft') y-=.22
    else if(e.key==='ArrowRight') y+=.22
    else if(e.key==='ArrowUp') x-=.22
    else if(e.key==='ArrowDown') x+=.22
    else if(e.key==='Enter'||e.key===' ') expand()
    else if(e.key==='Home'){x=.79;y=-.58}
    else return
    e.preventDefault()
    request()
  }
  new ResizeObserver(()=>{
    const w=canvas.clientWidth,h=canvas.clientHeight
    const half=Math.max(2.75,2.75*h/w)
    Object.assign(camera,{left:-half*w/h,right:half*w/h,top:half,bottom:-half})
    camera.updateProjectionMatrix()
    renderer.setPixelRatio(Math.min(2,devicePixelRatio))
    renderer.setSize(w,h,false)
    request()
  }).observe(canvas)
  new IntersectionObserver(([entry])=>{visible=entry.isIntersecting;request()}).observe(stage)
  reduce.addEventListener('change',()=>{if(reduce.matches)time=0;request()})
  document.addEventListener('visibilitychange',request)
  canvas.addEventListener('webglcontextlost',()=>{visible=false;stage.classList.remove('active')})
  canvas.addEventListener('webglcontextrestored',()=>{visible=true;stage.classList.add('active');request()})
  stage.classList.add('active')
}
try {logo(document.querySelector('.stage'))} catch { /* 静态标志和正文保留。 */ }
