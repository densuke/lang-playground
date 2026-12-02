# 収録用 (assets/feature.cast)。ウィンドウは 80x24 (bef -d の表示が 79 桁 x 22 行を使う)。
# 待ち時間は目安で、録画後に retime-cast で台詞の尺へ合わせる。
# 使い方: ./rec-all.sh <assets のパス> feature  (rec-all.sh は feature のとき 80x24 で録る)
step() { printf '\n$ %s\n' "$1"; sleep 1.5; bash -c "$1"; sleep "$2"; }
clear_screen() { printf '\033[H\033[2J'; }
cd /work
clear_screen
step 'bef -q -d -y 60 -w /tmp/o count.bf' 3
clear_screen
step 'cat stairs.bf' 6
clear_screen
step 'bef -q -d -y 25 -w /tmp/o stairs.bf' 6
clear_screen
step 'bef funge98.bf' 8
printf '\n$ '
