# APL を試す (2026-12-22)

「古今東西 プログラミング言語紹介」2026-12-22 回の実験環境です。

## 使い方

```bash
./run.sh                                  # 対話シェル (bash) に入る
./run.sh apl -s -f /work/hello.apl        # 1 本だけ動かす
./run.sh bash -s < demo.sh                # 全部を順に実行する
```

`container` (macOS 26 の Apple container) / `docker` / `podman` のいずれかがあれば動きます。
`demo/` が `/work` に入ります。初回は GNU APL をソースからビルドするので、数分かかります。

## 処理系について

**GNU APL 2.0** (GPL v3)。Debian trixie に apl パッケージが無いので、ftp.gnu.org の
`apl-2.0.tar.gz` を sha256 で確かめてソースからビルドします。ベースイメージは
`debian:trixie-slim` を digest で固定しています。動かして確かめたのは linux/arm64 だけです。

Dyalog APL は個人・非商用なら無償ですが、商用や再配布 (同梱) に条件があるので使いません。

APL の記号はふつうのキーボードにないため、この環境ではファイルに書いたコードを
`apl -s -f ファイル` (スクリプトモード) で実行します。各ファイルの最後の `)OFF` で終了します。

## 入っているもの

| ファイル | 内容 |
|---|---|
| `demo/hello.apl` | Hello, World |
| `demo/iota.apl` | `⍳` (1 から数える並び)・`+/` (足し込み)・`2×⍳5`・`⍴` (大きさ) |
| `demo/order.apl` | 式は右から左へ読む。`10-3-2` は 9、`2×3+4` は 14 |
| `demo/primes.apl` | 50 までの素数を 1 行で出す (外積 `∘.` と余り) |
| `demo/table.apl` | 外積 `∘.×` で 5 かける 5 の表 |
| `demo/stats.apl` | 平均・逆順 `⌽`・並べ替え `x[⍋x]`・階乗 `×/⍳10` |

## 動かした出力 (2026-12-12)

```
Project:        GNU APL
Version / SVN:  2.0 / SVN: no-svnversion
Hello, World!
1 2 3 4 5 6 7 8 9 10 / 55 / 2 4 6 8 10 / 10
9 / 14
2 3 5 7 11 13 17 19 23 29 31 37 41 43 47
1  2  3  4  5 ... (5x5 の表)
3.875 / 6 2 9 5 1 4 1 3 / 1 1 2 3 4 5 6 9 / 3628800
```
