#!/bin/bash
# 参加者のHTMLを置いてURLを返す。使い方: ./oku.sh 受け取ったファイル.html
# 名前は推測されにくい8文字にする（参加者名は使わない）
set -e
cd "$(dirname "$0")"
f="$1"; [ -f "$f" ] || { echo "ファイルがありません: $f"; exit 1; }
id=$(LC_ALL=C tr -dc 'a-z0-9' </dev/urandom | head -c 8)
mkdir -p "t/$id"; cp "$f" "t/$id/index.html"
git add "t/$id"; git commit -qm "追加 $id

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>"; git push -q
echo "https://yuusuki23-lang.github.io/ai-apps/t/$id/"
echo "（反映まで1〜2分）"
