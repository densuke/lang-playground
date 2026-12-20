# Visual Basic (VB.NET) を試す (2026-12-28)

「古今東西 プログラミング言語紹介」2026-12-28 回の実験環境です。処理系は .NET SDK 10.0 (LTS) の Visual Basic コンパイラです。

**今日動かすのは VB.NET (.NET の版) です。クラシック VB (VB6) とは別物で、VB6 は動かしていません。**

## 使い方

```bash
./run.sh                                  # 対話シェル (bash) に入る
./run.sh dotnet --version
./run.sh bash -c 'cp -r /work /tmp/w && cd /tmp/w && dotnet run --project hello'
./run.sh bash -s < demo.sh                # 全部を順に実行する
```

`container` (macOS 26 の Apple container) / `docker` / `podman` のいずれかがあれば動きます。
`demo/` が `/work` に入ります。ビルドの生成物 (bin / obj) が `demo/` を汚さないよう、`/tmp` へコピーして使います。

## 処理系について

Microsoft の公式イメージ `mcr.microsoft.com/dotnet/sdk:10.0` を、マニフェスト (index) の digest で固定して使います。
.NET 10 は LTS です。.NET の最新は 11 ですが、今日は LTS の 10 を使います。動かして確かめたのは linux/arm64 だけです。
`10.0` タグは動くので、digest を固定しないと版が変わります。ベースは Ubuntu 24.04 です。

## 入っているもの

| ファイル | 内容 |
|---|---|
| `demo/hello/` | Hello, World |
| `demo/fib/` | `Function` と `For ... Next` でフィボナッチ数を 10 番目まで出す |
| `demo/events/` | `Event` / `RaiseEvent` / `WithEvents` / `Handles`。画面は無いが、ボタンにイベントを書く形は同じ |
| `demo/overflow/` | `Integer` の上限に 1 を足すと `OverflowException` になる |

## 動かした出力

2026-12-20、linux/arm64 の Ubuntu 24.04.5 (イメージ内)。`demo.sh` の出力です。

```
10.0.405                 (dotnet --version。ランタイム Microsoft.NETCore.App 10.0.16)
Hello, World!            (hello)
0 1 1 2 3 5 8 13 21 34 55  (fib)
Button clicked           (events)
2147483647 / OverflowException  (overflow)
```

`dotnet new console -lang VB` が作る `Program.vb` は `Imports System` から始まる `Module Program` です。
