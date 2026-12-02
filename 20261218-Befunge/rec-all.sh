#!/usr/bin/env bash
# cast を 2 本とも録る。run.sh が毎回呼ぶ container build を避けるため、
# 構築済みのイメージ lang-befunge を直接 container run で動かす。
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
out="${1:?出力先の assets ディレクトリ}"
shift
for name in ${@:-run feature}; do
    # bef -d の表示 (79 桁 x 22 行) が入る feature だけ 80x24、ほかは 68x16。
    size=68x16; [ "$name" = feature ] && size=80x24
    asciinema rec --overwrite --idle-time-limit 25 --window-size $size \
        -c "container run --rm -it -v $here/demo:/work lang-befunge bash -c \"\$(cat $here/rec-$name.sh)\"" \
        "$out/$name.cast"
done
