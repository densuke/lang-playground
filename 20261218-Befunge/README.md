# Befunge を試す (2026-12-18)

「古今東西 プログラミング言語紹介」2026-12-18 回 (esolang 枠) の実験環境です。

## 使い方

```bash
./run.sh                          # 対話シェル (bash) に入る (bef が使える)
./run.sh bef hello.bf             # Hello, World!
./run.sh bef -q count.bf          # -q で起動表示を消す
./run.sh bash -s < demo.sh        # 全部を順に実行する (実測 1 秒、終了コード 0)
```

`container` (macOS 26 の Apple container) / `docker` / `podman` のいずれかがあれば動きます。
初回だけビルドします (作者のサイトから配布物を取って gcc でビルドします)。`demo/` が `/work` に入ります。

## 処理系について

- 動かしているのは、**作者 Chris Pressey 本人の Befunge-93 リファレンス配布物 (version 2.25、2018-12-12) に入っている参照インタープリタ `bef` (ANSI C)** です。
  作者のページ https://catseye.tc/node/Befunge-93 (配布物 https://catseye.tc/distribution/Befunge-93_distribution) からリンクされています。
- 配布物の `LICENSE` は、ソースは BSD 風、ドキュメントは全文をそのまま添えれば配布可、**例題 (`eg/`) の一部は「改変なし・非営利・アーカイブ全体で」の条件つき**です。
  そのため**このリポジトリには同梱せず**、`docker build` / `container build` のときに作者のサイトから取得して、
  sha256 (`93a11fbc98d559f2bf9d862b9ffd2932cbe7193236036169812eb8e72fd69b19`) を検証してからビルドします。配布物の例題とドキュメントも、イメージの中の `/opt/befunge-93-2.25` に展開されるだけです。
- 配布物はそのまま `make bin/bef` でビルドできます (改変なし)。
- ベースは `debian:trixie-slim` (マニフェスト digest で固定)。arm64 で確認しています。Debian の apt には Befunge の処理系がありません。
- 配布物には、Befunge-93 を C に変えるコンパイラ `bef2c` も入っていますが、ここでは使いません。
- 起動表示 (`Befunge-93 Interpreter/Debugger v2.25`) は `-q` で消せます。`-q` はエラーや警告も消します。

## `bef` の癖

| 事柄 | 動き |
|---|---|
| 空のスタックから取り出す | エラーにならず 0 が来る (作者の仕様どおり) |
| `-d` (可視デバッガ) | 盤面を ANSI エスケープで 79 桁 x 22 行に描き、実行位置をカーソルで示す。80 桁 x 24 行の端末がちょうど良い |
| `-d` のときの出力 (`.` `,`) | **`-w FILE` を付けないと何も起きない** (取り出しもしない)。作者のドキュメントにも同じ注意がある |
| Funge-98 の命令 (`c` `k` など) | `Unsupported instruction ... (maybe not Befunge-93?)` と警告して、そのまま続ける |

## 入っているもの

| ファイル | 内容 |
|---|---|
| `demo/hello.bf` | Hello, World! (文字列を逆順に積んで、ループで出す) |
| `demo/count.bf` | 9 から 1 まで数える 2 行のループ |
| `demo/stairs.bf` | `p` で盤面に `*` を書き、斜めの階段を作る (自己書き換え)。`./run.sh bef -d -y 25 -w /tmp/o stairs.bf` で見る |
| `demo/funge98.bf` | Funge-98 の命令を含む。93 版の `bef` に警告される |

作者の例題は、イメージの中の `/opt/befunge-93-2.25/eg/` にあります。

## 動かした出力 (2026-12-02、linux/arm64)

```
$ ./run.sh bef hello.bf
Befunge-93 Interpreter/Debugger v2.25
Hello, World!
$ ./run.sh bef -q count.bf
9 8 7 6 5 4 3 2 1 
$ ./run.sh bef funge98.bf
Befunge-93 Interpreter/Debugger v2.25
Unsupported instruction 'c' (0x63) (maybe not Befunge-93?)
Unsupported instruction 'k' (0x6b) (maybe not Befunge-93?)
H
```
