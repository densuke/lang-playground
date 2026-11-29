# コンテナ内で bash -s に流して使う。
set -u
cd /work
scala --version
echo "--- hello (scala run)"; scala run hello.scala
echo "--- expr (enum とパターンマッチ)"; scala run expr.scala
echo "--- expr_missing (場合分けの書き忘れ)"; scala run expr_missing.scala 2>&1
echo "--- words (コレクション)"; scala run words.scala
echo "--- interop (Java のライブラリ)"; scala run interop.scala
