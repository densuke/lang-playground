# Hope の実験環境 (2026-12-29 「古今東西 プログラミング言語紹介」)
#
# 処理系は Ross Paterson による Hope インタプリタ (C 製)。保守されていないので、
# 現代の環境でビルドするための修正だけが入った dmbaturin/hope のコミット 94fc5a0 を、
# GitHub が配るアーカイブから取得し、sha256 を照合してビルドする。
# ベースイメージはマニフェスト (index) の digest で固定する。
FROM debian:trixie-slim@sha256:8aa5a7bf5a1955bddbe7d74fcdd0b91ab30e74362a8b73af672b0481b35b44a0 AS build

# hadolint ignore=DL3008
RUN apt-get update && apt-get install -y --no-install-recommends \
        build-essential bison curl ca-certificates \
    && rm -rf /var/lib/apt/lists/*

SHELL ["/bin/bash", "-o", "pipefail", "-c"]
WORKDIR /src
RUN <<'SH'
    set -eux
    curl -fsSL -o hope.tar.gz https://codeload.github.com/dmbaturin/hope/tar.gz/94fc5a09ff1e01ad0a8b6a4ee999414a5bad7f15
    echo "772a882b90170202a46075f853458cbbdd274c7503e8f9d9277ad2fb63abc718  hope.tar.gz" | sha256sum -c -
    tar xzf hope.tar.gz --strip-components=1
    CC="gcc -std=gnu89 -w" make install
SH

FROM debian:trixie-slim@sha256:8aa5a7bf5a1955bddbe7d74fcdd0b91ab30e74362a8b73af672b0481b35b44a0
COPY --from=build /usr/local /usr/local
WORKDIR /work
CMD ["bash"]
