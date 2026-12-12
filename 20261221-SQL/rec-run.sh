# 収録用 (assets/run.cast)。待ち時間は目安で、録画後に retime-cast で台詞の尺へ合わせる。
# リタイムに使った値 (2026-12-13 の台詞の時刻に合わせた。調声後は台詞の時刻が動くので、動いたら合わせ直す):
#   python3 retime-cast.py run.cast 44.3 0.5 14.0 22.4 28.1 39.0
# 使い方: ./rec-all.sh <assets のパス> run
step() { printf '\n$ %s\n' "$1"; sleep 1.5; bash -c "$1"; sleep "$2"; }
clear_screen() { printf '\033[H\033[2J'; }
cp /work/*.sql /tmp/ && cd /tmp
clear_screen
step 'sqlite3 --version' 3.5
clear_screen
step 'cat hello.sql' 6
clear_screen
step 'sqlite3 :memory: < hello.sql' 6
clear_screen
step 'cat fib.sql' 9
clear_screen
step 'sqlite3 -header -column :memory: < fib.sql' 8
printf '\n$ '
