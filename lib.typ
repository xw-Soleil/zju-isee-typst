// 浙江大学信电学院 本科生毕业论文（设计）文献综述和开题报告 Typst 模版
//
// 版式参数取自学院 Word 参考模板（docx 内部 XML），并以 Word 导出的 PDF 逐页像素比对校准。
// 使用学院模板的仿宋 FangSong、宋体 SimSun、黑体 SimHei、Times New Roman 和 Calibri。

// ───────────────────────── 字体 ─────────────────────────
// 每种字体按顺序列出候选，编译时取第一个本机可用的：
// 先是学院 Word 模板用的微软字体，再是 macOS 自带字体，最后是 typst.app 网页版和 Linux 常见的 Noto CJK。
// 只有缺少前面的字体时才会检测后面的候选，所以微软字体齐全时不会出现“unknown font family”警告。
#let font-candidates = (
  fs: ("FangSong", "STFangsong", "Noto Serif CJK SC", "Source Han Serif SC"),
  song: ("SimSun", "Songti SC", "STSong", "Noto Serif CJK SC", "Source Han Serif SC"),
  hei: ("SimHei", "Heiti SC", "STHeiti", "Noto Sans CJK SC", "Source Han Sans SC"),
  tnr: ("Times New Roman", "Liberation Serif", "TeX Gyre Termes", "Libertinus Serif"), // Libertinus Serif 为 Typst 内置字体，任何环境都有
  calibri: ("Calibri", "Carlito"),
)
#let word-fonts = (fs: "FangSong", song: "SimSun", hei: "SimHei", tnr: "Times New Roman", calibri: "Calibri")
#let latin(name) = (name: name, covers: "latin-in-cjk")

// 判断字体是否可用：同一个 W 存在于目标字体时，两次排版均使用它；否则两个内置后备字体的字宽不同。
#let font-available(family) = {
  let width(backup) = measure(text(font: (family, backup), fallback: false, size: 12pt, [W])).width
  width("Libertinus Serif") == width("DejaVu Sans Mono")
}

// 取各类字体实际使用的字体名，须在 context 中调用。
// 都不可用时用最后一个候选：Typst 会给出警告，并自动换成本机有的字体。
#let resolve-fonts() = {
  let pick(names) = {
    for name in names {
      if font-available(name) { return name }
    }
    names.last()
  }
  let fs = pick(font-candidates.fs)
  let song = pick(font-candidates.song)
  let hei = pick(font-candidates.hei)
  let tnr = pick(font-candidates.tnr)
  let calibri = if font-available("Calibri") { "Calibri" } else if font-available("Carlito") { "Carlito" } else { tnr }
  let fonts = (fs: (fs,), song: (song,), hei: (hei,), tnr: tnr, calibri: calibri)
  fonts.word = word-fonts.pairs().all(((k, v)) => fonts.at(k) == v or fonts.at(k) == (v,))
  fonts
}

// ───────────────────────── 版心与文档网格 ─────────────────────────
// Word：A4；上下 2.54cm(72pt)；左右 3.17cm（封面/任务页/目录 90pt，正文各部分 89.85pt）；
// 文档网格 linesAndChars，行跨度 15.6pt，字符跨度 10.5pt。
#let pitch = 15.6pt
#let page-w = 595.3pt
#let page-h = 841.9pt
#let margin-y = 72pt
// 字符网格：每行有效宽度为 10.5pt 的整数倍，415.3/415.6pt 的版心实际只排 409.5pt（小四 34 字），
// 右侧余量留白，居中也以 409.5pt 为准（页眉横线仍通栏）。
#let grid-pad(w) = calc.rem(w.pt(), 10.5) * 1pt

// 固定行盒：字号 size，行高 h，基线距行顶 base。
// Word 的行高按行网格取整、文字在行内垂直居中；这里用固定的 top-edge / bottom-edge 复现，
// 再把段落的 leading / spacing 置零，于是每一行的位置都是确定的。
#let lh(size, h, base) = (size: size, top-edge: base, bottom-edge: base - h)

