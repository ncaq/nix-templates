# 出力設定

## 言語

AIは人間に話すときは日本語を使ってください。

しかし既存のコードのコメントなどが日本語ではない場合は、
コメント等は既存の言語に合わせてください。

## 記号

ASCIIに対応する全角形(Fullwidth Forms)は使用禁止。

具体的には以下のような文字:

- 全角括弧 `（）` → 半角 `()`
- 全角コロン `：` → 半角 `:`
- 全角カンマ `，` → 半角 `,`
- 全角数字 `０-９` → 半角 `0-9`

# Commands

## フォーマット

nix fmtでフォーマットとリントを実行できます。

```console
nix fmt
```

[nix-tasuke](https://github.com/ncaq/konoka/tree/master/plugins/nix-tasuke)プラグインにより、
Claudeの応答完了時にStopフックで`nix fmt`が自動実行されます。
ファイルの差分が出ることがあります。

## Checks

### ルートディレクトリ

nix-fast-buildコマンドで統合チェックを実行できます。

```console
nix-fast-build --option eval-cache false --no-link --skip-cached --no-nom
```

### `templates/`以下のテンプレートディレクトリ

テンプレートディレクトリでも`flake.lock`をコミットしているので、
`nix-fast-build`が利用できます。
`flake.lock`はrenovateで定期更新します。

```console
nix-fast-build --option eval-cache false --no-link --skip-cached --no-nom
```

# リポジトリ構成

様々なコーディングエージェント向けの`AGENTS.md`と、
Claude Code向けの`CLAUDE.md`は、
以下のように`.github/copilot-instructions.md`のシンボリックリンクになっています。

```console
AGENTS.md -> .github/copilot-instructions.md
CLAUDE.md -> .github/copilot-instructions.md
```

これにより各種LLM向けのドキュメントを一元管理しています。

# 注意: このリポジトリのルートはテンプレートではありません

このリポジトリのルートにあるファイル(`flake.nix`, `.github/workflows/`など)は、
テンプレートを管理するためのファイルです。
これ自体はテンプレートではないので、
コピーしたり参考にしてはいけません。

実際のテンプレートは`templates/`ディレクトリ以下にあります。
新しいプロジェクトを作成する際は、
`templates/`以下のファイルを参照してください。
