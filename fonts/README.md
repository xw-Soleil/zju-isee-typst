# 字体文件夹

把模板需要的字体文件放在这个文件夹里。`build.sh` 和 VS Code 的 Tinymist 插件都会从这里读取字体。

这些字体是商业字体，不能随仓库分发。这个文件夹里除本说明以外的文件都不会被 git 提交。

## 需要的字体

| 字体 | Windows 文件名 | Microsoft Word for Mac 文件名 |
| --- | --- | --- |
| 宋体 SimSun | `simsun.ttc` | `Simsun.ttc` |
| 黑体 SimHei | `simhei.ttf` | `SimHei.ttf` |
| 仿宋 FangSong | `simfang.ttf` | `Fangsong.ttf` |
| Calibri | `calibri.ttf` | `Calibri.ttf` |
| Times New Roman | `times.ttf`、`timesbd.ttf`、`timesi.ttf`、`timesbi.ttf` | 不用复制，macOS 系统自带 |

**不要**复制宋体扩展字库 `simsunb.ttf`（SimSun-ExtB）或文件名带 `ext` 的宋体文件。它们也叫 SimSun，混进来会让正文宋体被换成别的字体，而且不会报错。`build.sh` 发现它们时会停止并提示删除。

## 从哪里获取

- **Windows**：这些字体系统自带，一般不用放进这里。需要给别的电脑用时，从 `C:\Windows\Fonts` 复制上表中的文件。
- **macOS 装了 Microsoft Word**：运行一次 `sh build.sh`，脚本会自动从 Word 复制宋体、黑体、仿宋和 Calibri 到这里。也可以手动从 `/Applications/Microsoft Word.app/Contents/Resources/DFonts` 复制。
- **macOS 没装 Word、Linux**：从有正版授权的 Windows 电脑复制上表中的文件。
