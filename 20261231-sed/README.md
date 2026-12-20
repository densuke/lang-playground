# sed を試す (2026-12-31)

「古今東西 プログラミング言語紹介」2026-12-31 回の実験環境です。処理系は Debian 13 (trixie) に最初から入っている GNU sed です (apt の追加は無し)。

## 使い方

```bash
./run.sh                                       # 対話シェル (bash) に入る
./run.sh sed 's/world/sed/' greet.txt          # 1 コマンド実行する
./run.sh bash -s < demo.sh                     # 全部を順に実行する
```

`container` (macOS 26 の Apple container) / `docker` / `podman` のいずれかがあれば動きます。`demo/` が `/work` に入ります。

## 処理系について

GNU sed 4.9 です。macOS の sed は BSD 系で別物です。`--version` と `sed --posix` は GNU の機能です。
動かして確かめたのは linux/arm64 だけです。ベースイメージ `debian:trixie-slim` はマニフェストの digest で固定しています。

## 入っているもの

| ファイル | 内容 |
|---|---|
| `demo/greet.txt` | 入力 1 行 |
| `demo/list.txt` | 先頭がコメント行の 5 行 |
| `demo/nums.txt` | 桁区切りを入れる数 4 行 |
| `demo/comma.sed` | ラベルと `t` で繰り返し桁区切りを入れるスクリプト (POSIX の範囲) |

## 動かした出力 (2026-12-20)

linux/arm64 (Debian 13.8、`debian:trixie-slim` の digest 固定)。`dpkg -s sed` は 4.9-2+deb13u1。

```
$ sed --version | head -n 1
sed (GNU sed) 4.9
$ sed 's/world/sed/' greet.txt
hello, sed
$ sed -n '2,3p' list.txt
apple
banana
$ sed '/^#/d' list.txt
apple / banana / cherry / date
$ sed -n '1!G;h;$p' list.txt
date / cherry / banana / apple / # fruits
$ sed -f comma.sed nums.txt
1,234,567 / 1,000 / 999 / 12
$ sed -n '$=' list.txt
5
$ sed --posix -f comma.sed nums.txt            (--posix でも同じ出力)
$ sed --posix -n '1!G;h;$p' list.txt           (--posix でも同じ出力)
```

`--posix` で同じ出力になることは確かめましたが、それは「POSIX に適合している」ことの証明ではありません。
