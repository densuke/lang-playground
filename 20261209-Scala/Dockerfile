# Scala の実験環境 (2026-12-09 「古今東西 プログラミング言語紹介」)
#
# JDK は公式イメージ eclipse-temurin (Docker Official Image) の 25-jdk-noble (Ubuntu 24.04)。
# マニフェスト (index) の digest で固定する (2026-11-20 更新のタグ。arm64 / amd64 の両方が配られている)。
FROM eclipse-temurin:25-jdk-noble@sha256:4ddc1a8bdaf283421df5487411aff10b797ccf1e06a339041005114c8f489b5c AS runtime

# Scala 3.10.1 (2026-11-11 リリース) の公式配布 (GitHub Releases) を、sha256 を確かめて入れる。
ARG SCALA_VERSION=3.10.1
ARG SCALA_SHA256_ARM64=dd352acf3b66d166252ac027dfd9e4a29f33ca9fb1c16494476b58ca9d64b67c
ARG SCALA_SHA256_AMD64=54e644dc759b86d0d8124e1b9d91f0dfaf19935c5d1d4199cde48b873c3ee64d

ENV LANG=C.UTF-8
ENV PATH=/opt/scala/bin:$PATH
# hadolint ignore=DL3008
RUN <<EOS
    set -eu
    apt-get update
    apt-get install -y --no-install-recommends curl ca-certificates
    rm -rf /var/lib/apt/lists/*
    case "$(dpkg --print-architecture)" in
        arm64) arch=aarch64; sha="$SCALA_SHA256_ARM64" ;;
        amd64) arch=x86_64;  sha="$SCALA_SHA256_AMD64" ;;
        *) echo "未対応のアーキテクチャ" >&2; exit 1 ;;
    esac
    file="scala3-${SCALA_VERSION}-${arch}-pc-linux.tar.gz"
    curl -fsSL -o "/tmp/$file" "https://github.com/scala/scala3/releases/download/${SCALA_VERSION}/$file"
    printf '%s  %s\n' "$sha" "/tmp/$file" > /tmp/scala.sha256
    sha256sum -c /tmp/scala.sha256
    mkdir -p /opt/scala
    tar -xzf "/tmp/$file" -C /opt/scala --strip-components=1
    rm "/tmp/$file" /tmp/scala.sha256
EOS

# 初回起動の依存ダウンロードが収録に写らないよう、ビルド時に一度コンパイルして温めておく。
RUN <<EOS
    set -eu
    mkdir /tmp/warm
    printf '@main def warm(): Unit = println("warm")\n' > /tmp/warm/warm.scala
    scala run /tmp/warm/warm.scala
    rm -r /tmp/warm
EOS

WORKDIR /work
CMD ["bash"]
