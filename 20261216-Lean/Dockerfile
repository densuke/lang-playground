# Lean 4 の実験環境 (2026-12-16 「古今東西 プログラミング言語紹介」)
#
# ベースは Debian 13 (trixie-slim)。マニフェスト (index) の digest で固定する (2026-11-24 更新のタグ。arm64 / amd64 の両方が配られている)。
FROM debian:trixie-slim@sha256:8aa5a7bf5a1955bddbe7d74fcdd0b91ab30e74362a8b73af672b0481b35b44a0 AS runtime

# Lean 4.36.0 (2026-11-16 リリース) の公式配布 (GitHub Releases の linux_aarch64 tar.zst) を版固定で取得し、sha256 を検証する。
# Mathlib は使わない。標準ライブラリ (コア) だけで書ける証明に絞る。
ARG LEAN_VERSION=4.36.0
ARG LEAN_SHA256=35471998152191ef809418ce5bf61f8fc5f209e5e3be05b48bdc4949fdb3e726

# hadolint ignore=DL3008,DL4006
RUN <<'EOF_RUN'
    set -eux
    apt-get update
    apt-get install -y --no-install-recommends curl ca-certificates zstd
    curl -fsSL -o /tmp/lean.tar.zst "https://github.com/leanprover/lean4/releases/download/v${LEAN_VERSION}/lean-${LEAN_VERSION}-linux_aarch64.tar.zst"
    echo "${LEAN_SHA256}  /tmp/lean.tar.zst" | sha256sum -c -
    mkdir -p /opt/lean
    tar --zstd -xf /tmp/lean.tar.zst -C /opt/lean --strip-components=1
    rm /tmp/lean.tar.zst
    apt-get purge -y zstd
    rm -rf /var/lib/apt/lists/*
EOF_RUN

ENV PATH="/opt/lean/bin:${PATH}" LANG=C.UTF-8
WORKDIR /work
CMD ["bash"]
