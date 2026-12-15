#!/bin/sh
# 随机结构体布局对拍：C（clang）vs Aelir（s1）
#
#   sh run.sh [起 seed] [个数]
# 单文件写盘上限 128MiB：防止自旋/失控输出把磁盘写爆（单位 512B 块）
ulimit -f 262144 2>/dev/null || true
set -u
cd "$(dirname "$0")"
S1=../../s1/s1
FROM=${1:-1}
N=${2:-40}
TMP=${TMPDIR:-/tmp}/aelir_layout
rm -rf "$TMP"; mkdir -p "$TMP"
bad=0
i=$FROM
end=$((FROM + N - 1))
while [ $i -le $end ]; do
    d="$TMP/$i"
    mkdir -p "$d"
    python3 gen.py "$i" "$d/s.c" "$d/s.ael" || { echo "seed ${i}：生成失败"; bad=$((bad+1)); i=$((i+1)); continue; }
    if ! cc -O0 -o "$d/c.bin" "$d/s.c" 2> "$d/c.err"; then
        echo "seed ${i}：C 编不过（生成器的问题）"; bad=$((bad+1)); i=$((i+1)); continue
    fi
    "$d/c.bin" > "$d/c.txt"
    if ! "$S1" "$d/s.ael" "$d/a.bin" > "$d/a.err" 2>&1; then
        echo "seed ${i}：Aelir 编不过"; head -3 "$d/a.err"; bad=$((bad+1)); i=$((i+1)); continue
    fi
    chmod +x "$d/a.bin"
    if ! "$d/a.bin" > "$d/a.txt" 2>"$d/a.runerr"; then
        echo "seed ${i}：Aelir 程序跑挂"; head -3 "$d/a.runerr"; bad=$((bad+1)); i=$((i+1)); continue
    fi
    if ! diff -q "$d/c.txt" "$d/a.txt" > /dev/null; then
        echo "seed ${i}：不一致"
        diff "$d/c.txt" "$d/a.txt" | head -6
        bad=$((bad+1))
    else
        rm -rf "$d"
    fi
    i=$((i+1))
done
if [ $bad -eq 0 ]; then
    echo "全部一致：$N 个随机结构体，大小/偏移/位域取值逐行相同"
else
    echo "有 $bad 个 seed 不一致，现场在 $TMP"
    exit 1
fi
