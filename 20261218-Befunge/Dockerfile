# Befunge の実験環境 (2026-12-18 「古今東西 プログラミング言語紹介」esolang 枠)
#
# 作者 Chris Pressey の Befunge-93 リファレンス配布物 (version 2.25) に入っている参照インタープリタ bef (ANSI C) を使う。
# ソースは BSD 風ライセンスだが、配布物にはサンプル群 (再配布条件つき) も含まれるため、リポジトリには同梱せず、
# ビルド時に作者のサイトから取得して sha256 を検証してからビルドする。
# ベースは debian:trixie-slim (マニフェスト digest で固定)。
FROM debian:trixie-slim@sha256:a99cfc517144bc59b1978475ec53b46ecabec7e43635402ee5b77cc54cd1b20a AS build

ARG BEF_URL=https://catseye.tc/distfiles/befunge-93-2.25.zip
ARG BEF_SHA256=93a11fbc98d559f2bf9d862b9ffd2932cbe7193236036169812eb8e72fd69b19

# hadolint ignore=DL3008
RUN apt-get update && apt-get install -y --no-install-recommends \
        gcc libc6-dev make curl ca-certificates unzip \
    && rm -rf /var/lib/apt/lists/*

# hadolint ignore=DL4006
RUN <<'EOF2'
    set -eu
    curl -fsSL "$BEF_URL" -o /tmp/bef.zip
    echo "$BEF_SHA256  /tmp/bef.zip" | sha256sum -c -
    unzip -q /tmp/bef.zip -d /opt
    make -C /opt/befunge-93-2.25 bin/bef
    install -m 0755 /opt/befunge-93-2.25/bin/bef /usr/local/bin/bef
EOF2

FROM debian:trixie-slim@sha256:a99cfc517144bc59b1978475ec53b46ecabec7e43635402ee5b77cc54cd1b20a AS runtime
COPY --from=build /usr/local/bin/bef /usr/local/bin/bef
# 作者の配布物 (ドキュメントと例題) は、イメージの中だけに置く。
COPY --from=build /opt/befunge-93-2.25 /opt/befunge-93-2.25
ENV LANG=C.UTF-8 TERM=xterm
WORKDIR /work
CMD ["bash"]
