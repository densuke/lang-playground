# 収録用 (assets/run.cast)。待ち時間は目安で、録画後に retime-cast で台詞の尺へ合わせる。
# リタイムに使った値 (2026-12-20 の台詞の時刻に合わせた。調声後は台詞の時刻が動くので、動いたら合わせ直す):
#   python3 retime-cast.py run.cast 43.0 0.5 14.0 21.7 25.9 36.5
# 使い方: ./rec-all.sh <assets のパス> run
step() { printf '\n$ %s\n' "$1"; sleep 1.5; bash -c "$1"; sleep "$2"; }
clear_screen() { printf '\033[H\033[2J'; }
# 収録前に復元とビルドを済ませる (最初の画面消去より前は retime-cast が捨てる)
cp -r /work /tmp/w && cd /tmp/w
for d in hello fib events overflow; do dotnet build "$d" -v q -nologo > /dev/null 2>&1; done
clear_screen
step 'dotnet --version' 3.5
clear_screen
step 'cat hello/Program.vb' 6
clear_screen
step 'dotnet run --project hello --no-build' 6
clear_screen
step 'cat fib/Program.vb' 9
clear_screen
step 'dotnet run --project fib --no-build' 8
printf '\n$ '
