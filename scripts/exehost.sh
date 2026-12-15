#!/bin/sh
# aelir 可执行文件链（无 clang、无 ld、无汇编器）：
#   编译器和它的运行时都由 aelir 自己写成源码，stage1 直接产出 Mach-O 可执行文件，
#   里面自带 __stubs + __got，用 LC_DYLD_INFO_ONLY 的 bind 操作码让 dyld 解析 libc。
set -e
cd "$(dirname "$0")"
ROOT=$(cd .. && pwd)
OUT=/tmp/aelir_exe
mkdir -p "$OUT"

echo "== 0. 引导 stage1（S0 汇编器，一次性）"
cd "$ROOT" && ./build.sh >/dev/null
cd "$ROOT/s1" && ./build.sh >/dev/null

echo "== 1. stage1 把自身编译成可执行文件（含 runtime.ael）"
"$ROOT/s1/s1" s1_main.ael "$OUT/gen1" >/dev/null
"$OUT/gen1" t_loop.ael "$OUT/probe" >/dev/null
got=$("$OUT/probe" | tr '\n' ' ' | sed 's/ *$//')
[ "$got" = "12" ] && echo "   gen1 产出可执行并运行: $got ✓" || { echo "   gen1 失败: $got ✗"; exit 1; }

echo "== 2. 三代自编译（可执行定点）"
"$OUT/gen1" s1_main.ael "$OUT/gen2" >/dev/null
"$OUT/gen2" s1_main.ael "$OUT/gen3" >/dev/null
if cmp -s "$OUT/gen2" "$OUT/gen3"; then
    echo "   gen2 == gen3 ✓（判据：同为 aelir 语义编译）"
else
    echo "   gen2/gen3 不同 ✗"
    exit 1
fi

echo "== 3. 用例（全部是 aelir 直接产出的可执行文件）"
fail=0
run_case() {
    name=$1; want=$2
    "$OUT/gen2" "$name.ael" "$OUT/$name.bin" >/dev/null
    got=$("$OUT/$name.bin" | tr '\n' ' ' | sed 's/ *$//')
    if [ "$got" = "$want" ]; then
        printf '   %-10s %s ✓\n' "$name" "$got"
    else
        printf '   %-10s 期望 [%s] 实得 [%s] ✗\n' "$name" "$want" "$got"
        fail=1
    fi
}
run_case t_globals "7 3 3"
run_case t_loop "12"
run_case t_isa "7 7 9"
run_case t_enum "7 0 5"
run_case t_ctl "12 5"

echo "== 4. 产物结构检查"
if otool -l "$OUT/t_loop.bin" | grep -q "__stubs" && otool -l "$OUT/t_loop.bin" | grep -q LC_DYLD_INFO_ONLY; then
    echo "   __stubs + LC_DYLD_INFO_ONLY ✓（libc 由 dyld 绑定）"
else
    echo "   结构异常 ✗"; fail=1
fi
"$OUT/t_loop.bin" >/dev/null && echo "   直接执行 ✓"

if [ $fail -eq 0 ]; then
    echo "== 可执行链验收通过：aelir 自己产出可运行二进制，不需要 clang / ld"
else
    exit 1
fi
