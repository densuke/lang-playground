# 収録用 (assets/feature.cast)。待ち時間は目安で、録画後に retime-cast で台詞の尺へ合わせる。
# 使い方: ./rec-all.sh <assets のパス> feature
step() { printf '\n$ %s\n' "$1"; sleep 1.5; bash -c "$1"; sleep "$2"; }
clear_screen() { printf '\033[H\033[2J'; }
cd /work
clear_screen
step 'cat typeless.b' 9
clear_screen
step 'bcpl-run typeless.b' 7
clear_screen
step 'cat coro.b' 11
clear_screen
step 'bcpl-run coro.b' 9
printf '\n$ '
