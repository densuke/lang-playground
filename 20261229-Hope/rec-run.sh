# 収録用 (assets/run.cast)。待ち時間は目安で、録画後に retime-cast で台詞の尺へ合わせる。
# リタイムに使った値: retime-cast.py run.cast 29.8 0.5 7.5 16.5 27.5 (MAIN3 33.4 秒に対し cast 32.8 秒。trend.srt の台詞に合わせた)
# 使い方: ./rec-all.sh <assets のパス> run
step() { printf '\n$ %s\n' "$1"; sleep 1.5; bash -c "$1"; sleep "$2"; }
clear_screen() { printf '\033[H\033[2J'; }
cd /work
clear_screen
step 'cat hello.hop' 5
clear_screen
step 'hope < hello.hop' 6
clear_screen
step 'cat fib.hop' 9
clear_screen
step 'hope < fib.hop' 8
printf '\n$ '
