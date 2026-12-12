# 収録用 (assets/feature.cast)。待ち時間は目安で、録画後に retime-cast で台詞の尺へ合わせる。
# リタイムに使った値 (2026-12-13 の台詞の時刻に合わせた。調声後は台詞の時刻が動くので、動いたら合わせ直す):
#   python3 retime-cast.py feature.cast 54.6 0.5 20.0 36.6 41.5
# 使い方: ./rec-all.sh <assets のパス> feature
step() { printf '\n$ %s\n' "$1"; sleep 1.5; sh -c "$1"; sleep "$2"; }
clear_screen() { printf '\033[H\033[2J'; }
cd /work
clear_screen
step 'cat race/main.pony' 8
clear_screen
step 'ponyc -V0 -o /tmp race; echo "exit: $?"' 8
clear_screen
step "diff race/main.pony share/main.pony | grep '^[-+] '" 8
clear_screen
step 'ponyc -V0 -o /tmp share && /tmp/share' 8
printf '\n$ '
