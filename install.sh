#!/bin/bash
# catchcopy スキルを Claude Code に入れる。
# 使い方: bash install.sh [スキルの置き場]
#   置き場を省くと ~/.claude/skills に入れる。
#   すでに入っていれば、前の版を ~/.claude/backups/ に退避してから入れ替える（消さない）。
set -euo pipefail

HERE="$(cd "$(dirname "$0")" && pwd)"
SRC="${HERE}/catchcopy"
DEST_ROOT="${1:-${HOME}/.claude/skills}"
DEST="${DEST_ROOT}/catchcopy"

if [ ! -f "${SRC}/SKILL.md" ]; then
  echo "catchcopy/SKILL.md が見つかりません。展開したフォルダの中の install.sh を実行してください。" >&2
  exit 1
fi

mkdir -p "${DEST_ROOT}"
if [ -e "${DEST}" ]; then
  BK="${HOME}/.claude/backups/catchcopy-install-$(date '+%Y%m%d-%H%M%S')"
  mkdir -p "${BK}"
  mv "${DEST}" "${BK}/"
  echo "前の版を退避しました：${BK}/catchcopy"
fi

cp -R "${SRC}" "${DEST}"
echo "入れました：${DEST}"
echo "Claude Code を起動し直すと使えます。"
