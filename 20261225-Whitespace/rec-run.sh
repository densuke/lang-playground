# 収録用 (assets/run.cast)。待ち時間は目安で、録画後に retime-cast で台詞の尺へ合わせる。
# リタイムに使った値 (台詞の時刻に合わせる。調声後は台詞の時刻が動くので、動いたら合わせ直す):
#   python3 retime-cast.py run.cast 28.0 3.4 8.3 15.5 25.0
# 使い方: ./rec-all.sh <assets のパス> run
step() { printf '\n$ %s\n' "$1"; sleep 1.5; bash -c "$1"; sleep "$2"; }
clear_screen() { printf '\033[H\033[2J'; }
cd /work
clear_screen
step 'cat hi.ws' 5
clear_screen
step 'wc -c hi.ws' 4
clear_screen
step 'cat -A hi.ws' 7
clear_screen
step 'wspace hi.ws' 5
printf '\n$ '
