#!/bin/sh
# compile and run an .ael program:  ./run.sh file.ael
set -e
# 单文件写盘上限 128MiB：防止自旋/失控输出把磁盘写爆（单位 512B 块）
ulimit -f 262144 2>/dev/null || true
cd "$(dirname "$0")"
src="$1"
base=$(basename "$src" .ael)
./aelirc "$src" "$base.s"
clang -o "$base" "$base.s" runtime.s
./"$base"
