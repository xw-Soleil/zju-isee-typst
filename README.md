# 浙江大学信电学院本科毕业论文文献综述和开题报告 Typst 模板

模板按学院 Word 参考稿排版，包含封面、指导教师要求、目录、文献综述、开题报告、外文翻译、外文原文和考核表。[查看示例 PDF](main.pdf)

## 与 Word 的差异

- **不插空白页。** Word 模板的分节符设为“奇数页”，导出 PDF 时会在各部分之间插入空白页。本模板各部分只另起一页。页眉按页码奇偶交替：奇数页右侧为论文题目，偶数页左侧为“浙江大学本科生毕业论文（设计）”。
- **各部分标题高度一致。** Word 模板中“一、文献综述”与“二、开题报告”的标题位置和其他部分略有不同，本模板统一为同一高度。

## 填写与编译

编辑 `main.typ` 开头的姓名、学号、指导教师和论文题目，再替换各章示例正文。目录和页码随正文自动更新。模板已在 Typst 0.13.1 和 Tinymist 的 Typst 0.14.0 上验证。

- **macOS 已安装 Microsoft Word**。在项目目录运行 `sh build.sh`，脚本会读取 Word 自带字体。使用 VS Code 时，请打开整个项目文件夹，让 Tinymist 读取项目的字体路径设置。
- **Windows、Linux 或自行安装字体的 macOS**。确保 Typst 能读取所需字体后，运行 `typst compile main.typ`。使用单独的字体目录时可以运行 `typst compile --font-path "字体目录" main.typ`。在 Tinymist 中可通过 `tinymist.fontPaths` 指定该目录。

默认需要仿宋（FangSong）、宋体（SimSun）、黑体（SimHei）、Times New Roman 和 Calibri。缺少任何一项时，编译会停止，并在终端或 VS Code 的“问题”面板列出缺失字体。补齐后重新编译即可生成 `main.pdf`。

## 许可证

模板代码按 [MIT 许可证](LICENSE) 发布。`assets/` 中的浙江大学校名题字和校徽版权归浙江大学所有，不在 MIT 许可范围内。
