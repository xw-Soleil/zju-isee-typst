#!/bin/sh
set -eu
cd "$(dirname "$0")"

word_fonts='/Applications/Microsoft Word.app/Contents/Resources/DFonts'
if [ ! -d "$word_fonts" ]; then
  exec typst compile main.typ "$@"
fi

# Typst 0.13 的命令行按目录加载字体。单独选取 SimSun，避免与扩展字库 SimSun-ExtB 混淆。
font_dir=$(mktemp -d "${TMPDIR:-/tmp}/zju-isee-fonts.XXXXXXXX")
trap 'rm -rf "$font_dir"' EXIT
for file in Simsun.ttc SimHei.ttf Fangsong.ttf Calibri.ttf; do
  ln -s "$word_fonts/$file" "$font_dir/$file"
done
typst compile --font-path "$font_dir" main.typ "$@"