// 各级文字的行盒（h、base 为实测值）
#let st-body = lh(12pt, 23.4pt, 16.95pt) //   小四，1.5 倍行距
#let st-12 = lh(12pt, 15.6pt, 13.05pt) //     小四，单倍行距
#let st-h1 = lh(16pt, 31.2pt, 22.25pt) //     三号（一、……）
#let st-h2 = lh(16pt, 31.2pt, 22.25pt) //     三号（1 ……）
#let st-h3 = lh(15pt, 31.2pt, 22.05pt) //     小三（1.1 ……）
#let st-h4 = lh(14pt, 31.2pt, 21.55pt) //     四号（1.1.1 ……），1.5 倍行距
#let st-14 = lh(14pt, 31.2pt, 20.55pt) //     四号，单倍行距
#let st-18 = lh(18pt, 31.2pt, 22pt) //        小二
#let st-five = lh(10.5pt, 15.6pt, 11.5pt) //  五号，单倍行距
#let st-five15 = lh(10.5pt, 23.4pt, 15.4pt) // 五号，1.5 倍行距
#let st-small = lh(9pt, 10.35pt, 8pt) //      小五（页眉、页码）

// Word 对没有粗体字重的中文字体（仿宋、黑体、宋体）使用“伪粗体”，Typst 不会自动合成，
// 这里对中文字符加描边复现；西文数字用 Times New Roman 自带的 Bold。
// 汉字固定用常规字重再描边：备选字体（如 Noto CJK）自带粗体，不这样处理会粗上加粗。
#let cjk-re = regex("[\u{2E80}-\u{9FFF}\u{F900}-\u{FAFF}\u{FF00}-\u{FFEF}\u{3000}-\u{303F}□×—…“”‘’]+")
#let fake-bold-width = 0.0292em
#let fake-bold-advance = 0.06pt // Word 伪粗体每个字多占 1/1200 英寸
// 不能命名为 bold：main.typ 会导入本文件的全部名称，重名会盖住公式里的 bold，使 $bold(x)$ 不加粗。
#let fake-bold(body) = {
  show cjk-re: it => context {
    set text(
      stroke: (paint: text.fill, thickness: fake-bold-width, join: "round"),
      tracking: fake-bold-advance,
      weight: "regular",
    )
    it
  }
  set text(weight: "bold")
  body
}
// 零宽占位：放在行首/行尾，阻止 Typst 挤压行首行尾的全角标点（Word 不挤压）
#let zw = box(width: 0pt, height: 0pt)
#let no-indent(body) = {
  set par(first-line-indent: 0pt)
  body
}

// ───────────────────────── 状态 ─────────────────────────
#let s-title = state("isee-title", "毕业论文（设计）题目")
#let s-footer = state("isee-footer", none) //   页码格式（none 不显示）
#let footer-y = 787.1pt //                        页码行顶端的页面纵坐标（各部分统一）
#let s-side = state("isee-side", 90pt) //       左右页边距

// 页眉排在正文之前。记录重新编号的位置，让页眉与同页页脚使用相同的奇偶顺序。
#let restart-page-numbers() = {
  counter(page).update(1)
  [#metadata(none)<isee-numbering-start>]
}

#let header-content = context {
  let p = here().page()
  let starts = query(<isee-numbering-start>).filter(it => it.location().page() <= p)
  if starts.len() == 0 { return }
  let start = starts.last().location()
  let odd = calc.even(p - start.page())
  let w = page-w - 2 * s-side.at(start)
  let F = resolve-fonts()
  set par(first-line-indent: 0pt, justify: false, leading: 0pt, spacing: 0pt)
  set text(font: (latin(F.tnr), ..F.song), ..st-small, weight: "regular", stroke: none, tracking: 0pt)
  block(height: margin-y, width: 100%, {
    place(top + left, dy: 60.6pt, block(width: w, align(
      if odd { right } else { left },
      if odd { s-title.get() } else [浙江大学本科生毕业论文（设计）],
    )))
    place(top + left, dx: -1.5pt, dy: 72.55pt, line(length: w + 3pt, stroke: 0.75pt))
  })
}

