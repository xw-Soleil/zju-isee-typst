#!/bin/sh
set -eu
cd "$(dirname "$0")"

# 字体预设见 lib.typ 开头：word（Windows / 装了 Word 的 macOS）、macos、linux。
# 这里按本机情况自动选择，也可以自己传 `--input fontset=...` 覆盖。
word_fonts='/Applications/Microsoft Word.app/Contents/Resources/DFonts'

if [ -d "$word_fonts" ]; then
  # Word 自带的那几个字体只有 Word 自己能看见。Typst 的命令行按目录加载字体，
  # 这里单独选取 SimSun，避免与同一个目录里的扩展字库 SimSun-ExtB 混淆。
  font_dir=$(mktemp -d "${TMPDIR:-/tmp}/zju-isee-fonts.XXXXXXXX")
  trap 'rm -rf "$font_dir"' EXIT
  for file in Simsun.ttc SimHei.ttf Fangsong.ttf Calibri.ttf; do
    ln -s "$word_fonts/$file" "$font_dir/$file"
  done
  exec typst compile --input fontset=word --font-path "$font_dir" main.typ "$@"
fi

case "$(uname -s 2>/dev/null || echo unknown)" in
  Darwin) exec typst compile --input fontset=macos main.typ "$@" ;;
  *) exec typst compile --input fontset=linux main.typ "$@" ;;
esac
