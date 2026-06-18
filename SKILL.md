---
name: meta-ad-research
description: Keyword full-text search of Meta (Facebook/Instagram) ads via the Ad Library, output as a creative list table. This is the surface where keyword search actually works for Japanese info-product / spirituality / DR ads (Google/YouTube has no keyword search). Use when asked "キーワードで広告を探したい", "Meta広告ライブラリ", "Facebook/Instagram広告を一覧で", "競合の広告を本文ごと検索", or to build a swipe file by keyword for channeling / spirituality / law-of-attraction / marketing / any 情報商材 genre.
metadata:
  origin: sudotakao
version: 1.0.0
---

# Meta広告リサーチ (meta-ad-research)

**キーワードで広告を全文検索**して、広告主・本文コピー・LP・掲載期間・動画/画像を一覧表にするスキル。

```
キーワード ──(Meta広告ライブラリをPlaywright駆動)──> 広告カード抽出 ──> 一覧表
```

## なぜMetaなのか（重要）

- **Google/YouTube(ATC)はキーワード全文検索ができない**（広告主名でしか引けない）。一方 **Meta広告ライブラリは広告本文のキーワード全文検索が公式・無料・ログイン不要**（日本対応・動画/画像含む）。
- 情報商材/スピリチュアル/DR系は **Meta中心に出稿** している。キーワード調査の在庫もMetaにありYouTube側は薄い（実測: 「チャネリング」JPで Meta 約220件 vs YouTube ほぼ0）。
- 対象は **Meta(FB/IG/Messenger/Audience Network)**。YouTube動画ではない。YouTube側は別スキル `youtube-ad-research`(広告主軸)。

## Setup
```bash
bash ~/.claude/skills/meta-ad-research/install.sh
```
Playwright + Chromium のみ（MCP不要）。

## ワークフロー

### 1. キーワードで抽出
```bash
node ~/.claude/skills/meta-ad-research/scripts/meta_fetch.js "チャネリング"
```
- 環境変数: `COUNTRY`(既定JP) / `MEDIA`(all|video|image、既定all) / `MAX_ITEMS`(既定40)。
- 返却(JSON): `resultLine`(総件数), `fetched`, `items[]`。
- `items[]`: `libraryId`, `advertiser`, `startDate`, `isVideo`, `copy`(本文), `landingUrl`(LP直リンク・l.facebook復号済み), `detailUrl`(ライブラリ詳細)。

### 2. 関連度の確認（軽め）
Meta側は本文一致なので基本キーワード関連だが、広告主が別テーマも出すと混じる（例: チャネリング広告主が花粉症広告）。`copy`/`advertiser` を見て無関係は外す。

### 3. 一覧表を生成
`references/report-template.md` の形式で出力。列: `広告主 / 動画 / 掲載開始 / コピー冒頭 / LP / 詳細`。

- **同一広告主の重複クリエイティブ**（同じコピーで掲載日違い等）は集約してよい。
- **掲載が長い/複数回ローンチしている広告主＝勝ちパターンの可能性**として注記すると有用。
- 末尾にカバレッジ: `総件数 約N件 / 取得M件(サンプル) / 主要広告主 上位X`。

## 既知の制約（正直に）
- 取得は上位サンプル（`MAX_ITEMS`、無限スクロール）。総件数は `resultLine` に出る。
- DOMはクラス名が難読なので「ライブラリID」テキストをアンカーに抽出。**Metaのレイアウト変更で壊れる**可能性あり（`fetched:0` 等が出たら `scripts/meta_fetch.js` の `harvestInPage` を要メンテ）。
- 媒体は **Metaのみ**（YouTube/Google広告は対象外）。
- API版(`graph.facebook.com/ads_archive`)は app の身元確認(ads/library/api)が必要。本スキルはサイト駆動で回避。

## 出力後
- `npx agent-skill-bus record-run --agent claude --skill meta-ad-research --task "<内容>" --result <success|partial|fail> --score <0-1>`
