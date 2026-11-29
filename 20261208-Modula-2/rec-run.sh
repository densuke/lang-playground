# 収録用 (assets/run.cast)。待ち時間は目安で、録画後に retime-cast で台詞の尺へ合わせる。
# 使い方: ./rec-all.sh <assets のパス> run
step() { printf '\n$ %s\n' "$1"; sleep 1.5; bash -c "$1"; sleep "$2"; }
clear_screen() { printf '\033[H\033[2J'; }
cd /work
clear_screen
step 'gm2 --version | head -1' 3.5
clear_screen
step 'cat Hello.mod' 8
clear_screen
step 'gm2 -o /tmp/Hello Hello.mod && /tmp/Hello' 6
clear_screen
step 'gm2 -o /tmp/Fib Fib.mod && /tmp/Fib' 8
printf '\n$ '
