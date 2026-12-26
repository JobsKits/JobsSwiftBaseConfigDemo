import { chapters } from '../Data/engineering.json'
import { pods } from '../Data/pods.json'
import { esc, icon } from './common.js'
import './examples.css'
export const exampleIds = [
  'JobsAsyncUIKitMomentsVC',
  'JobsSaltedImageStoreDemoVC',
  'JobsSwiftExcelDemoVC',
  'JobsSwiftPatchDemoVC',
  'TabBarDemoVC',
  'QRCodeDemoVC',
  'CNIDDemoVC',
  'TraitChangeDemoVC',
  'JobsOpenDemoVC',
  'SnapKitAnimationDemoVC',
  'MessageListDemoVC',
  'JobsPostDraftDemoVC',
  'LGOEditProfileDemoVC',
  'CashbackRootVC',
  'JobsMarkdownDocumentsDemoVC',
  'RichTextDemoVC',
  'JobsTextDemoVC',
  'JobsStringCompressionDemoVC',
  'SafetyPresentDemoVC',
  'SwiftPackageManagerDemoVC',
  'SafeCodableDemoVC',
  'SnowflakeDemoVC',
  'JobsAsyncUIKitControlCatalogVC',
  'JobsIconfontGlyphDemoVC',
  'MosaicWholeImageDemoVC',
  'MosaicBrushDemoVC',
  'JobsSwiftLinkageMenuViewDemoVC',
  'BtnFullOnTBVCellDemoVC',
  'BtnFullOnCVCellDemoVC',
]

