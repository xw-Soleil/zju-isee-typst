# 浙江大学信电学院本科毕业论文文献综述和开题报告 Typst 模板

模板按学院 Word 参考稿排版，包含封面、指导教师要求、目录、文献综述、开题报告、外文翻译、外文原文和考核表。[查看示例 PDF](main.pdf)

## 与 Word 的差异

- **不插空白页。** Word 模板的分节符设为“奇数页”，导出 PDF 时会在各部分之间插入空白页。本模板各部分只另起一页。页眉按页码奇偶交替：奇数页右侧为论文题目，偶数页左侧为“浙江大学本科生毕业论文（设计）”。
- **各部分标题高度一致。** Word 模板中“一、文献综述”与“二、开题报告”的标题位置和其他部分略有不同，本模板统一为同一高度。

## 填写与编译

编辑 `main.typ` 开头的姓名、学号、指导教师和论文题目，再替换各章示例正文。目录和页码随正文自动更新。模板已在 Typst 0.13.1 和 Tinymist 的 Typst 0.14.0 上验证。

### 字体预设

学院 Word 模板用的是仿宋、宋体、黑体、Times New Roman 和 Calibri。这些字体不能随仓库分发，所以模板按平台准备了三套预设：

| 预设 | 适用场景 | 中文字体 | 备注 |
| --- | --- | --- | --- |
| `word` | Windows；装了 Microsoft Word 的 macOS | 仿宋 / 宋体 / 黑体 | 默认值，与学院 Word 模板完全一致 |
| `macos` | 没有 Word 的 macOS | 华文仿宋 / 宋体-简 / 黑体-简 | 系统自带，无需安装；版面不变，汉字字形略有差别 |
| `linux` | Linux | Noto Serif / Noto Sans CJK SC | 需先安装字体包，见下 |

### 编译

- **命令行**：运行 `sh build.sh`，脚本会按本机情况自动选择预设。Windows 上没有 `sh`，这些字体系统自带，直接 `typst compile main.typ` 即可。
- **VS Code + Tinymist**：默认按 `word` 预设编译。本机没有 Word 字体时，把 `lib.typ` 开头 `font-set` 的默认值改成 `macos` 或 `linux`。

缺少字体会直接报错，列出缺的字体名和当前预设，不会悄悄换成别的字体。

Linux 安装字体：

```sh
# Debian / Ubuntu
sudo apt install fonts-noto-cjk fonts-liberation fonts-crosextra-carlito
# Arch
sudo pacman -S noto-fonts-cjk liberation-fonts ttf-carlito
```

## 字体为什么不放进仓库

宋体、黑体、仿宋、Times New Roman、Calibri 都是商业字体，授权只允许随 Windows / Office 使用，不允许单独再分发。“仅供学习使用”之类的声明不能改变授权范围，公开仓库里放这些字体文件会被投诉下架。所以模板只调用本机已安装的字体，并为没有微软字体的平台提供内置替代方案。

## 作者与致谢

- 模板的最初版本由 [@cleverfool-rnh](https://github.com/cleverfool-rnh) 编写。
- [@xw-Soleil](https://github.com/xw-Soleil) 在此基础上前述排版校准：版心与字符网格、Word 式断行、页眉页脚、目录与考核表，以及本仓库的整理与发布。

## 许可证

模板代码按 [MIT 许可证](LICENSE) 发布。`assets/` 中的浙江大学校名题字和校徽版权归浙江大学所有，不在 MIT 许可范围内。
