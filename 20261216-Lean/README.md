# Lean を試す (2026-12-16)

「古今東西 プログラミング言語紹介」2026-12-16 回の実験環境です。

## 使い方

```bash
./run.sh                                  # 対話シェル (bash) に入る
./run.sh lean --run hello.lean            # 1 本だけ動かす
./run.sh lean zero_add.lean               # 証明を Lean に通す (通れば #check の結果だけが出る)
./run.sh bash -s < demo.sh                # 全部を順に実行する
```

`container` (macOS 26 の Apple container) / `docker` / `podman` のいずれかがあれば動きます。
`demo/` が `/work` に入ります。

## 処理系について

Lean 4.36.0 (2026-11-16 リリース。Apache-2.0) の公式配布 (GitHub Releases の `lean-4.36.0-linux_aarch64.tar.zst`、約 609 MB) を、
Dockerfile のビルド時に取得し、sha256 を検証して `/opt/lean` に入れます。ベースは Debian 13 (trixie-slim) をマニフェストの digest で固定しています。
Mathlib は使いません。標準ライブラリ (コア) だけで書ける証明に絞っています。
初回のビルドは取得と展開で数分かかり、イメージは約 3 GB になります。
動かして確かめたのは linux/arm64 の 4.36.0 だけです。

## 入っているもの

| ファイル | 内容 |
|---|---|
| `demo/hello.lean` | Hello, World。`lean --run hello.lean` |
| `demo/zero_add.lean` | `0 + n = n` を n についての帰納法で示す。`#check` と `#print axioms` で結果を見る |
| `demo/wrong.lean` | 帰納法の最後の 1 手を `skip` にしたもの。`unsolved goals` で止まる (終了コード 1) |
| `demo/wrong2.lean` | `rfl` で `0 + n = n` を示そうとしたもの。`Tactic rfl failed` で止まる (終了コード 1) |
| `demo/add_comm.lean` | `a + b = b + a` を `omega` で示す |
| `demo/list_length.lean` | `(xs ++ ys).length = xs.length + ys.length` を帰納法と `simp` で示す |

## 動かした出力 (2026-12-02)

```
Lean (version 4.36.0, aarch64-unknown-linux-gnu, commit 611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9, Release)
Hello, World!
my_zero_add (n : Nat) : 0 + n = n
'my_zero_add' does not depend on any axioms
wrong.lean:5:14: error: unsolved goals
case succ
k : Nat
ih : 0 + k = k
⊢ 0 + (k + 1) = k + 1
my_add_comm (a b : Nat) : a + b = b + a
my_length_append (xs ys : List Nat) : (xs ++ ys).length = xs.length + ys.length
```

`bash -s < demo.sh` の全体は終了コード 0、所要およそ 4 秒 (イメージ取得済み・コンテナ起動を含む)。
