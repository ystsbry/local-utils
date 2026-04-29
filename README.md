# local-utils

ローカル環境用のシェルスクリプト・ユーティリティ集。

## 構成

```
.
├── Makefile        # インストーラ
├── cmd/            # PATH に通すコマンド (子プロセスで完結する処理)
└── func/           # シェル関数 (cd など親シェルへ作用させたいもの)
```

- **`cmd/`** — `make install` で `/usr/local/bin/` にコピーされ、どこからでも実行可能になります。
- **`func/`** — `make install` で `~/.config/bash/` にコピーされ、`~/.bashrc` から自動 source されてシェル関数として読み込まれます。

## インストール

```bash
make install
```

実行内容:

1. `cmd/*` を `/usr/local/bin/` にコピー (sudo パスワードが必要)
2. `func/*.sh` を `~/.config/bash/` にコピー
3. `~/.bashrc` に `~/.config/bash/*.sh` を読み込むローダーを追記 (冪等)

新しいシェルを開くか、`source ~/.bashrc` で反映されます。

### オプション

| 変数       | デフォルト              | 用途                                |
| ---------- | ----------------------- | ----------------------------------- |
| `BASHRC`   | `$HOME/.bashrc`         | ローダーを追記する rc ファイル      |
| `BASH_DIR` | `$HOME/.config/bash`    | `func/*.sh` のコピー先              |
| `BIN_DIR`  | `/usr/local/bin`        | `cmd/*` のコピー先                  |
| `SUDO`     | `sudo`                  | コピー時の昇格コマンド (`SUDO=` で無効化) |

例:

```bash
make install BIN_DIR=$HOME/.local/bin SUDO=
```

## アンインストール

```bash
make uninstall
```

`/usr/local/bin/` と `~/.config/bash/` から `cmd/` ・ `func/` 由来のファイルを削除し、`~/.bashrc` のローダーブロックも除去します。

## コマンド一覧

### `cmd/`

| コマンド     | 動作                                                                |
| ------------ | ------------------------------------------------------------------- |
| `ghq-code`   | `ghq list` の中から fzf で選択し、VSCode (`code`) で開く             |
| `ghq-zed`    | `ghq list` の中から fzf で選択し、Zed (`zed`) で開く                 |
| `org-code`   | `~/ghq/github.com/` 直下の org ディレクトリを fzf で選択し `code` で開く |
| `org-claude` | `~/ghq/github.com/` 直下の org ディレクトリを fzf で選択し `claude` を起動 |

### `func/`

| 関数      | 動作                                                                  |
| --------- | --------------------------------------------------------------------- |
| `ghq-cd`  | `ghq list` の中から fzf で選択し、そのディレクトリに `cd` する         |

## 依存

- [`ghq`](https://github.com/x-motemen/ghq)
- [`fzf`](https://github.com/junegunn/fzf)
- 各コマンドが起動するエディタ (`code` / `zed` / `claude` 等) は使用するものだけインストールされていれば OK
