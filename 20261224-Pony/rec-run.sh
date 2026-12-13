# 収録用 (assets/run.cast)。待ち時間は目安で、録画後に retime-cast で台詞の尺へ合わせる。
# リタイムに使った値 (2026-12-13 の台詞の時刻に合わせた。調声後は台詞の時刻が動くので、動いたら合わせ直す):
#   python3 retime-cast.py run.cast 36.2 0.5 7.4 21.2 29.3
# 使い方: ./rec-all.sh <assets のパス> run
step() { printf '\n$ %s\n' "$1"; sleep 1.5; sh -c "$1"; sleep "$2"; }
clear_screen() { printf '\033[H\033[2J'; }
cd /work
clear_screen
step 'ponyc --version' 3.5
clear_screen
step 'cat hello/main.pony' 8
clear_screen
step 'ponyc -V0 -o /tmp hello && /tmp/hello' 6
clear_screen
step 'ls -l /tmp/hello' 8
printf '\n$ '
