# Modula-2 を試す (2026-12-08)

「古今東西 プログラミング言語紹介」2026-12-08 回の実験環境です。

## 使い方

```bash
./run.sh                                  # 対話シェル (bash) に入る
./run.sh gm2 --version                    # 版を見る
./run.sh bash -c 'cd /work && gm2 -o /tmp/Hello Hello.mod && /tmp/Hello'
./run.sh bash -s < demo.sh                # 全部を順に実行する
```

`container` (macOS 26 の Apple container) / `docker` / `podman` のいずれかがあれば動きます。
`demo/` が `/work` に入ります。

## 処理系について

GNU Modula-2 (gm2) 14.2.0 を使います。GCC の一部で、GCC 13 から本体に入りました。
Debian 13 (trixie) の `gm2` パッケージ (gm2 4:14.2.0-1・gm2-14 14.2.0-19) を、
`debian:trixie-slim` (マニフェストの digest で固定) に apt で入れています。
arm64 / amd64 の両方のイメージがありますが、動かして確かめたのは linux/arm64 だけです。

macOS に直接入れる方法は確かめていません (Homebrew の gcc には Modula-2 が含まれません)。

## 入っているもの

| ファイル | 内容 |
|---|---|
| `demo/Hello.mod` | Hello, World |
| `demo/Fib.mod` | 手続きと再帰。0 から 10 番目のフィボナッチ数 |
| `demo/Stack.def` / `Stack.mod` / `UseStack.mod` | 定義モジュールと実装モジュールを分け、主プログラムから使う |
| `demo/Range.mod` | 範囲型 `Digit = [0..9]` に 12 を入れる。`-fsoft-check-all` を付けると実行時に止まる (付けないと検査されず、そのまま最後まで動く) |
| `demo/Coroutine.mod` | `NEWPROCESS` と `TRANSFER` で、親と子が制御を渡し合う |

## 分割コンパイルのつまずき

`gm2 UseStack.mod Stack.mod` と並べるだけだと、どちらにも `main` ができてリンクに失敗します。
実装モジュールを先にオブジェクトにして、主プログラムとつなぎます。

```bash
gm2 -c Stack.mod -o /tmp/Stack.o
gm2 -o /tmp/UseStack UseStack.mod /tmp/Stack.o
```

## 動かした出力 (2026-11-29)

```
gm2 (Debian 14.2.0-19) 14.2.0
Hello, World!
   0   1   1   2   3   5   8  13  21  34  55
depth 3
30
20
Digit に 12 を入れます
ここには来ません          (-fsoft-check-all なし)
Digit に 12 を入れます
Range.mod:15:4: In program module Range
Range.mod:15:4:assignment will cause a range error, as the runtime instance value of ‘Digit’ does not overlap with the type ‘INTEGER’
parent 0
child  1
parent 1
child  2
parent 2
child  3
done
```

`-fsoft-check-all` を付けずに動かした場合は、範囲の検査が働かず、`ここには来ません` まで出て終了します (gm2 14.2.0 で確認)。
