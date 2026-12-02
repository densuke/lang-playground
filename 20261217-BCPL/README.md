# BCPL を試す (2026-12-17)

「古今東西 プログラミング言語紹介」2026-12-17 回の実験環境です。

## 使い方

```bash
./run.sh                           # 対話シェル (bash) に入る
./run.sh bcpl-run hello.b          # 1 本だけコンパイルして動かす
./run.sh bash -s < demo.sh         # 全部を順に実行する
```

`container` (macOS 26 の Apple container) / `docker` / `podman` のいずれかがあれば動きます。
`demo/` が `/work` に入ります。

## 処理系について

作者 Martin Richards さんが配布している BCPL Cintcode システム (32 ビット版) を使います。
Cintcode は BCPL のコンパイラが出す中間のコードで、処理系がそれを解釈して動かします。
配布ページは「個人・学術目的なら無償」と書いていますが、再配布の条件は明示されていないため、
**このリポジトリには処理系を同梱していません。** `docker build` のとき、作者のサイト
(`https://www.cl.cam.ac.uk/~mr10/BCPL/bcpl.tgz`) から取得し、sha256 を検証してビルドします。
作者が bcpl.tgz を差し替えると検証に失敗します (その場合は Dockerfile の `BCPL_SHA256` を取り直してください)。

ベースは Debian 13 (trixie-slim)、マニフェストの digest で固定しています。
動かして確かめたのは linux/arm64 だけです。起動時に `BCPL 32-bit Cintcode System (16 May 2026)` と出ます。

`bcpl-run` は、コンパイル (`bcpl x.b to ...`) と実行をまとめて、Cintsys の起動表示を省く小さなスクリプトです。

## 入っているもの

| ファイル | 内容 |
|---|---|
| `demo/hello.b` | Hello, World |
| `demo/fib.b` | 再帰でフィボナッチ数 (0 から 10) |
| `demo/typeless.b` | 同じ値 65 を、数としても文字としても出す (型がない) |
| `demo/array.b` | ベクタ (配列) を作って、`!` で要素を読み書きする |
| `demo/coro.b` | コルーチン。呼ぶたびに続きから 1 つずつ値を返す |

## 動かした出力 (2026-12-02)

```
BCPL 32-bit Cintcode System (16 May 2026)
--- hello
Hello, World!
--- fib
fib(0) = 0
...
fib(10) = 55
--- typeless
same word: 65 and A
--- array
v!3 = 9
--- coro
got 1
got 2
got 3
got 4
got 5
```
