# 収録用 (assets/feature.cast)。待ち時間は目安で、録画後に retime-cast で台詞の尺へ合わせる。
# リタイムに使った値 (2026-12-20 の trend.srt の台詞の時刻に合わせた。調声後は台詞の時刻が動くので、動いたら合わせ直す):
#   python3 retime-cast.py feature.cast 54.0 3.0 23.6 40.3 49.2
# 使い方: ./rec-all.sh <assets のパス> feature
step() { printf '\n$ %s\n' "$1"; sleep 1.5; bash -c "$1"; sleep "$2"; }
clear_screen() { printf '\033[H\033[2J'; }
cp /work/* /tmp/ && cd /tmp
clear_screen
step "sed -n '1!G;h;\$p' list.txt" 9
clear_screen
step 'cat comma.sed' 9
clear_screen
step 'sed -f comma.sed nums.txt' 8
clear_screen
step "sed -n '\$=' list.txt" 5
printf '\n$ '
