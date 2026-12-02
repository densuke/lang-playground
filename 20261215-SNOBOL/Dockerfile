# SNOBOL の実験環境 (2026-12-15 「古今東西 プログラミング言語紹介」)
#
# 処理系は Phil Budne の CSNOBOL4 (SNOBOL4 の C 移植。BSD 系ライセンス) の 2.3.5 (2026-10-18)。
# Debian の apt には無いため、公式の配布 tar.gz を版固定で取得し、sha256 を検証してビルドする。
# ベースは debian:trixie-slim。マニフェスト (index) の digest で固定する。arm64 / amd64 の両方が配られている。
FROM debian:trixie-slim@sha256:a99cfc517144bc59b1978475ec53b46ecabec7e43635402ee5b77cc54cd1b20a AS build

ARG CSNOBOL4_VERSION=2.3.5
ARG CSNOBOL4_SHA256=07154314d458be00936b1dd8592a32be25d5b8fc27e6bf1b73ada904886e86e2

# hadolint ignore=DL3003,DL3008,DL4006
RUN <<'EOF_RUN'
    set -eux
    apt-get update
    apt-get install -y --no-install-recommends build-essential m4 curl ca-certificates
    curl -fsSL -o /tmp/snobol4.tar.gz "https://ftp.regressive.org/snobol4/snobol4-${CSNOBOL4_VERSION}.tar.gz"
    echo "${CSNOBOL4_SHA256}  /tmp/snobol4.tar.gz" | sha256sum -c -
    tar -xzf /tmp/snobol4.tar.gz -C /tmp
    cd "/tmp/snobol4-${CSNOBOL4_VERSION}"
    make
    make install
EOF_RUN

FROM debian:trixie-slim@sha256:a99cfc517144bc59b1978475ec53b46ecabec7e43635402ee5b77cc54cd1b20a AS runtime
COPY --from=build /usr/local /usr/local
ENV LANG=C.UTF-8
WORKDIR /work
CMD ["bash"]
