# Oz を試す (2026-12-10)

「古今東西 プログラミング言語紹介」2026-12-10 回の実験環境です。

## 使い方

```bash
./run.sh                                  # 対話シェル (bash) に入る
./run.sh bash -c 'cd /work && ozc -c hello.oz -o /tmp/hello.ozf && ozengine /tmp/hello.ozf'
./run.sh bash -s < demo.sh                # 全部を順に実行する
```

Oz は「`ozc` でコンパイル (`.ozf` ができる) → `ozengine` で実行」です。
`container` (macOS 26 の Apple container) / `docker` / `podman` のいずれかがあれば動きます。
`demo/` が `/work` に入ります。

**初回のビルドに約 10 分かかります** (Mozart をソースからビルドするため。2 回目以降はキャッシュが効きます)。

## 処理系について

Mozart Programming System 2 (Oz 3 のオープンソース実装。BSD-2-Clause) を、**ソースからビルド**します。
Debian / Ubuntu の標準パッケージには無く、公式のリリース (v2.0.1、2018 年) の配布物は x86_64 向けだけです。
arm64 への対応は 2026-11-12 に master へ入った (リリースはまだ) ので、そのコミットを固定して使います。

| 項目 | 固定のしかた |
|---|---|
| ベースイメージ | `debian:trixie-slim` の index digest |
| Mozart のソース | `mozart/mozart2` のコミット `9053bd411a980a23283ff4564ee39a7ab9fd5b58` (v2.0.1 から 65 コミット後) |
| JDK (ビルド時のみ) | Eclipse Temurin 17.0.21.1+2 の tar.gz を sha256 で検証 |

ブートコンパイラ (Scala / sbt) は JDK 21 では動かないため、17 を使っています。
apt のパッケージ版 (g++・Boost など) は固定していません。

動かして確かめたのは **linux/arm64** の上のものだけです。amd64 用の JDK の sha256 も書いてありますが、
amd64 では動かしていません。

## 入っているもの

| ファイル | 内容 |
|---|---|
| `demo/version.oz` | 版と OS を表示する |
| `demo/hello.oz` | Hello, World |
| `demo/fib.oz` | フィボナッチ (`{Fib 10}` は 55) |
| `demo/bind.oz` | 変数は一度しか束縛できない。2 回目は失敗する |
| `demo/dataflow.oz` | 値が入るまで、読む側のスレッドが待つ |
| `demo/stream.oz` | 数を作るスレッドと 2 乗にするスレッドをリストでつなぐ |
| `demo/lazy.oz` | `fun lazy` で無限のリストの先頭だけ取る |

## 動かした出力 (2026-11-29)

```
--- version
Oz 2.0.1+build.65.9053bd41
linux aarch64
--- hello
Hello, World!
--- fib
55
--- bind (1 回しか束縛できない)
X は 1
2 回目の束縛は失敗した
--- dataflow (束縛されるまで待つ)
先にこちらが出る
X は 42
--- stream (流れを 2 本つなぐ)
1
4
9
16
25
--- lazy (必要になるまで計算しない)
1 2 3
```

## メモ

- Mozart 2 には、制約 (`FD`) のライブラリが入っていません (`import FD` はリンクに失敗します)。
- `bind.oz` で `X = 1` と `X = 2` を直接書くと、実行の前にコンパイルが止まります。実行時に失敗させるため、
  2 回目の値は関数 `{Next}` 経由で渡しています。
- `ozc -x` で作る実行ファイルは、この環境では動きませんでした。`ozc -c` と `ozengine` を使います。
