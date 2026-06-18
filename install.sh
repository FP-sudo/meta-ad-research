#!/usr/bin/env bash
# meta-ad-research セットアップ — Playwright + Chromium を同梱導入(Meta広告ライブラリ操作用)。
# firecrawl等のMCPは不要(キーワード検索はMetaライブラリ自体が全文検索できるため)。
set -euo pipefail
SKILL_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
echo "== meta-ad-research setup =="
echo "skill dir: $SKILL_DIR"

echo
echo "[1/2] Node.js を確認..."
if ! command -v node >/dev/null 2>&1; then
  echo "  ERROR: node が見つかりません。Node.js 18+ を入れてください。"; exit 1
fi
echo "  OK: $(node -v)"

echo
echo "[2/2] Playwright + Chromium を導入..."
cd "$SKILL_DIR" || { echo "  ERROR: skill dir へ移動できません"; exit 1; }
if [ ! -f package.json ]; then
  cat > package.json <<'JSON'
{ "name": "meta-ad-research", "private": true, "version": "1.0.0",
  "dependencies": { "playwright": "^1.57.0" } }
JSON
fi
npm install --no-audit --no-fund >/dev/null 2>&1 && echo "  OK: npm install" || { echo "  ERROR: npm install 失敗"; exit 1; }
npx playwright install chromium >/dev/null 2>&1 && echo "  OK: chromium" || { echo "  ERROR: chromium 導入失敗。'npx playwright install chromium' を手動実行してください。"; exit 1; }

echo
echo "== 完了 =="
echo "使い方: スキル /meta-ad-research を起動するか、直接:"
echo "  node \"$SKILL_DIR/scripts/meta_fetch.js\" \"チャネリング\""
