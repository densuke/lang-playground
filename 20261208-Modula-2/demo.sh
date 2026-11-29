# コンテナ内で bash -s に流して使う。実行ファイルは /tmp へ出す (demo/ を汚さない)
set -u
cd /work
gm2 --version | head -1
echo "--- hello"; gm2 -o /tmp/Hello Hello.mod && /tmp/Hello
echo "--- fib (手続きと再帰)"; gm2 -o /tmp/Fib Fib.mod && /tmp/Fib
echo "--- stack (定義モジュールと実装モジュールを分けて作る)"
gm2 -c Stack.mod -o /tmp/Stack.o && gm2 -o /tmp/UseStack UseStack.mod /tmp/Stack.o && /tmp/UseStack
echo "--- range (-fsoft-check-all なし: 検査されずに最後まで動く)"; gm2 -o /tmp/Range0 Range.mod && /tmp/Range0
echo "--- range (-fsoft-check-all あり: 範囲の外で止まる)"; gm2 -fsoft-check-all -o /tmp/Range Range.mod && /tmp/Range
echo "--- coroutine (TRANSFER で制御を渡す)"; gm2 -o /tmp/Coroutine Coroutine.mod && /tmp/Coroutine
