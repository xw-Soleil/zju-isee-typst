#!/bin/sh
set -eu
cd "$(dirname "$0")"

# 模板字体放在 fonts/ 文件夹（不提交到仓库），见 fonts/README.md。
fonts=fonts
mkdir -p "$fonts"

font_files() {
  find "$fonts" -type f \( -iname '*.ttf' -o -iname '*.ttc' -o -iname '*.otf' \)
}

# fonts/ 为空且本机装了 Microsoft Word（macOS）时，从 Word 复制所需字体。
word_fonts='/Applications/Microsoft Word.app/Contents/Resources/DFonts'
if [ -z "$(font_files)" ] && [ -d "$word_fonts" ]; then
  echo "从 Microsoft Word 复制模板字体到 $fonts/"
  for file in Simsun.ttc SimHei.ttf Fangsong.ttf Calibri.ttf; do
    cp "$word_fonts/$file" "$fonts/"
  done
fi

# 宋体扩展字库（simsunb.ttf 等）也自称 SimSun，混进来会让正文宋体被悄悄换成别的字体。
extb=$(find "$fonts" -type f \( -iname 'simsunb*' -o -iname 'simsun*ext*' \))
if [ -n "$extb" ]; then
  echo "错误：$fonts/ 里有宋体扩展字库，会导致宋体显示错误，请删除：" >&2
  echo "$extb" >&2
  exit 1
fi

exec typst compile --font-path "$fonts" main.typ "$@"
