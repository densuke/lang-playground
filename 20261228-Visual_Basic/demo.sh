# コンテナ内で bash に渡して使う。生成物は /tmp へ出す (demo/ を汚さない)
set -u
cp -r /work /tmp/w && cd /tmp/w
dotnet --version
for d in hello fib events overflow; do dotnet build "$d" -v q -nologo > /tmp/build-$d.log 2>&1 || { echo "build $d FAILED"; cat /tmp/build-$d.log; }; done
echo "--- hello"; dotnet run --project hello --no-build
echo "--- fib"; dotnet run --project fib --no-build
echo "--- events"; dotnet run --project events --no-build
echo "--- overflow"; dotnet run --project overflow --no-build
