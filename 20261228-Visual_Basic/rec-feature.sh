# 収録用 (assets/feature.cast)。待ち時間は目安で、録画後に retime-cast で台詞の尺へ合わせる。
# リタイムに使った値 (2026-12-20 の台詞の時刻に合わせた。調声後は台詞の時刻が動くので、動いたら合わせ直す):
#   python3 retime-cast.py feature.cast 49.5 7.0 16.8 24.5 31.4 40.8
# 使い方: ./rec-all.sh <assets のパス> feature
step() { printf '\n$ %s\n' "$1"; sleep 1.5; bash -c "$1"; sleep "$2"; }
clear_screen() { printf '\033[H\033[2J'; }
# 収録前に復元とビルドを済ませる (最初の画面消去より前は retime-cast が捨てる)
cp -r /work /tmp/w && cd /tmp/w
for d in hello fib events overflow; do dotnet build "$d" -v q -nologo > /dev/null 2>&1; done
clear_screen
step 'cat events/Button.vb' 6
clear_screen
step 'cat events/Program.vb' 7
clear_screen
step 'dotnet run --project events --no-build' 6
clear_screen
step 'cat overflow/Program.vb' 8
clear_screen
step 'dotnet run --project overflow --no-build' 9
printf '\n$ '
