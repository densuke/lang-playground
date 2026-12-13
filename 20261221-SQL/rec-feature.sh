# 収録用 (assets/feature.cast)。待ち時間は目安で、録画後に retime-cast で台詞の尺へ合わせる。
# リタイムに使った値 (2026-12-13 の台詞の時刻に合わせた。調声後は台詞の時刻が動くので、動いたら合わせ直す):
#   python3 retime-cast.py feature.cast 49.9 0.5 8.0 14.1 26.0 33.3 37.0
# 使い方: ./rec-all.sh <assets のパス> feature
step() { printf '\n$ %s\n' "$1"; sleep 1.5; bash -c "$1"; sleep "$2"; }
clear_screen() { printf '\033[H\033[2J'; }
cp /work/*.sql /tmp/ && cd /tmp
clear_screen
step 'cat emp.sql' 8
clear_screen
step 'sqlite3 emp.db < emp.sql && echo ok' 3
clear_screen
step 'cat avg.sql' 8
clear_screen
step 'sqlite3 -header -column emp.db < avg.sql' 7
clear_screen
step 'cat null.sql' 8
clear_screen
step 'sqlite3 -header -column -nullvalue NULL emp.db < null.sql' 9
printf '\n$ '
