# 収録用 (assets/feature.cast)。待ち時間は目安で、録画後に retime-cast で台詞の尺へ合わせる。
# 使い方: ./rec-all.sh <assets のパス> feature
step() { printf '\n$ %s\n' "$1"; sleep 1.5; bash -c "$1"; sleep "$2"; }
clear_screen() { printf '\033[H\033[2J'; }
cd /work
clear_screen
step 'cat date.sno' 10
clear_screen
step 'snobol4 date.sno' 6
clear_screen
step 'cat expr.sno' 12
clear_screen
step 'cat formulas.txt' 4
clear_screen
step 'snobol4 expr.sno < formulas.txt' 8
printf '\n$ '