export function example(root, id) {
  const stops = []
  const shot = root.querySelector('.shot')
  const make = (tag, x, y, w, h, cls = '') => {
    const el = document.createElement(tag)
    el.style.cssText = `left:${x}px;top:${y}px;width:${w}px;height:${h}px`
    el.className = 'ex-control ' + cls
    root.append(el)
    return el
  }
  const text = (x, y, w, h, value, cls = 'ex-label') => {
    const label = make('div', x, y, w, h, cls)
    label.textContent = value
    return label
  }
  const field = (x, y, w, h, value, area = false) => {
    const el = make(area ? 'textarea' : 'input', x, y, w, h, 'ex-input')
    el.value = value
    el.maxLength = 4096
    return el
  }
  const hit = (title, x, y, w, h, fn) => {
    const key = make('button', x, y, w, h, 'hot')
    key.setAttribute('aria-label', title)
    key.title = title
    key.onclick = fn
    return key
  }
  const list = (names, x, y, w, h, action) =>
    names.map((name, i) => hit(name, x, y + i * h, w, h, () => action(name, i)))
  function sheet(title, content, actions = [], height = 275) {
    root.querySelector('.ex-sheet')?.remove()
    const panel = make('div', 0, 874 - height, 402, height, 'ex-sheet')
    panel.innerHTML = `<button aria-label="关闭">${icon('X')}</button><strong>${esc(title)}</strong><p></p>`
    panel.firstElementChild.onclick = () => panel.remove()
    panel.querySelector('p').textContent = content
    for (const [label, fn] of actions) {
      const item = document.createElement('button')
      item.textContent = label
      item.onclick = () => {
        panel.remove()
        fn()
      }
      panel.append(item)
    }
    return panel
  }
  function reference(key, title) {
    if (!root.closest('#stage')) {
      location.hash = key
      return
    }
    const chapter = chapters.find((item) => item.id === (key === 'docs' ? 'architecture' : key))
    const pod = pods.find((item) => key === 'pods/' + item.name)
    const text = pod
      ? [pod.summary, pod.code, pod.usage]
      : [chapter.intro, ...chapter.sections.flatMap((item) => [item.title, item.text])]
    sheet(title, text.filter(Boolean).join('\n\n'), [], 680).querySelector('p').style.whiteSpace = 'pre-wrap'
  }
  if (id === 'JobsAsyncUIKitMomentsVC') {
    const preview = (index) => {
      const layer = make('button', 0, 0, 402, 874, 'ex-image')
      const row = Math.floor(index / 3),
        col = index % 3
      layer.style.background =
        'black url("' +
        shot.src +
        '") ' +
        -1 * (20 + col * 123) * 3.4 +
        'px ' +
        (228 - (224 + row * 123) * 3.4) +
        'px / 1367px auto no-repeat'
      layer.style.clipPath = 'inset(228px 0 245px 0)'
      layer.title = '收起'
      layer.onclick = () => layer.remove()
    }
    for (let i = 0; i < 9; i++)
      hit('预览 ' + (i + 1), 20 + (i % 3) * 123, 224 + Math.floor(i / 3) * 123, 118, 118, () => preview(i))
    let liked = false
    hit('朋友圈操作', 315, 591, 75, 57, () =>
      sheet('朋友圈', '仅在本页展示。', [
        [
          liked ? '取消赞' : '点赞',
          () => {
            liked = !liked
            text(15, 636, 350, 48, liked ? '♥ Jobs · 沈亦、光站喜欢。' : '沈亦、光站喜欢。')
          },
        ],
      ]),
    )
  } else if (id === 'JobsSaltedImageStoreDemoVC') {
    list(['十六进制', 'Base16', 'Base32', 'Base64', 'Base85', 'MIME'], 8, 100, 386, 72, (name, i) => {
      const bytes = [74, 111, 98, 115]
      const sample = ['4A6F6273', '4A6F6273', 'JJXWE4Y=', 'Sm9icw==', '8o93D', 'Sm9icw=='][i]
      sheet(name, '样例字节 · ' + bytes.join(' ') + '\n编码结果 · ' + sample, [
        ['还原样例', () => sheet(name, 'Jobs')],
      ])
    })
  } else if (id === 'JobsSwiftExcelDemoVC') {
    list(['季度销售表', 'Office 冻结列', '多行文本与缩放'], 14, 118, 370, 257, (name) => {
      const panel = sheet(name, '横向拖动查看更多月份', [], 490)
      const grid = document.createElement('div')
      grid.className = 'ex-excel'
      const row = (cells) => '<tr>' + cells.map((x) => '<td>' + x + '</td>').join('') + '</tr>'
      grid.innerHTML =
        '<table>' +
        row(['城市', ...Array.from({ length: 12 }, (_, i) => i + 1 + '月')]) +
        ['深圳', '上海', '北京', '杭州', '广州', '南京', '成都']
          .map((city, i) =>
            row([
              city,
              ...Array.from({ length: 12 }, (_, j) => [128, 116, 109, 115, 130, 98, 143][i] + j * 18),
            ]),
          )
          .join('') +
        '</table>'
      panel.append(grid)
    })
  } else if (id === 'JobsSwiftPatchDemoVC') {
    hit('开始热更新演示', 35, 304, 332, 59, () =>
      sheet('Swift 热更新', '网页演示 · 应用前 1.0\n切换预置实现，浏览器不下载或执行补丁。', [
        ['切换预置实现', () => sheet('应用完成', '显示版本 · 1.1')],
      ]),
    )
  } else if (id === 'TabBarDemoVC') {
    const tabs = ['首页', '优惠', '会员', '好友', '活动']
    const panel = text(12, 140, 378, 580, '')
    tabs.forEach((tab, i) =>
      hit(tab, 80 * i, 735, 80, 96, () => {
        panel.textContent = tab
        root.querySelectorAll('.ex-active').forEach((el) => el.remove())
        make('div', i * 80 + 19, 822, 42, 4, 'ex-active')
      }),
    )
  } else if (id === 'QRCodeDemoVC') {
    ;[
      [149, 170, 'https://jobs.de/hello'],
      [377, 170, '中心 Logo 二维码'],
      [622, 69, 'JOBS-2025-10-18'],
    ].forEach(([y, h, name]) => {
      hit(name, 51, y, 300, h, () => {
        const panel = sheet(name, '', [], 440)
        const preview = document.createElement('div')
        preview.style.cssText = `height:${h * 1.65}px;background:url("${shot.src}") center -${y * 1.65}px/663.3px auto no-repeat`
        panel.append(preview)
      })
    })
  } else if (id === 'CNIDDemoVC') {
    const number = field(24, 109, 354, 43, '')
    number.placeholder = '仅限演示，请勿填写真实证件号'
    number.readOnly = true
    hit('自动填入示例', 23, 162, 355, 49, () => (number.value = '000000200001010015'))
    hit('开始校验', 23, 218, 355, 50, () => {
      const digits = number.value
      const sum = [7, 9, 10, 5, 8, 4, 2, 1, 6, 3, 7, 9, 10, 5, 8, 4, 2].reduce(
        (s, n, i) => s + n * Number(digits[i]),
        0,
      )
      sheet(
        '示例校验',
        digits ? '虚构地区码 · 仅计算末位校验码\n应为 ' + '10X98765432'[sum % 11] : '请先自动填入示例',
      )
    })
  } else if (id === 'TraitChangeDemoVC') {
    const panel = text(17, 212, 370, 119, '', 'ex-empty')
    let dark = false
    hit('切换外观', 15, 201, 373, 224, () => {
      dark = !dark
      panel.style.background = dark ? '#232b46' : '#e3e9ff'
      panel.style.color = dark ? 'white' : '#142757'
      panel.textContent = dark ? 'Dark · 大字号' : 'Light · 默认字号'
      panel.style.fontSize = dark ? '26px' : '17px'
    })
  } else if (id === 'JobsOpenDemoVC') {
    const url = field(16, 214, 169, 48, '')
    url.placeholder = '输入网址'
    function preview(value) {
      try {
        const u = new URL(value)
        if (!['https:', 'http:'].includes(u.protocol)) throw Error()
        sheet('外部 URL', '目标域名 · ' + u.host + '\n浏览器模拟，不打开外部应用。')
      } catch {
        sheet('URL 无效', '请输入完整的 HTTPS 或 HTTP 地址。')
      }
    }
    hit('打开 Apple 官网', 14, 149, 372, 54, () => preview('https://www.apple.com'))
    hit('打开', 235, 212, 83, 51, () => preview(url.value))
  } else if (id === 'SnapKitAnimationDemoVC') {
    ;['位置移动', '尺寸变化', '对齐切换'].forEach((title, i) => {
      const y = 168 + 144 * i
      const track = make('div', 25, y, 351, 69, 'ex-track')
      const b = document.createElement('i')
      b.style.cssText = `background:${['#0087ff', '#09c7cb', '#6651f8'][i]};width:${[43, 57, 128][i]}px;left:${[154, 146, 9][i]}px`
      track.append(b)
      hit(
        title,
        18,
        y - 51,
        363,
        123,
        () =>
          (b.style.transform = b.style.transform
            ? ''
            : ['translateX(133px)', 'scale(2,1.65)', 'translateX(204px)'][i]),
      )
    })
  } else if (id === 'MessageListDemoVC' || id.startsWith('BtnFullOn')) {
    const open = (title) => {
      let messages = ['消息中心', '功能实验室', 'JobsSwift']
      function show() {
        const panel = sheet(title, '点击记录切换已读状态', [], 525)
        messages.forEach((m, i) => {
          const b = document.createElement('button')
          b.textContent = '●  ' + m
          b.onclick = () => (b.textContent = b.textContent.startsWith('●') ? '已读 · ' + m : '●  ' + m)
          panel.append(b)
        })
      }
      show()
    }
    if (id === 'MessageListDemoVC') list(['一般站内信消息', '系统消息'], 18, 134, 360, 52, open)
    else hit('加载演示数据', 28, 390, 350, 220, () => open('示例数据'))
  } else if (id === 'JobsPostDraftDemoVC') {
    const input = field(15, 108, 372, 101, sessionStorage.getItem('swift.preview.draft') || '', true)
    input.placeholder = '填写示例内容，切勿填写隐私信息'
    input.oninput = () => sessionStorage.setItem('swift.preview.draft', input.value)
    hit('清除草稿', 209, 103, 178, 36, () => {
      input.value = ''
      sessionStorage.removeItem('swift.preview.draft')
    })
    for (let i = 0; i < 3; i++)
      hit('选择样例图片', 16 + i * 126, 279, 120, 120, (e) => {
        e.currentTarget.textContent = e.currentTarget.textContent ? '' : '✓'
        e.currentTarget.style.background = e.currentTarget.textContent ? '#98daf2a8' : ''
      })
  } else if (id === 'LGOEditProfileDemoVC') {
    list(['头像', '昵称', '性别', '签名', '生日', '情感', '家乡', '职业'], 20, 114, 356, 55, (name, i) => {
      const values = ['J', 'Jobs', '保密', 'Hello Swift', '2000-01-01', '保密', '深圳', '开发者']
      sheet(name, '只使用示例资料，不保存个人信息。', [
        ['使用样例 ' + values[i], () => text(165, 121 + i * 55, 180, 39, values[i])],
      ])
    })
  } else if (['CashbackRootVC', 'JobsSwiftLinkageMenuViewDemoVC'].includes(id)) {
    const full = id === 'CashbackRootVC'
    let page = full ? '返水' : '活动'
    function choose(title) {
      const el = text(110, full ? 165 : 180, 289, 410, '')
      el.classList.add('ex-grid')
      for (let j = 1; j <= 5; j++) {
        const b = document.createElement('button')
        b.textContent = page + ' · ' + title + ' 活动 ' + j
        b.onclick = () => sheet(b.textContent, '活动详情 · ' + j)
        el.append(b)
      }
    }
    list(['日常', '新人', '电子', '体育', '棋牌', '真人', '捕鱼'], 1, full ? 161 : 178, 105, 58, choose)
    const tabs = full ? ['活动', '任务', 'VIP', '利息宝', '返水'] : ['菜单固定', '内容固定', '比例']
    tabs.forEach((name, i) =>
      hit(name, (i * 402) / tabs.length, 102, 402 / tabs.length, 55, () => {
        page = name
        choose('日常')
      }),
    )
    list(['1', '2', '3', '4', '5'], 110, 165, 289, 78, (n) => sheet('活动 ' + n, page))
  } else if (id === 'JobsMarkdownDocumentsDemoVC') {
    const fieldEl = field(19, 113, 365, 45, '')
    fieldEl.placeholder = '按标题搜索'
    const names = [
      '本地 Swift Package 生成清单',
      '未尽事宜',
      'Swift App骨架功能盘点',
      'JobsByPods 升级与编译验收报告',
      'JobsByPods 自建 Pod 审阅与升级建议报告',
      'OC 新工程与 Swift 空壳排查报告',
      'Swift UIKit Rust OCR Demo 接入',
      'Jobs 子模块下载路径约定',
    ]
    function detail(name) {
      sheet(name, '选择对应工程章节', [
        ['工程指南', () => reference('docs', '工程指南')],
        ['自动化测试', () => reference('tests', '自动化测试')],
      ])
    }
    list(names, 15, 196, 370, 85, detail)
    fieldEl.oninput = () => {
      const panel = sheet('结果', '', [], 640)
      for (const title of names.filter((n) => n.toLowerCase().includes(fieldEl.value.toLowerCase()))) {
        const key = document.createElement('button')
        key.textContent = title
        key.onclick = () => detail(title)
        panel.append(key)
      }
    }
  } else if (id === 'RichTextDemoVC') {
    list(['附件说明', '联系客服', '右侧说明'], 9, 124, 380, 111, (key) =>
      sheet('富文本点击事件', key + ' · 本地预览'),
    )
  } else if (id === 'JobsTextDemoVC') {
    const label = text(14, 159, 366, 58, 'Hello, JobsText!')
    let bold = false
    ;['加粗', '红色', '拼接', '还原', '导出'].forEach((name, i) =>
      hit(name, 14 + i * 68, 210, 68, 46, () => {
        if (i === 0) label.style.fontWeight = (bold = !bold) ? '800' : '400'
        if (i === 1) label.style.color = 'red'
        if (i === 2) label.textContent += ' World'
        if (i === 3) {
          label.textContent = 'Hello, JobsText!'
          label.style.fontWeight = '400'
          label.style.color = 'black'
          bold = false
        }
        if (i === 4) sheet('文本输出', label.textContent)
      }),
    )
    hit('富文本', 202, 103, 180, 48, () => {
      label.style.fontWeight = '800'
      label.style.color = '#0b79ee'
    })
    hit('纯文本', 14, 103, 180, 48, () => {
      label.style.fontWeight = '400'
      label.style.color = 'black'
    })
    hit('导出', 13, 260, 225, 45, () => sheet('文本输出', label.textContent))
  } else if (id === 'JobsStringCompressionDemoVC') {
    const input = field(16, 191, 370, 144, '这是一个需要压缩的字符串', true)
    const result = field(16, 381, 370, 144, '', true)
    let decode = false
    const run = hit('开始压缩', 16, 541, 370, 49, async () => {
      try {
        const bytes = decode
          ? Uint8Array.from(atob(input.value), (x) => x.charCodeAt(0))
          : new TextEncoder().encode(input.value)
        const stream = new Blob([bytes])
          .stream()
          .pipeThrough(decode ? new DecompressionStream('gzip') : new CompressionStream('gzip'))
        const reader = stream.getReader()
        const data = []
        while (true) {
          const { done, value } = await reader.read()
          if (done) break
          if (data.length + value.length > 16384) {
            await reader.cancel()
            throw Error()
          }
          data.push(...value)
        }
        result.value = decode
          ? new TextDecoder().decode(Uint8Array.from(data))
          : btoa(String.fromCharCode(...data))
      } catch {
        result.value = '需要有效的 gzip Base64 文本，解压结果限 16 KB。'
      }
    })
    ;['压缩', '解压'].forEach((v, i) =>
      hit(v, 20 + i * 190, 99, 177, 50, () => {
        if (decode === !!i) return
        decode = !!i
        input.value = result.value
        result.value = ''
        run.style.cssText += ';background:#1464bf;color:white'
        run.textContent = '开始' + v
      }),
    )
  } else if (id === 'SafetyPresentDemoVC') {
    list(['系统 present', '安全 present', '320 pt'], 19, 247, 365, 80, (n, i) =>
      sheet(n, '轻触关闭返回调用页。', [], i === 2 ? 320 : 530),
    )
  } else if (id === 'SwiftPackageManagerDemoVC') {
    const names = [
      'Package 信息',
      'Bundle.module 资源',
      '泛型 Collection API',
      'actor 异步查询',
      '@EquatableBy Macro',
      '一键运行全部',
    ]
    const results = [
      'Library · JobsAllPods',
      'Bundle.module · 读取资源',
      '[1, 2, 3] → 6',
      '异步查询 → 42',
      '相同标识 → true',
    ]
    list(names, 17, 183, 365, 45, (label, i) =>
      sheet(label, '示例输出\n' + (results[i] || results.join('\n'))),
    )
  } else if (id === 'SafeCodableDemoVC') {
    const input = field(
      15,
      130,
      370,
      161,
      '{\n  "id":"42",\n  "name":777,\n  "vip":"true",\n  "score":"3.14"\n}',
      true,
    )
    function parse(strict) {
      try {
        const v = JSON.parse(input.value)
        if (strict && (typeof v.id !== 'number' || typeof v.vip !== 'boolean')) throw Error()
        sheet(
          '解码结果',
          JSON.stringify(
            {
              ...v,
              id: Number(v.id),
              name: String(v.name),
              vip: String(v.vip) === 'true',
              score: Number(v.score),
            },
            null,
            2,
          ),
        )
      } catch {
        sheet('解码失败', '请检查 JSON 格式和字段类型。')
      }
    }
    hit('解码脏数据', 15, 303, 175, 49, () => parse(false))
    hit('解码规范数据', 210, 303, 175, 49, () => {
      input.value = '{"id":42,"name":"777","vip":true,"score":3.14}'
      parse(true)
    })
  } else if (id === 'SnowflakeDemoVC') {
    let seq = 0
    const rows = []
    const view = text(18, 220, 366, 540, '', 'ex-output')
    hit('开始生成', 22, 136, 356, 62, () => {
      rows.unshift(String((BigInt(Date.now() - 1577836800000) << 22n) | 4096n | BigInt(seq++ % 4096)))
      view.textContent = rows.slice(0, 15).join('\n')
    })
  } else if (id === 'JobsAsyncUIKitControlCatalogVC') {
    const controls = [
      'UITableView',
      'UIScrollView',
      'UICollectionView',
      'UINavigationController',
      'UIViewController',
      'UITabBarController',
      'UISplitViewController',
      'UIPageViewController',
      'UIStackView',
      'UITableViewController',
      'UICollectionViewController',
    ]
    list(controls, 16, 142, 372, 53, (name) =>
      sheet(name, 'JobsAsyncUIKit · ' + name, [
        ['查看接入方式', () => reference('pods/JobsAsyncUIKit', 'JobsAsyncUIKit')],
      ]),
    )
  } else if (id === 'JobsIconfontGlyphDemoVC') {
    const names = ['切换', 'iPhone', '方向', '图片', '住客', '排序', '上一个', '下一个', '实名认证', '组件']
    list(names, 20, 140, 366, 63, (name, i) => {
      const panel = sheet(name, 'Unicode · 图片 · 字体')
      panel.append(Object.assign(document.createElement('h1'), { textContent: '⇆◫❖▧♙⇅▲▼◈☷'[i] }))
    })
  } else if (id.startsWith('Mosaic')) {
    const brush = id.includes('Brush')
    const canvas = make('canvas', 12, 296, 378, 378, 'ex-mosaic')
    canvas.width = canvas.height = 378
    const ctx = canvas.getContext('2d')
    const low = document.createElement('canvas')
    const range = make('input', 50, 722, 300, 40)
    range.type = 'range'
    range.min = 4
    range.max = 62
    range.value = 18
    function draw() {
      if (!shot.naturalWidth) return
      try {
        low.width = low.height = +range.value
        low.getContext('2d').drawImage(shot, 36, 888, 1134, 1134, 0, 0, low.width, low.height)
        ctx.imageSmoothingEnabled = false
        if (!brush) ctx.drawImage(low, 0, 0, 378, 378)
      } catch {
        canvas.style.backdropFilter = 'blur(7px)'
      }
    }
    range.oninput = draw
    if (shot.complete) draw()
    else shot.onload = draw
    if (brush) {
      const paint = (e) => {
        ctx.save()
        ctx.beginPath()
        ctx.arc(e.offsetX, e.offsetY, 27, 0, Math.PI * 2)
        ctx.clip()
        ctx.drawImage(low, 0, 0, 378, 378)
        ctx.restore()
      }
      canvas.onpointerdown = (e) => {
        canvas.setPointerCapture(e.pointerId)
        paint(e)
      }
      canvas.onpointermove = (e) => {
        if (canvas.hasPointerCapture(e.pointerId)) paint(e)
      }
      const reset = hit('清除', 165, 776, 80, 43, () => ctx.clearRect(0, 0, 378, 378))
      reset.textContent = '清除'
    }
  }
  return () => {
    for (const stop of stops) stop()
  }
}