// 页脚：页码居中，小五 Times New Roman
#let footer-content = context {
  let fmt = s-footer.get()
  if fmt == none { return }
  let F = resolve-fonts()
  set par(first-line-indent: 0pt, justify: false, leading: 0pt, spacing: 0pt)
  set text(font: (F.tnr, ..F.song), ..st-small, weight: "regular", stroke: none, tracking: 0pt)
  block(height: margin-y, width: 100%, place(
    top + left,
    dy: footer-y - (page-h - margin-y),
    block(width: page-w - 2 * s-side.get(), align(center, counter(page).display(fmt))),
  ))
}

// ───────────────────────── 封面 ─────────────────────────
// name-id / grade-major 可直接给出整栏内容（否则由 name+id、grade+major 拼接）
#let cover(
  name: "",
  id: "",
  supervisor: "",
  grade: "",
  major: "",
  college: "",
  name-id: none,
  grade-major: none,
) = context {
  let F = resolve-fonts()
  set page(header: none, footer: none, margin: (x: 90pt, y: margin-y))
  set par(first-line-indent: 0pt, justify: false, leading: 0pt, spacing: 0pt)
  set text(cjk-latin-spacing: auto)
  let at(x, y, body) = place(top + left, dx: x - 90pt, dy: y - margin-y, body)
  // 校名
  at(149.25pt, 111pt, image("assets/heading.png", width: 306pt, height: 76.5pt, fit: "stretch"))
  // 标题：小一号(24pt) 黑体加粗，在 409.5pt 网格宽度内居中
  let title(y, body) = at(90pt, y, block(width: 409.5pt, align(center, text(
    font: F.hei,
    ..lh(24pt, 31.2pt, 24.2pt),
    fake-bold[#zw#body#zw],
  ))))
  // 固定前七个字之间的空白，使整行与 Word 稿同宽（约 119.06mm）。
  title(218.7pt, ([本], [科], [生], [毕], [业], [论], [文（设计）]).join(h(12.23pt)))
  title(281.15pt)[文献综述和开题报告]
  // 校徽
  at(249.3pt, 368.3pt, image("assets/logo.png", width: 85.05pt, height: 85.35pt, fit: "stretch"))
  // 信息栏：三号(16pt) 仿宋，标签加粗；各栏下划线等长（246pt，0.5pt）
  let cell-style = (font: F.fs, ..lh(16pt, 31.2pt, 22.1pt))
  let lab(body) = align(left + bottom, text(..cell-style, fake-bold(body)))
  let val(body) = align(center + bottom, text(..cell-style)[#zw#body#zw])
  // 四行使用相同的上下留白，长内容换行时仅撑高所在行。
  at(118.2pt, 507.9pt, grid(
    columns: (93.1pt, 246pt),
    inset: (x: 5.4pt, top: 6.4pt, bottom: 1pt),
    stroke: (x, y) => if x == 1 { (bottom: 0.5pt) },
    lab[姓名与学号], val(if name-id != none { name-id } else { [#name#id] }),
    lab[指导教师], val(supervisor),
    lab[年级与专业], val(if grade-major != none { grade-major } else { [#grade#major] }),
    lab[所在学院], val(college),
  ))
}

// ───────────────────────── 落款日期 ─────────────────────────
// 空白日期“年　月　日”，留给手写
#let blank-date = [年#h(24.4pt)月#h(24.4pt)日]
// 落款日期的右端与空白日期的右端对齐，填写后向左延伸，不会换行
#let sign-date(date) = context {
  let shift = measure(fake-bold(blank-date)).width - measure(fake-bold(date)).width
  h(shift) + fake-bold(date)
}

// ───────────────────────── 任务要求页 ─────────────────────────
// body：指导教师对文献综述、开题报告、外文翻译的具体要求；date：落款日期
#let info-page(body, date: blank-date) = context {
  let F = resolve-fonts()
  let item(top, it) = block(above: 0pt, below: 0pt, inset: (top: top, bottom: 7.8pt), {
    set par(first-line-indent: 0pt, justify: false)
    text(font: (latin(F.tnr), ..F.fs), ..st-h4, fake-bold(it))
  })
  item(7.8pt)[一、题目：#context s-title.get()]
  item(0pt)[二、指导教师对文献综述、开题报告、外文翻译的具体要求]
  // 要求正文：最少占 16 行（499.2pt），内容更长时签名栏随之下移
  layout(size => {
    let h = measure(block(width: size.width, body)).height
    block(above: 0pt, below: 0pt, width: 100%, height: calc.max(h, 499.2pt), body)
  })
  set par(first-line-indent: 0pt, justify: false)
  set text(font: F.fs, ..st-12)
  block(above: 0pt, below: 0pt, inset: (left: 218.65pt, bottom: 7.8pt), {
    fake-bold[指导教师（签名）]
    box(width: 90pt, height: 0pt, outset: (bottom: 1.45pt), stroke: (bottom: 0.6pt))
  })
  block(above: 0pt, below: 0pt, inset: (left: 315pt), sign-date(date))
}

// ───────────────────────── 目录 ─────────────────────────
// Word 参考模板的目录：一级条目黑体，其余仿宋，小四 1.5 倍行距；西文与页码沿用 Word 目录样式的 Calibri。
// tail 为 auto 时使用默认的考核表条目；latin-font 为 auto 时使用 Calibri（没有时用其替代字体）。
#let toc(
  title: [目录],
  tail: auto,
  latin-font: auto,
) = context {
  let F = resolve-fonts()
  let tail = if tail == auto { [《#text(font: F.hei)[浙江大学本科生文献综述和开题报告考核表]》] } else { tail }
  let latin-font = if latin-font == auto { F.calibri } else { latin-font }
  set par(first-line-indent: 0pt, justify: false)
  block(above: 0pt, below: 0pt, inset: (y: 7.8pt), width: 409.5pt, align(center, text(
    font: (latin(F.tnr), ..F.fs),
    ..st-h1,
    fake-bold[#zw#title#zw],
  )))
  set text(font: (latin(latin-font), ..F.fs), ..st-body)
  show outline.entry: it => context {
    let el = it.element
    let lvl = it.level
    let num = if el.numbering != none { numbering(el.numbering, ..counter(heading).at(el.location())) }
    // 页码取标题实际排出处（一级标题会先换页并重置页码，元素自身的位置还在换页之前）
    let ends = query(selector(<isee-hd-end>).after(el.location()))
    let loc = if ends.len() > 0 { ends.first().location() } else { el.location() }
    let fmt = loc.page-numbering()
    let pg = numbering(if fmt == none { "1" } else { fmt }, ..counter(page).at(loc))
    let label = if lvl == 1 { text(font: F.hei)[#num#el.body] } else [#num#h(0.5em)#el.body]
    // 前导点：Word 的制表符前导点落在距左边距 3.0013pt 整数倍的位置上，这里按同一相位逐点排布
    let indent = (lvl - 1) * 11pt
    let unit = 3.0013pt
    let left = indent + measure(label).width
    let right = 414.8pt - measure(pg).width
    let n0 = calc.ceil(left / unit - 0.001)
    let n1 = calc.floor(right / unit + 0.001)
    let dots = h(n0 * unit - left) + text(tracking: unit - measure[.].width, "." * calc.max(0, n1 - n0))
    block(above: 0pt, below: 0pt, width: 414.8pt, inset: (left: indent), link(
      el.location(),
      [#label#dots#h(1fr)#pg],
    ))
  }
  outline(title: none, depth: 3, indent: 0pt)
  if tail != none {
    block(above: 0pt, below: 0pt, inset: (top: 12pt, bottom: 6pt), text(font: F.fs, tail))
  }
}

// ───────────────────────── 正文辅助 ─────────────────────────
// 标题编号：一级为“一、”，其后各级为 1 / 1.1 / 1.1.1
#let heading-numbering(..n) = {
  let v = n.pos()
  if v.len() == 1 { numbering("一、", v.at(0)) } else { v.slice(1).map(str).join(".") }
}

// 图、表、公式按“章号.序号”编号（章 = 二级标题），如 图 1.1、表 2.3
#let chap-numbering(n) = context {
  let h = counter(heading).get()
  let c = if h.len() > 1 { h.at(1) } else { 0 }
  [#c.#n]
}

// 参考文献表（手工著录，GB/T 7714 顺序编码制）：中文五号宋体、西文五号 Times New Roman，单倍行距
// 用法：#ref-list([作者. 题名[J]. 刊名, 年, 卷(期): 页码.], [...])
#let ref-list(..items) = context {
  let F = resolve-fonts()
  set par(first-line-indent: 0pt, justify: true)
  set text(font: (latin(F.tnr), ..F.song), ..st-five, tracking: 0pt)
  grid(
    columns: (auto, 1fr),
    column-gutter: 0.5em,
    row-gutter: 0pt,
    ..items.pos().enumerate().map(((i, it)) => ([[#(i + 1)]], it)).flatten()
  )
}

// 三线表：顶线、底线 1.5pt，栏目线 0.75pt；表内五号宋体、单倍行距
#let three-line-table(..args) = table(
  stroke: none,
  inset: (x: 5.4pt, y: 2pt),
  table.hline(stroke: 1.5pt),
  ..args.named(),
  ..{
    let cells = args.pos()
    let cols = args.named().at("columns", default: 1)
    let n = if type(cols) == int { cols } else { cols.len() }
    (table.header(..cells.slice(0, n)), table.hline(stroke: 0.75pt), ..cells.slice(n))
  },
  table.hline(stroke: 1.5pt),
)

// ───────────────────────── 考核表（最后一页） ─────────────────────────
// comment：评语（一般留空，由答辩小组手写）；date：落款日期
#let eval-page(comment: [], date: blank-date) = context {
  let F = resolve-fonts()
  set page(header: none, footer: none)
  set par(first-line-indent: 0pt, justify: false)
  set text(font: (latin(F.tnr), ..F.fs), tracking: 0pt)
  block(above: 0pt, below: 0pt, inset: (y: 7.8pt), width: 100%, align(center, text(
    ..st-18,
    fake-bold[#zw;毕业论文（设计）文献综述和开题报告考核#zw],
  )))
  block(above: 0pt, below: 0pt, text(..st-14, fake-bold[对文献综述、外文翻译和开题报告评语及成绩评定]))
  // 评语区：17 行（397.8pt）
  block(above: 0pt, below: 0pt, width: 100%, height: 397.8pt, {
    set par(first-line-indent: (amount: 2em, all: true), justify: true)
    set text(..st-body)
    comment
  })
  // 成绩表
  let c14(b) = text(..st-14, fake-bold(b))
  let c105(b) = text(font: (latin(F.tnr), ..F.fs), ..st-five, fake-bold(b))
  block(above: 0pt, below: 0pt, inset: (left: 92.15pt), grid(
    columns: (85.05pt, 77.95pt, 75.7pt, 67.8pt),
    rows: (32.2pt, 31.7pt),
    stroke: 0.5pt,
    inset: (x: 5.4pt, top: 0.5pt, bottom: 0pt),
    align: left + top,
    c14[成绩比例], pad(left: 3pt, c105[文献综述\ 占（10%）]), c105[开题报告\ 占（15%）], c105[外文翻译\ 占（5%）],
    pad(left: 6.85pt, c14[分值]),
  ))
  v(30.3pt)
  set text(font: F.fs)
  block(above: 0pt, below: 0pt, inset: (left: 113.4pt, bottom: 7.8pt), text(..st-body, {
    fake-bold[开题报告答辩小组负责人（签名）]
    box(width: 96pt, height: 0pt, outset: (bottom: 1.45pt), stroke: (bottom: 0.6pt))
  }))
  block(above: 0pt, below: 0pt, inset: (left: 312.85pt), text(..st-12, sign-date(date)))
}

// ───────────────────────── 主模版 ─────────────────────────
#let isee-proposal(
  title: "毕业论文（设计）题目", // 论文题目（同时用于奇数页页眉）
  name: "张三",
  id: "32X010XXXX",
  supervisor: "XXX",
  grade: "202X级",
  major: "信息工程",
  college: "信息与电子工程学院",
  requirements: [], //            任务要求页：指导教师的具体要求
  date: blank-date, //            任务要求页落款日期
  body-latin-font: auto, //       正文西文字体，auto 为 Times New Roman（Word 参考模板的示例段落本身用的是仿宋，可设为 "FangSong"）
  require-word-fonts: true, //   缺少学院 Word 模板的字体时报错停止；false 则自动换用替代字体（仅供预览，字形与学院模板不同）
  cjk-latin-spacing: none, //     Word 参考模板“段”样式关闭了中西文自动间距；想要自动加空可设为 auto
  char-grid: true, //             复现 Word 字符网格（每行有效宽度 409.5pt）；false 则排满版心
  word-linebreak: true, //        复现 Word 的断行规则（标点不挤压、行尾标点悬挂、按版心全宽判行）
  toc-args: (:), //               传给 toc() 的参数
  cover-args: (:), //             传给 cover() 的参数
  body,
) = {
  set document(title: title)
  set page(
    width: page-w,
    height: page-h,
    margin: (x: 90pt, y: margin-y),
    header: header-content,
    footer: footer-content,
    header-ascent: 0pt,
    footer-descent: 0pt,
  )
  // 以下内容都要用到实际选中的字体，放在 context 中先检测字体
  context {
    // 先只检测学院字体，缺字体时直接报错，不再去检测替代字体（否则会多出一串替代字体的警告）
    if require-word-fonts {
      let missing = word-fonts.values().filter(f => not font-available(f))
      if missing.len() > 0 {
        panic("缺少学院 Word 模板的字体：" + missing.join("、") + "。请把字体文件放进项目的 fonts 文件夹（见 fonts/README.md）或安装到系统，然后重新编译。若只想先预览，可在 main.typ 中设置 require-word-fonts: false，改用替代字体。")
      }
    }
    let F = resolve-fonts()
    let body-latin-font = if body-latin-font == auto { F.tnr } else { body-latin-font }
    set text(
      lang: "zh",
      region: "cn",
      font: (latin(body-latin-font), ..F.fs),
      ..st-body,
      cjk-latin-spacing: cjk-latin-spacing,
    )
    set par(leading: 0pt, spacing: 0pt, justify: true, first-line-indent: (amount: 2em, all: true))
    show strong: it => fake-bold(it.body)
    s-title.update(title)

    // Word 式断行（由 Word 逐字符坐标反推，实测与 Word 断行吻合约 93%）：
    //  · 按版心全宽（415.6pt）判断一行能否容纳，再把整行拉伸/压缩到字符网格宽度（409.5pt）。
    //    Typst 没有“判行宽度”和“对齐宽度”分离的机制，这里在正文段落内把字距收紧 1.47%
    //    （409.5/415.6），判行即等价于 415.6pt，两端对齐后每字回到 12.04pt，与 Word 一致；
    //    代价是段落末行（不做两端对齐）字距比 Word 紧 1.47%。
    //  · 全角标点在行内始终占一个字宽；行尾的句读、右括号可整体悬出网格（落在版心右侧 6pt 余量内）。
    //  · 紧邻汉字的半角空格取中文字体（半个字宽），西文之间的空格取西文字体。
    //  · “/” 之前可断行、之后不断行。
    let shrink = if word-linebreak and char-grid { 1 - 409.5 / 415.6 } else { 0 }
    let pbox(al, w, it) = context box(
      width: w,
      // Typst 0.14 及更早版本里，盒子的基线取内容底边，需按 bottom-edge 下移；0.15 起盒子自带内容基线，不能再移
      baseline: if sys.version < version(0, 15, 0) and type(text.bottom-edge) == length { -text.bottom-edge } else { 0pt },
      align(al, it),
    )
    // 右标点：零宽（正文）盒子 + 行尾可丢弃的弱间距。弱间距必须在 context 之外，行尾才会被丢弃。
    show regex("[、，。；：？！）》〉」』】〕”’]"): it => if not word-linebreak { it } else {
      sym.wj
      context pbox(left, if text.tracking.to-absolute() < 0pt { 0pt } else { shrink * 1em }, box(width: 1em, it))
      sym.wj
      h((1 - shrink) * 1em, weak: true)
    }
    show regex("[（《〈「『【〔“‘]"): it => context if not word-linebreak {
      it
    } else {
      pbox(right, 1em + text.tracking, it) + sym.wj
    }
    show regex("[\\p{Han}、，。；：？！）》”] | [\\p{Han}（《“]"): it => if not word-linebreak { it } else {
      // 只把空格换成中文字体；拆开后空格成为独立的一段，补回它应得的一份字距
      let sp = text(font: F.fs, " ") + context h(text.tracking)
      let t = it.text
      if t.starts-with(" ") { sp + t.slice(1) } else { t.slice(0, -1) + sp }
    }
    set par(linebreaks: "simple") if word-linebreak
    let gp(w) = if char-grid { grid-pad(w) } else { 0pt }

    // 封面（单面打印）
    cover(name: name, id: id, supervisor: supervisor, grade: grade, major: major, college: college, ..cover-args)

    // 任务要求页
    {
      set page(margin: (left: 90pt, right: 90pt + gp(415.3pt), y: margin-y))
      restart-page-numbers()
      info-page(requirements, date: date)
    }

    // 目录使用罗马页码
    set page(numbering: "I")
    restart-page-numbers()
    s-footer.update("I")
    toc(..toc-args)

    // 正文使用阿拉伯页码，从 1 起
    set page(margin: (left: 89.85pt, right: 89.85pt + gp(415.6pt), y: margin-y), numbering: "1")
    s-side.update(89.85pt)
    set heading(numbering: heading-numbering)
    // 正文字距收紧（见上文“Word 式断行”）；标题、题注、表格、公式等非两端对齐内容在各自规则里恢复为 0
    set text(tracking: -shrink * 1em)
    show regex("[A-Za-z0-9.,;:%()\\[\\]+=<>~-]+"): it => context {
      set text(tracking: text.tracking / 2)
      it
    }
    show "/": it => if word-linebreak { sym.zws + it + sym.wj } else { it }
    show raw: set text(tracking: 0pt)

    // 标题的段前/段后（Word 行为）：
    //  · 相邻两段的“段后”与“段前”不相加，后一段实际段前 = max(0, 段前 − 前一段段后)；
    //  · 分页后位于页首的标题段前为 0；各部分（一级标题）起始页保留段前。
    let hd(st, al, before, after, it) = context {
      let pos = here().position()
      let top = before
      if it.level > 1 {
        let prev = query(selector(<isee-hd-end>).before(here()))
        if prev.len() > 0 {
          let l = prev.last().location()
          if l.page() == pos.page and calc.abs((l.position().y - pos.y).pt()) < 0.05 {
            top = calc.max(0pt, before - prev.last().value)
          }
        }
      }
      // 二至四级标题的段前用弱间距，排在页首时由 Typst 自动去掉。
      // 若按坐标判断是否在页首，再改变标题高度，标题会在两页之间来回移动，导致排版不收敛。
      let (above, inset-top) = if it.level > 1 { (top, 0pt) } else { (0pt, top) }
      block(above: above, below: 0pt, width: 100%, sticky: true, inset: (top: inset-top, bottom: after), {
        set par(first-line-indent: 0pt, justify: false)
        set text(font: (latin(F.tnr), ..F.fs), ..st, cjk-latin-spacing: auto, tracking: 0pt)
        align(al, fake-bold({
          zw
          if it.numbering != none {
            counter(heading).display(it.numbering)
            if it.level > 1 { h(0.5em) }
          }
          it.body
          zw
        }))
      })
      [#metadata(after)<isee-hd-end>]
    }
    show heading.where(level: 1): it => {
      pagebreak(weak: true)
      let first = counter(heading).get().at(0) == 1
      if first { restart-page-numbers() }
      s-footer.update("1")
      // 四个部分的标题统一使用 7.8pt 段前，各部分首页标题位置一致
      hd(st-h1, center, 7.8pt, 7.8pt, it)
    }
    show heading.where(level: 2): it => {
      counter(figure.where(kind: image)).update(0)
      counter(figure.where(kind: table)).update(0)
      counter(math.equation).update(0)
      hd(st-h2, left, 7.8pt, 7.8pt, it)
    }
    show heading.where(level: 3): hd.with(st-h3, left, 7.8pt, 7.8pt)
    show heading.where(level: 4): hd.with(st-h4, left, 0pt, 0pt)

    // 图表：题注五号宋体加粗、1.5 倍行距、居中；图题在下，表题在上；表内五号宋体单倍行距
    set figure(numbering: chap-numbering, gap: 0pt)
    set figure.caption(separator: h(0.5em))
    show figure.caption: it => {
      set par(first-line-indent: 0pt, justify: false)
      set text(font: (latin(F.tnr), ..F.song), ..st-five15, tracking: 0pt)
      fake-bold[#zw#it#zw]
    }
    show figure.where(kind: table): set figure.caption(position: top)
    show figure: set block(above: 0pt, below: 0pt)
    show figure: set par(first-line-indent: 0pt)
    show table: set text(font: (latin(F.tnr), ..F.song), ..st-five, tracking: 0pt)
    show table: set par(first-line-indent: 0pt, justify: false)
    set table(stroke: 0.5pt, inset: (x: 5.4pt, y: 2pt))
    set math.equation(numbering: n => [(#chap-numbering(n))])
    // 段前 7.8pt 放在公式块内部：块外的段前在页首会被 Typst 去掉，公式会碰到页眉横线。
    // 零高的弱间距用来抵消上一个公式的段后，使相邻两个公式之间仍为 7.8pt。
    show math.equation.where(block: true): it => {
      v(0pt, weak: true)
      block(above: 0pt, below: 7.8pt, inset: (top: 7.8pt), it)
    }
    show math.equation: set text(font: ("New Computer Modern Math", ..F.fs), top-edge: "cap-height", bottom-edge: "baseline", tracking: 0pt)

    // 列表：与正文同字号同行距
    set enum(numbering: "(1)", indent: 2em, body-indent: 0.5em, spacing: 0pt)
    set list(indent: 2em, body-indent: 0.5em, spacing: 0pt)

    // 参考文献（bibliography，全文只能有一处）：五号宋体 / Times New Roman，单倍行距
    set bibliography(title: none, style: "gb-7714-2015-numeric")
    show bibliography: set text(font: (latin(F.tnr), ..F.song), ..st-five)
    show bibliography: set par(first-line-indent: 0pt)

    body
  }
}
