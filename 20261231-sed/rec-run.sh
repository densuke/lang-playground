# 収録用 (assets/run.cast)。待ち時間は目安で、録画後に retime-cast で台詞の尺へ合わせる。
# リタイムに使った値 (2026-12-20 の trend.srt の台詞の時刻に合わせた。調声後は台詞の時刻が動くので、動いたら合わせ直す):
#   python3 retime-cast.py run.cast 36.0 0.5 9.9 15.3 19.7 27.6
# 使い方: ./rec-all.sh <assets のパス> run
step() { printf '\n$ %s\n' "$1"; sleep 1.5; bash -c "$1"; sleep "$2"; }
clear_screen() { printf '\033[H\033[2J'; }
cp /work/* /tmp/ && cd /tmp
clear_screen
step 'sed --version | head -n 1' 3.5
clear_screen
step 'cat greet.txt' 4
clear_screen
step "sed 's/world/sed/' greet.txt" 6
clear_screen
step 'cat list.txt' 5
clear_screen
step "sed -n '2,3p' list.txt" 6
printf '\n$ '
