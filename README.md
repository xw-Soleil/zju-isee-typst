# 浙江大学信电学院本科毕业论文文献综述和开题报告 Typst 模板

模板按学院 Word 参考稿排版，包含封面、指导教师要求、目录、文献综述、开题报告、外文翻译、外文原文和考核表。[查看示例 PDF](main.pdf)

## 与 Word 的差异

- **不插空白页。** Word 模板的分节符设为“奇数页”，导出 PDF 时会在各部分之间插入空白页。本模板各部分只另起一页。页眉按页码奇偶交替：奇数页右侧为论文题目，偶数页左侧为“浙江大学本科生毕业论文（设计）”。
- **各部分标题高度一致。** Word 模板中“一、文献综述”与“二、开题报告”的标题位置和其他部分略有不同，本模板统一为同一高度。

## 填写与编译

编辑 `main.typ` 开头的姓名、学号、指导教师和论文题目，再替换各章示例正文。目录和页码随正文自动更新。模板已在 Typst 0.13.1 和 Tinymist 的 Typst 0.14.0 上验证。

### 字体

模板需要仿宋（FangSong）、宋体（SimSun）、黑体（SimHei）、Times New Roman 和 Calibri。这些是商业字体，不能随仓库分发，需要自己准备：

- **Windows**：系统自带，不用做任何事。
- **macOS 装了 Microsoft Word**：运行一次 `sh build.sh`，脚本会把 Word 自带的字体复制到项目的 `fonts/` 文件夹。
- **macOS 没装 Word、Linux**：把字体文件放进 `fonts/` 文件夹，具体文件名见 [fonts/README.md](fonts/README.md)。

`fonts/` 里的字体文件不会被 git 提交。缺少任何一种字体时，编译会停止，并在终端或 VS Code 的“问题”面板列出缺失的字体。

### 编译

- **命令行**：macOS / Linux 运行 `sh build.sh`；Windows 运行 `typst compile main.typ`。也可以在任何系统上运行 `typst compile --font-path fonts main.typ`。
- **VS Code + Tinymist**：打开整个项目文件夹。项目设置已让 Tinymist 从 `fonts/` 读取字体。

## 许可证

模板代码按 [MIT 许可证](LICENSE) 发布。`assets/` 中的浙江大学校名题字和校徽版权归浙江大学所有，不在 MIT 许可范围内。
