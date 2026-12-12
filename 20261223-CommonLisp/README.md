# Common Lisp を試す (2026-12-23)

「古今東西 プログラミング言語紹介」2026-12-23 回の実験環境です。

## 使い方

```bash
./run.sh                                  # 対話シェル (bash) に入る
./run.sh sbcl --script /work/hello.lisp   # 1 本だけ動かす
./run.sh bash -c "$(cat demo.sh)"         # 全部を順に実行する
./run.sh sbcl                             # REPL に入る ((sb-ext:exit) で出る)
```

`container` (macOS 26 の Apple container) / `docker` / `podman` のいずれかがあれば動きます。
`demo/` が `/work` に入ります。

## 処理系について

`debian:trixie-slim` (Debian 13) を、マニフェストの digest で固定して使い、Debian のパッケージ `sbcl` を入れます
(SBCL 2.5.2、動かして確かめたのは linux/arm64 だけです)。**ベースのイメージは固定していますが、SBCL の版は
Debian のパッケージ任せです。** SBCL の公式サイトの最新は 2.6.11 (2026-11-29 リリース) で、この環境の版とは違います。

## 入っているもの

| ファイル | 内容 |
|---|---|
| `demo/hello.lisp` | Hello, World。`sbcl --script hello.lisp` |
| `demo/fib.lisp` | `defun` で書いたフィボナッチ。`(fib 10)` は 55 |
| `demo/macro.lisp` | `defmacro` で `while` を作り、`macroexpand-1` で展開を見る |
| `demo/make-exe.lisp` | `save-lisp-and-die` で実行ファイル `/tmp/hello` を作る |

## 動かした出力 (2026-12-12)

```
SBCL 2.5.2.debian
Hello, World!
55

(LOOP (UNLESS (< I 3) (RETURN))
      (INCF I))
i = 0
i = 1
i = 2
-rwxr-xr-x 1 lisp lisp 33230672 ... /tmp/hello   (この環境の値)
Hello, World!
```

`macroexpand-1` の結果が大文字なのは、読み込むときに名前を大文字にそろえる設定 (`:upcase`) のためです。
実行ファイルが大きいのは、Lisp の実行環境ごと入っているためです。

## 収録 (動画用)

`rec-all.sh <assets のパス>` で cast を 2 本録り、`retime-cast.py` で台詞の尺に合わせます。
`run.sh` は毎回 `container build` を呼ぶので、収録は構築済みのイメージ `lang-commonlisp` を直接動かします。
