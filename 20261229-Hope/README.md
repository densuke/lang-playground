# Hope を試す (2026-12-29)

「古今東西 プログラミング言語紹介」2026-12-29 回の実験環境です。処理系は Ross Paterson による Hope のインタプリタ (C 製) です。

## 使い方

```bash
./run.sh                                  # 対話シェル (bash) に入る
./run.sh hope                             # Hope のインタプリタで対話する (式は ; で終える)
./run.sh bash -c 'hope < fib.hop'         # ファイルを流し込む
./run.sh bash -s < demo.sh                # 全部を順に実行する
```

`container` (macOS 26 の Apple container) / `docker` / `podman` のいずれかがあれば動きます。
`demo/` が `/work` に入ります。

## 処理系について

このインタプリタは 1980 年の Hope の処理系 (POP-2 製) ではありません。Ross Paterson が授業用に書いたもので、
`src/HISTORY` には 1988 年に最初の版ができたと書かれています。現代の環境でビルドできるようにする修正だけが入った
[dmbaturin/hope](https://github.com/dmbaturin/hope) のコミット `94fc5a09ff1e01ad0a8b6a4ee999414a5bad7f15` を、
GitHub のアーカイブから取得して使います (アーカイブの sha256 は Dockerfile で照合します:
`772a882b90170202a46075f853458cbbdd274c7503e8f9d9277ad2fb63abc718`)。ライセンスは GPL-2.0 です。

- ベースイメージ `debian:trixie-slim` はマニフェストの digest で固定しています。
- ビルドは `CC="gcc -std=gnu89 -w" make install` です。新しい gcc で `./configure` をそのまま通すと、
  `C compiler cannot create executables` で止まります (古い書き方の C のため)。
- このインタプリタには版を表示するオプションがありません (`hope -v` は使い方を出すだけ)。版はコミットで固定しています。
- 動かして確かめたのは linux/arm64 だけです。

## 入っているもの

| ファイル | 内容 |
|---|---|
| `demo/hello.hop` | Hello, World。式を書くと値と型が返る |
| `demo/fib.hop` | 型の宣言 (`dec`) と、パターンで場合分けした方程式 (`---`) でフィボナッチ数の 10 番目 |
| `demo/tree.hop` | 型 (`data`) を自分で定義し、挿入と平坦化でソートする |
| `demo/typeerr.hop` | 数と文字を 1 つの列に混ぜた式。評価の前に型の検査で止まる |
| `demo/lazy.hop` | 1 から無限に続く列の先頭 5 つ |

## 動かした出力 (2026-12-20)

```
hope -v        -> usage: hope -lr -f file -t nsecs   (版は出ない)
hello.hop      -> >> "Hello, World!" : list char
fib.hop        -> >> 55 : num
tree.hop       -> >> [1, 1, 2, 3, 4, 5, 6, 9] : list num
typeerr.hop    -> line 2: type error - argument has wrong type
lazy.hop       -> >> [1, 2, 3, 4, 5] : list num
```

Debian 13.8 (aarch64) のコンテナで確認しました。
