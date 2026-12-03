#!/usr/bin/env bash
# Makary Pro — AI Systems | Quick Static Pre-Flight Check for 10-Point Blind QA
# Usage: bash scripts/blind-qa-check.sh [target_dir]
set -euo pipefail

TARGET="${1:-.}"
FAILS=0

echo "=== 10-Point Blind QA — Static Pre-Flight Scan ($TARGET) ==="

# Gate 2: Placeholder / Lorem / TODO check
if grep -rnE "lorem ipsum|TODO:|FIXME:|placeholder\.com|Company XYZ|John Doe" \
  --exclude-dir=node_modules --exclude-dir=.git --exclude-dir=.next --exclude-dir=dist \
  "$TARGET" 2>/dev/null | head -n 10 | grep -q .; then
  echo "[FAIL] Gate 2: Placeholder / TODO strings detected:"
  grep -rnE "lorem ipsum|TODO:|FIXME:|placeholder\.com|Company XYZ|John Doe" \
    --exclude-dir=node_modules --exclude-dir=.git --exclude-dir=.next --exclude-dir=dist \
    "$TARGET" 2>/dev/null | head -n 10
  FAILS=$((FAILS + 1))
else
  echo "[PASS] Gate 2: Zero Lorem/TODO placeholders"
fi

# Gate 4: Dead '#' links in HTML/JSX/TSX
if grep -rnE 'href=["'\'']#["'\'']' \
  --exclude-dir=node_modules --exclude-dir=.git --exclude-dir=.next --exclude-dir=dist \
  "$TARGET" 2>/dev/null | head -n 10 | grep -q .; then
  echo "[WARN] Gate 4: Potential dead href=\"#\" links found:"
  grep -rnE 'href=["'\'']#["'\'']' \
    --exclude-dir=node_modules --exclude-dir=.git --exclude-dir=.next --exclude-dir=dist \
    "$TARGET" 2>/dev/null | head -n 10
else
  echo "[PASS] Gate 4: Zero dead href=\"#\" links"
fi

# Gate 6: Secret / API key exposure check
if grep -rnE "(sk-[A-Za-z0-9]{20,}|sk-ant-[A-Za-z0-9_-]{20,}|ghp_[A-Za-z0-9]{30,}|AIza[0-9A-Za-z_-]{35})" \
  --exclude-dir=node_modules --exclude-dir=.git --exclude=".env*" \
  "$TARGET" 2>/dev/null | head -n 5 | grep -q .; then
  echo "[FAIL] Gate 6 (HARD FAIL): Potential hardcoded secret/API key detected!"
  FAILS=$((FAILS + 1))
else
  echo "[PASS] Gate 6: Zero hardcoded API keys detected"
fi

# Gate 3: Optional TypeScript check if tsconfig.json exists
if [ -f "$TARGET/tsconfig.json" ] && command -v npx >/dev/null 2>&1; then
  echo "[INFO] Running npx tsc --noEmit..."
  if (cd "$TARGET" && npx tsc --noEmit); then
    echo "[PASS] Gate 3: TypeScript compiled with 0 errors"
  else
    echo "[FAIL] Gate 3 (HARD FAIL): TypeScript errors detected"
    FAILS=$((FAILS + 1))
  fi
fi

echo "------------------------------------------------------------------"
if [ "$FAILS" -gt 0 ]; then
  echo "PRE-FLIGHT VERDICT: REJECT ($FAILS failures). Fix before Check #10 screenshots."
  exit 1
else
  echo "PRE-FLIGHT VERDICT: PASS. Proceed to Check #10 (1440px + 390px rendered screenshots)."
  echo "Powered by Makary Pro — AI Systems · https://www.youtube.com/@MakaryProAI · https://t.me/MAKARYYOUTUBE"
fi
