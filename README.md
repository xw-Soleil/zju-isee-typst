# 浙江大学信电学院本科毕业论文文献综述和开题报告 Typst 模板

模板按学院 Word 参考稿排版，包含封面、指导教师要求、目录、文献综述、开题报告、外文翻译、外文原文和考核表。[查看示例 PDF](main.pdf)

同一格式的 LaTeX 版本见 [zju-isee-latex](https://github.com/xw-Soleil/zju-isee-latex)。

## 更新记录

### 2026-12-22　Bug 修复：公式中的 `bold` 不加粗

- **问题**：模板内部用于中文伪粗体的函数也叫 `bold`，导入模板后会盖住 Typst 公式自带的 `bold`，`$bold(x)$`、`$bold(Q)$` 等向量和矩阵符号因此显示为普通字重，编译时也没有任何提示。
- **修复**：模板内部的函数改名为 `fake-bold`，公式中可以直接使用 `bold`。其他排版不变。
- **注意**：如果正文里用过 `#bold[文字]`，更新后请改成 `*文字*`，效果相同。

### 2026-12-14　Bug 修复：落款日期较长时会换行

- **问题**：任务要求页和考核表的落款日期从固定位置开始排，右边只留了约 100pt。日期写得较长时（例如“2026年11月10日（周二）”）放不下，末尾会换到下一行的最左边。LaTeX 版填写完整日期就会出现这个问题，本模板的完整日期恰好放得下，但同样存在隐患。
- **修复**：落款日期改为右端对齐，日期写得越长越向左延伸，不再换行。不填日期时，位置与之前完全相同。

> 如果你在修复之前就复制了本模板，请更新 `lib.typ`。

## 与 Word 的差异

- **不插空白页。** Word 模板的分节符设为“奇数页”，导出 PDF 时会在各部分之间插入空白页。本模板各部分只另起一页。页眉按页码奇偶交替：奇数页右侧为论文题目，偶数页左侧为“浙江大学本科生毕业论文（设计）”。
- **各部分标题高度一致。** Word 模板中“一、文献综述”与“二、开题报告”的标题位置和其他部分略有不同，本模板统一为同一高度。

## 填写与编译

编辑 `main.typ` 开头的姓名、学号、指导教师和论文题目，再替换各章示例正文。任务要求页的落款日期写在 `isee-proposal.with(...)` 的 `date` 中，考核表的落款日期写成 `#eval-page(date: [...])`，不填则留空白“年　月　日”。目录和页码随正文自动更新。模板已在 Typst 0.13.1 和 Tinymist 的 Typst 0.14.0 上验证。

### 字体

模板使用学院 Word 模板的仿宋（FangSong）、宋体（SimSun）、黑体（SimHei）、Times New Roman 和 Calibri。

- 仓库的 `fonts/` 文件夹已包含宋体、黑体、仿宋和 Calibri，详见 [fonts/README.md](fonts/README.md)。
- Times New Roman 没有包含：Windows 和 macOS 系统自带；Linux 用户需要把它的文件放进 `fonts/`。

缺少任何一种字体时，编译会停止，并在终端或 VS Code 的“问题”面板列出缺失的字体。只想先预览时，可以在 `main.typ` 的 `isee-proposal.with(...)` 中加上 `require-word-fonts: false`，模板会改用本机已有的替代字体，并对每种缺失的字体给出一条警告。替代字体的字形与学院模板不同，正式提交前请换回学院字体。

### 编译

- **命令行**：macOS / Linux 运行 `sh build.sh`；Windows 运行 `typst compile --font-path fonts main.typ`。
- **VS Code + Tinymist**：打开整个项目文件夹。项目设置已让 Tinymist 从 `fonts/` 读取字体。
- **Typst 网页版**：把 `fonts/` 文件夹和 Times New Roman 的字体文件一起上传到项目中。

## 作者

- [@cleverfool-rnh](https://github.com/cleverfool-rnh)：编写模板的最初版本。
- [@xw-Soleil](https://github.com/xw-Soleil)：按学院 Word 模板校准排版，包括版心与字符网格、Word 式断行、页眉页脚、目录与考核表，并整理发布本仓库。

## 许可证

模板代码按 [MIT 许可证](LICENSE) 发布。`assets/` 中的浙江大学校名题字和校徽版权归浙江大学所有，`fonts/` 中的字体版权归各自的所有者所有，均不在 MIT 许可范围内。
