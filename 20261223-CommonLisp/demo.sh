# コンテナ内で動かして使う (./run.sh bash -c "$(cat demo.sh)")。生成物は /tmp へ出す (demo/ を汚さない)
set -u
cp /work/*.lisp /tmp/ && cd /tmp
sbcl --version
echo "--- hello (--script)"; sbcl --script hello.lisp
echo "--- fib"; sbcl --script fib.lisp
echo "--- macro (マクロ展開)"; sbcl --script macro.lisp
echo "--- 実行ファイル (save-lisp-and-die)"; sbcl --noinform --non-interactive --load make-exe.lisp && ls -l /tmp/hello && /tmp/hello
