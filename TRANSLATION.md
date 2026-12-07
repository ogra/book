# 日本語訳(非公式)について

[rust-lang/book](https://github.com/rust-lang/book) の非公式日本語訳です。
翻訳は gettext 方式で管理します。**`src/` は上流と同一に保ち、編集しません。**

## ディレクトリ構成

| パス | 役割 |
|---|---|
| `src/` | 英語原文(上流のまま。翻訳作業では触らない) |
| `listings/` | コード例(翻訳しない。英語版と共有) |
| `po/messages.pot` | 原文から抽出したテンプレート(生成物) |
| `po/ja.po` | 日本語訳(**翻訳はここだけを編集する**) |
| `glossary-ja.md` | 用語集 |
| `tools/update-po.sh` | `.pot` の再生成と `ja.po` への反映 |
| `tools/build-ja.sh` | 日本語版のビルド(`book/ja`) |

## 必要なツール

```
cargo install mdbook@0.5.1 --locked
cargo install mdbook-i18n-helpers --locked
brew install gettext   # msgmerge / msgfmt
```

## ワークフロー

1. 翻訳: `po/ja.po` の `msgstr` を埋める(`fuzzy` フラグは確認後に外す)。
2. 確認: `tools/build-ja.sh` を実行し、`book/ja/index.html` を開く。
3. 進捗: `msgfmt --statistics -o /dev/null po/ja.po`
4. 上流追従:
   ```
   git fetch upstream && git merge upstream/main
   tools/update-po.sh
   ```
   原文が変わった箇所は未訳として現れる。

## 翻訳方針

- 文体は「です・ます調」。
- 用語は `glossary-ja.md` に従う。初出で必要なら括弧で英語を併記する。
- コードブロック・コード内コメント・識別子・出力例は原則そのまま(コメントの翻訳は別途方針を決める)。
- Markdown の構造、リンク先、`{{#rustdoc_include ...}}` などの記法は変えない。
- 原文の `<span class="caption">` や `<Listing>` 等の HTML/タグは崩さない。

## 注意

- 公式版と誤認されないよう、公開時は「非公式日本語訳」と明記する。
- ライセンスは原著と同じ(MIT / Apache-2.0)。`COPYRIGHT`・`LICENSE-*` を維持する。
