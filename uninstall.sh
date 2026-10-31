#!/bin/bash
# catchcopy スキルを Claude Code から外す。消さずに ~/.claude/backups/ へ退避する。
# 使い方: bash uninstall.sh [スキルの置き場]（省くと ~/.claude/skills）
set -euo pipefail

DEST_ROOT="${1:-${HOME}/.claude/skills}"
DEST="${DEST_ROOT}/catchcopy"

if [ ! -e "${DEST}" ]; then
  echo "入っていません：${DEST}"
  exit 0
fi

BK="${HOME}/.claude/backups/catchcopy-uninstall-$(date '+%Y%m%d-%H%M%S')"
mkdir -p "${BK}"
mv "${DEST}" "${BK}/"
echo "外しました。中身は ${BK}/catchcopy に退避してあります。"
