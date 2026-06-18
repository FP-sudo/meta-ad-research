# meta-ad-research

**キーワードで広告を全文検索**して一覧表にする Claude Code スキル（Meta広告ライブラリ＝FB/IG）。

Googleの透明性センター(YouTube/Google広告)は**キーワード全文検索ができない**が、**Meta広告ライブラリは公式・無料・ログイン不要で広告本文を全文検索できる**（日本対応・動画/画像含む）。情報商材/スピリチュアル/DR系はMeta中心に出稿しているため、キーワード調査の本命はこちら。

> YouTube/Google広告の広告主軸リサーチは姉妹スキル [`youtube-ad-research`](https://github.com/FP-sudo/youtube-ad-research)。

## インストール（GitHub経由）

```bash
git clone https://github.com/FP-sudo/meta-ad-research.git ~/.claude/skills/meta-ad-research
bash ~/.claude/skills/meta-ad-research/install.sh
```
更新: `cd ~/.claude/skills/meta-ad-research && git pull`

前提: Node.js 18+。Chromium は `install.sh` が導入（MCPは不要）。

## 使い方

```
/meta-ad-research チャネリング
「引き寄せのMeta広告をキーワードで一覧して」
```

直接:
```bash
node ~/.claude/skills/meta-ad-research/scripts/meta_fetch.js "チャネリング"
# 環境変数: COUNTRY(既定JP) / MEDIA(all|video|image) / MAX_ITEMS(既定40)
```

出力(JSON) items[]: `advertiser`(広告主) / `copy`(本文) / `startDate`(掲載開始) / `isVideo` / `landingUrl`(LP直リンク) / `detailUrl`(ライブラリ詳細) / `libraryId`。

## 制約
- 取得は上位サンプル（`MAX_ITEMS`・無限スクロール）。総件数は出力の `resultLine` 参照。
- Metaのレイアウト変更で抽出が壊れる可能性（`fetched:0` 等が出たら `scripts/meta_fetch.js` の `harvestInPage` を要メンテ）。
- 媒体は **Meta(FB/IG)のみ**。YouTube/Google広告は対象外。

## 構成
```
meta-ad-research/
├── SKILL.md
├── install.sh
├── scripts/meta_fetch.js
└── references/report-template.md
```

## ライセンス
社内利用向け。
