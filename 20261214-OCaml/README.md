# OCaml を試す (2026-12-14)

「古今東西 プログラミング言語紹介」2026-12-14 回の実験環境です。

## 使い方

```bash
./run.sh                                  # 対話シェル (bash) に入る
./run.sh ocaml /work/hello.ml             # 1 本だけ動かす
./run.sh bash -s < demo.sh                # 全部を順に実行する
./run.sh bash -c 'cd /work && ocamlopt hello.ml -o /tmp/hello && /tmp/hello'
```

`container` (macOS 26 の Apple container) / `docker` / `podman` のいずれかがあれば動きます。
`demo/` が `/work` に入ります。

## 処理系について

公式イメージ `ocaml/opam:debian-13-ocaml-5.5` (OCaml 5.5.2、2026-10-23 リリース) を、
マニフェストの digest で固定して使います。arm64 / amd64 の両方が配られています。
動かして確かめたのは linux/arm64 の 5.5.2 だけです。イメージは約 1.6 GB あり、初回の取得に時間がかかります。

## 入っているもの

| ファイル | 内容 |
|---|---|
| `demo/hello.ml` | Hello, World。`ocaml hello.ml` / `ocamlopt` |
| `demo/fib.ml` | 型を書かない再帰関数。`ocamlc -i fib.ml` で `val fib : int -> int` と表示される |
| `demo/shape.ml` | 丸・長方形・三角形のバリアントとパターンマッチで面積を出す |
| `demo/shape_missing.ml` | 三角形の場合を書かない版。コンパイルすると `Warning 8` が出る (実行ファイルは作られる) |

## 動かした出力 (2026-12-02)

```
The OCaml toplevel, version 5.5.2
Hello, World!
val fib : int -> int
55
3.14 / 6.00 / 10.00
Warning 8 [partial-match]: this pattern-matching is not exhaustive.
  Here is an example of a case that is not matched: Triangle (_, _)
-rwxr-xr-x 1 opam opam 1911536 ... /tmp/hello   (この環境の値)
```
