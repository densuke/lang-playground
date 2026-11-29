# FALSE の実験環境 (2026-12-11 「古今東西 プログラミング言語紹介」esolang 枠)
#
# 作者 Wouter van Oortmerssen 本人が配っている portable interpreter (false_int.c、1993 年の著作表示) を使う。
# 原典のコンパイラは Amiga (68000) 専用。配布物の頒布条件は "Freeware" とあるだけで再配布の許諾が明記されていないため、
# リポジトリには同梱せず、ビルド時に作者のサイトから取得して sha256 を検証してからビルドする。
# ベースは debian:trixie-slim (マニフェスト digest で固定)。
FROM debian:trixie-slim@sha256:a99cfc517144bc59b1978475ec53b46ecabec7e43635402ee5b77cc54cd1b20a AS build

ARG FALSE_URL=https://strlen.com/files/lang/false/False12b.zip
ARG FALSE_SHA256=782ac8e06f49dc5dc599f9fffc7fd073860e5bd92d0bd8bdafadc388bc263b2f

# hadolint ignore=DL3008
RUN apt-get update && apt-get install -y --no-install-recommends \
        gcc libc6-dev curl ca-certificates unzip \
    && rm -rf /var/lib/apt/lists/*

# hadolint ignore=DL4006
RUN <<'EOF'
    set -eu
    curl -fsSL "$FALSE_URL" -o /tmp/false.zip
    echo "$FALSE_SHA256  /tmp/false.zip" | sha256sum -c -
    unzip -p /tmp/false.zip False12b/false_int.c > /tmp/false_int.c
    # 作者の例題とマニュアルは、イメージの中だけに展開する (リポジトリには入れない)。
    unzip -q /tmp/false.zip 'False12b/examples/*' False12b/false.doc -d /opt
    # 原典の cm マクロはキャストへの代入 (GCC 4 以降は不可) を使っている。同じ意味のまま、型の置き場を変数 t1 にする。
    sed -i 's/pa(b,((X)tt))pop(d,(X)tt)/pa(b,t1)pop(d,t1)/' /tmp/false_int.c
    gcc -w -O2 -o /usr/local/bin/false-int /tmp/false_int.c
EOF

FROM debian:trixie-slim@sha256:a99cfc517144bc59b1978475ec53b46ecabec7e43635402ee5b77cc54cd1b20a AS runtime
COPY --from=build /usr/local/bin/false-int /usr/local/bin/false-int
COPY --from=build /opt/False12b /opt/False12b
ENV LANG=C.UTF-8
WORKDIR /work
CMD ["bash"]
