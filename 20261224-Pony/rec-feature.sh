# 収録用 (assets/feature.cast)。待ち時間は目安で、録画後に retime-cast で台詞の尺へ合わせる。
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
