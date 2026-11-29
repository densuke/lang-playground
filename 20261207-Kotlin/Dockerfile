# Kotlin の実験環境 (2026-12-07 「古今東西 プログラミング言語紹介」)
#
# JDK は Eclipse Temurin 25 (LTS、Ubuntu 24.04 noble 版の公式イメージ)。arm64 / amd64 の両方が配られている。
# マニフェスト (index) の digest で固定する。
FROM eclipse-temurin:25-jdk-noble@sha256:4ddc1a8bdaf283421df5487411aff10b797ccf1e06a339041005114c8f489b5c AS runtime

# Kotlin コンパイラは JetBrains の公式配布 (GitHub Releases の kotlin-compiler zip) を版固定で取得し、sha256 を検証する。
ARG KOTLIN_VERSION=2.4.21
ARG KOTLIN_SHA256=7cc140e76daf416a0424a5557f99afd7ca89ebd463ea1101261e3e01c33e75cd

# hadolint ignore=DL3008,DL4006
RUN <<'EOF_RUN'
    set -eux
    apt-get update
    apt-get install -y --no-install-recommends unzip ca-certificates curl
    curl -fsSL -o /tmp/kotlin.zip "https://github.com/JetBrains/kotlin/releases/download/v${KOTLIN_VERSION}/kotlin-compiler-${KOTLIN_VERSION}.zip"
    echo "${KOTLIN_SHA256}  /tmp/kotlin.zip" | sha256sum -c -
    unzip -q /tmp/kotlin.zip -d /opt
    rm /tmp/kotlin.zip
    apt-get purge -y unzip
    rm -rf /var/lib/apt/lists/*
EOF_RUN

ENV PATH="/opt/kotlinc/bin:${PATH}" LANG=C.UTF-8
WORKDIR /work
CMD ["bash"]
