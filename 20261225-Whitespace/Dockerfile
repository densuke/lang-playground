# Whitespace の実験環境 (2026-12-25 「古今東西 プログラミング言語紹介」esolang 枠)
#
# 作者 Edwin Brady と Chris Morris が公開した、公式の処理系 (Haskell 製) を 2 つ使う。
#   wspace     0.3 (2004-05-04 の tarball。公式サイトの最新版。stack の copy / slide 命令が加わった)
#   wspace-02  0.2 (2003 年の版。tarball の日付は 2003-03-31)
# 配布元 (Durham 大学 CompSoc のサイト) はすでに無いので、Internet Archive が保存した tarball を取得し、
# sha256 を検証してからビルドする。ソースは GPL v2 以降。
# 当時の GHC 5.02 向けのソースなので、現在の GHC では 2 か所だけ import を直す (下の sed)。
# なお 0.3 の tarball の起動表示は、中身が 0.3 でも "wspace 0.2" のままになっている。
# ベースは debian:trixie-slim (マニフェスト digest で固定)。
FROM debian:trixie-slim@sha256:a99cfc517144bc59b1978475ec53b46ecabec7e43635402ee5b77cc54cd1b20a AS build

ARG WS03_URL=https://web.archive.org/web/20100212214517id_/http://compsoc.dur.ac.uk/whitespace/downloads/wspace-0.3.tgz
ARG WS03_SHA256=53e47bf05df991c1d0f88a75cf5208bfc42d42b87f8fe3e8ee6a05ac78544a73
ARG WS02_URL=https://web.archive.org/web/20031206072906id_/http://compsoc.dur.ac.uk/whitespace/wspace.tgz
ARG WS02_SHA256=5c8de0f6c783b0280d12f999f4435338a8dbc1ea226ea6478060e17c1929c142

# hadolint ignore=DL3008
RUN apt-get update && apt-get install -y --no-install-recommends \
        ghc curl ca-certificates \
    && rm -rf /var/lib/apt/lists/*

# hadolint ignore=DL4006
RUN <<'EOF2'
    set -eu
    build() {  # build <版> <URL> <sha256> <実行ファイル名>
        curl -fsSL --retry 5 --retry-delay 5 "$2" -o "/tmp/ws-$1.tgz"
        echo "$3  /tmp/ws-$1.tgz" | sha256sum -c -
        mkdir -p "/opt/wspace-$1"
        tar xzf "/tmp/ws-$1.tgz" -C "/opt/wspace-$1" --strip-components=1
        # 古い import 名を今の名前へ。ほかは原本のまま。
        sed -i 's/^import IO$/import System.IO/' "/opt/wspace-$1/VM.hs"
        sed -i 's/^import System(getArgs)$/import System.Environment (getArgs)/' "/opt/wspace-$1/main.hs"
        ghc -O -i"/opt/wspace-$1" -outputdir "/tmp/ghc-out-$1" -o "/usr/local/bin/$4" "/opt/wspace-$1/main.hs"
    }
    build 0.3 "$WS03_URL" "$WS03_SHA256" wspace
    build 0.2 "$WS02_URL" "$WS02_SHA256" wspace-02
EOF2

FROM debian:trixie-slim@sha256:a99cfc517144bc59b1978475ec53b46ecabec7e43635402ee5b77cc54cd1b20a AS runtime
# hadolint ignore=DL3008
RUN apt-get update && apt-get install -y --no-install-recommends libgmp10 libffi8 libnuma1 xxd \
    && rm -rf /var/lib/apt/lists/*
COPY --from=build /usr/local/bin/wspace /usr/local/bin/wspace-02 /usr/local/bin/
# 作者の配布物 (ソースと例題と、実行できるチュートリアル docs/tutorial.html) は、イメージの中だけに置く。
COPY --from=build /opt/wspace-0.3 /opt/wspace-0.3
COPY --from=build /opt/wspace-0.2 /opt/wspace-0.2
ENV LANG=C.UTF-8 TERM=xterm
WORKDIR /work
CMD ["bash"]
