# 収録用 (assets/feature.cast)。待ち時間は目安で、録画後に retime-cast で台詞の尺へ合わせる。
# リタイムに使った値 (2026-12-13 の台詞の時刻に合わせた。調声後は台詞の時刻が動くので、動いたら合わせ直す):
#   python3 retime-cast.py feature.cast 54.4 0.5 17.8 21.0 28.0 36.0 45.2 47.4
# 使い方: ./rec-all.sh <assets のパス> feature
step() { printf '\n$ %s\n' "$1"; sleep 1.5; bash -c "$1"; sleep "$2"; }
clear_screen() { printf '\033[H\033[2J'; }
cd /work
clear_screen
step 'cat -A hi_commented.ws' 6
clear_screen
step 'tr -cd " \t\n" < hi_commented.ws | cmp - hi.ws && echo same' 4
clear_screen
step 'wspace hi_commented.ws' 4
clear_screen
step 'head -3 /opt/wspace-0.3/docs/tutorial.html | cut -c1-66' 6
clear_screen
step 'echo 5 | wspace /opt/wspace-0.3/docs/tutorial.html' 6
clear_screen
step 'head -4 /opt/wspace-0.3/examples/hanoi.ws | cat -A' 3
clear_screen
step 'echo 3 | wspace /opt/wspace-0.3/examples/hanoi.ws' 6
printf '\n$ '
