# 収録用 (assets/feature.cast)。待ち時間は目安で、録画後に retime-cast で台詞の尺へ合わせる。
# 使い方: ./rec-all.sh <assets のパス> feature
step() { printf '\n$ %s\n' "$1"; sleep 1.5; bash -c "$1"; sleep "$2"; }
clear_screen() { printf '\033[H\033[2J'; }
cd /work
clear_screen
step 'cat zero_add.lean' 12
clear_screen
step 'lean zero_add.lean' 9
clear_screen
step 'tail -n 2 wrong.lean' 7
clear_screen
step 'lean wrong.lean' 12
clear_screen
step 'tail -n 2 wrong2.lean && lean wrong2.lean' 12
clear_screen
step 'cat add_comm.lean && lean add_comm.lean' 9
clear_screen
step 'cat list_length.lean && lean list_length.lean' 10
printf '\n$ '
