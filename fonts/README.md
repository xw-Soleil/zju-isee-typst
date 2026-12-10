# 字体文件夹

`build.sh` 和 VS Code 的 Tinymist 插件都会从这个文件夹读取字体。

本文件夹已包含学院 Word 模板用到的宋体、黑体、仿宋和 Calibri。Times New Roman 没有包含：Windows 和 macOS 系统自带；Linux 用户需要把它的文件放进这里。

| 字体 | 本文件夹中的文件 | Windows 中的文件名 |
| --- | --- | --- |
| 宋体 SimSun | `Simsun.ttc` | `simsun.ttc` |
| 黑体 SimHei | `SimHei.ttf` | `simhei.ttf` |
| 仿宋 FangSong | `Fangsong.ttf` | `simfang.ttf` |
| Calibri | `Calibri.ttf` | `calibri.ttf` |
| Times New Roman | 未包含 | `times.ttf`、`timesbd.ttf`、`timesi.ttf`、`timesbi.ttf` |

**不要**放入宋体扩展字库 `simsunb.ttf`（SimSun-ExtB）或文件名带 `ext` 的宋体文件。它们也叫 SimSun，混进来会让正文宋体被换成别的字体，而且不会报错。`build.sh` 发现它们时会停止并提示删除。

这些字体的版权归各自的所有者（中易、Microsoft、Monotype）所有，不在本仓库的 MIT 许可范围内。
