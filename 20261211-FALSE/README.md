# FALSE を試す (2026-12-11)

「古今東西 プログラミング言語紹介」2026-12-11 回 (esolang 枠) の実験環境です。

## 使い方

```bash
./run.sh                                      # 対話シェル (bash) に入る (false-int が使える)
./run.sh false-int /work/hello.f              # Hello, World!
./run.sh false-int -q /work/fac.f             # -q で起動表示を消す
./run.sh bash -s < demo.sh                    # 全部を順に実行する (実測 0.9 秒、終了コード 0)
```

`container` (macOS 26 の Apple container) / `docker` / `podman` のいずれかがあれば動きます。
初回だけビルドします (作者のサイトから配布物を取って gcc でビルドします)。`demo/` が `/work` に入ります。

## 処理系について

- 動かしているのは、**作者 Wouter van Oortmerssen 本人の配布物 `False12b.zip` に入っている portable interpreter (`false_int.c`)** です。
  作者のページ https://strlen.com/false-language/ からリンクされています。
- 配布物の頒布条件は、マニュアル末尾の記述が `Freeware` とあるだけで、再配布の許諾は明記されていません。
  そのため**このリポジトリには同梱せず**、`docker build` / `container build` のときに作者のサイトから取得して、
  sha256 (`782ac8e06f49dc5dc599f9fffc7fd073860e5bd92d0bd8bdafadc388bc263b2f`) を検証してからビルドします。作者の例題とマニュアルも、イメージの中の `/opt/False12b` に展開されるだけです。
- `false_int.c` は、そのままでは現在の gcc でビルドできません (`cm` マクロがキャストへの代入を使っている)。
  Dockerfile の `sed` で 1 か所だけ、同じ意味のまま直しています。
- ベースは `debian:trixie-slim` (マニフェスト digest で固定)。arm64 で確認しています。
- 原典の Amiga 向けコンパイラ (68000 アセンブラ) は Amiga 専用です。ここでは使いません。
- 起動表示 (`Portable False Interpreter/Debugger v0.1 (c) 1993 ...`) は `-q` で消せます。
  エラーのときも**終了コードは 0** です (処理系がそう作られています)。

## portable 版の癖

| 原典 (Amiga) | portable 版 |
|---|---|
| flush は `ß`、pick は `ø` | `B` と `O` (Amiga の文字セットの文字は `unknown symbol` になる) |
| 終了時にスタックが残っていても問題ない | `stack not empty at exit of program` と報告する |
| 構文も型も検査しない (`1!` は危険と書かれている) | `type conflict` など、位置つきのエラーメッセージを出す |

## 入っているもの

| ファイル | 内容 |
|---|---|
| `demo/hello.f` | Hello, World! (文字列の中に改行が書ける) |
| `demo/fac.f` | 階乗。関数を変数 `f` に入れて、自分自身を呼ぶ。`6f;!.` で 720 |
| `demo/lambda.f` | 関数は値。`[2*]d:` を 2 回呼んで 5 から 20 を作る |
| `demo/square.f` | while (`#`) で 1 から 10 の 2 乗 |
| `demo/copy.f` | 入力を写す (`B[^$1_=~][,]#%`)。末尾の `%` が無いとスタックが残る |
| `demo/bad.f` | `1!` (数を関数として呼ぶ)。型のエラーを見る |

作者の例題は、イメージの中の `/opt/False12b/examples/` にあります (`false-int -q /opt/False12b/examples/prime.f` で 100 未満の素数が出ます)。

## 動かした出力 (2026-11-29、linux/arm64)

```
$ ./run.sh false-int /work/hello.f
Portable False Interpreter/Debugger v0.1 (c) 1993 $#%!
Hello, World!
$ ./run.sh false-int -q /work/fac.f
720
$ ./run.sh false-int -q /work/square.f
1 4 9 16 25 36 49 64 81 100
$ ./run.sh false-int -q /opt/False12b/examples/prime.f
97 89 83 79 73 71 67 61 59 53 47 43 41 37 31 29 23 19 17 13 11 7 5 3 2
ERROR: stack not empty at exit of program!
$ ./run.sh false-int -q /work/bad.f

ERROR: type conflict!
WORD:  '!'
INFO:  Expecting Functional type, while reading Integer type.
LINE:  1!
AT:     ^
```
