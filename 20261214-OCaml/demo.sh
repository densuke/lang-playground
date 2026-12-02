# コンテナ内で bash -s に流して使う。生成物は /tmp へ出す (demo/ を汚さない)
set -u
cp /work/*.ml /tmp/ && cd /tmp
ocaml -version
echo "--- hello (ocaml)"; ocaml hello.ml
echo "--- fib (型を表示)"; ocamlc -i fib.ml && ocaml fib.ml
echo "--- shape (バリアントとパターンマッチ)"; ocamlopt shape.ml -o shape && ./shape
echo "--- shape_missing (書き漏らしの警告)"; ocamlopt shape_missing.ml -o missing 2>&1 | head -8
echo "--- ocamlopt (実行ファイル)"; ocamlopt hello.ml -o hello && ls -l hello && ./hello
