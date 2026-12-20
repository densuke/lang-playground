# Visual Basic の実験環境 (2026-12-28 「古今東西 プログラミング言語紹介」)
#
# 処理系は .NET SDK 10.0 (LTS) の Visual Basic コンパイラ。ここで動かすのは VB.NET で、
# クラシック VB (VB6) ではない。VB6 は Windows 専用なので動かさない。
# ベースイメージ mcr.microsoft.com/dotnet/sdk:10.0 はマニフェスト (index) の digest で固定する。
FROM mcr.microsoft.com/dotnet/sdk:10.0@sha256:75e4e163eab3277548a21815b44d3ac4aef3ecfd86150ab7543ba9074555dc2e

# テレメトリを送らない。初回起動のあいさつも出さない。
ENV DOTNET_CLI_TELEMETRY_OPTOUT=1 \
    DOTNET_NOLOGO=1 \
    DOTNET_SKIP_FIRST_TIME_EXPERIENCE=1

WORKDIR /work
CMD ["bash"]
