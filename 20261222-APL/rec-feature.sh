# 収録用 (assets/feature.cast)。待ち時間は目安で、録画後に retime-cast で台詞の尺へ合わせる。
# リタイムに使った値 (2026-12-13 の台詞の時刻に合わせた。調声後は台詞の時刻が動くので、動いたら合わせ直す):
#   python3 retime-cast.py feature.cast 68.2 0.5 3.3 11.5 33.5 40.6 45.8 50.0 55.5
# 使い方: ./rec-all.sh <assets のパス> feature
step() { printf '\n$ %s\n' "$1"; sleep 1.5; bash -c "$1"; sleep "$2"; }
clear_screen() { printf '\033[H\033[2J'; }
cd /work
clear_screen
step 'cat order.apl' 5
clear_screen
step 'apl -s -f order.apl' 7
clear_screen
step 'cat primes.apl' 8
clear_screen
step 'apl -s -f primes.apl' 6
clear_screen
step 'cat table.apl' 5
clear_screen
step 'apl -s -f table.apl' 6
clear_screen
step 'cat stats.apl' 8
clear_screen
step 'apl -s -f stats.apl' 8
printf '\n$ '
