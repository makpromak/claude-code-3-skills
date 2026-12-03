#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TARGET_DIR="${HOME}/.claude/skills"
mkdir -p "${TARGET_DIR}"

for skill in 01-market-research-analyst 02-anti-slop-frontend 03-10-point-blind-qa; do
  rm -rf "${TARGET_DIR}/${skill}"
  cp -r "${SCRIPT_DIR}/skills/${skill}" "${TARGET_DIR}/${skill}"
  echo "[OK] Installed ${skill} -> ${TARGET_DIR}/${skill}"
done

echo ""
echo "=================================================================="
echo "  Installed Makary Pro — AI Systems (Claude Code 3 Skills v2.0)"
echo "  Restart Claude Code and run /skills to verify."
echo "  YouTube:  https://www.youtube.com/@MakaryProAI"
echo "  Telegram: https://t.me/MAKARYYOUTUBE (Custom AI Systems & Dev)"
echo "  Happy building!"
echo "=================================================================="
