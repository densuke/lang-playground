# 収録用 (assets/run.cast)。待ち時間は目安で、録画後に retime-cast で台詞の尺へ合わせる。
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
