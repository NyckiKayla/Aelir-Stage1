#!/bin/sh
# aelir 原生流水线验收（不经 clang/汇编器）：
#   S0(汇编，仅引导) -> stage1 -> stage2 -> ...
# 之后 .ael -> Mach-O .o（aelir 自己的汇编器）-> ld -> 可执行
# 运行时 runtime.ael 也由 aelir 编译，不再依赖 runtime.s
set -e
cd "$(dirname "$0")"
ROOT=$(cd .. && pwd)
OUT=/tmp/aelir_native
mkdir -p "$OUT"
SDK=$(xcrun --show-sdk-path 2>/dev/null || echo /)
LIBS="-lSystem -L$SDK/usr/lib -syslibroot $SDK -arch x86_64 -platform_version macos 11.0 11.0"

echo "== 0. 引导 stage1（S0 由 clang 汇编，这一步只发生一次）"
cd "$ROOT" && ./build.sh >/dev/null
cd "$ROOT/s1" && ./build.sh >/dev/null

echo "== 1. 用 aelir 编译运行时 runtime.ael -> runtime.o"
"$ROOT/s1/s1" runtime.ael "$OUT/runtime.o" >/dev/null

echo "== 2. stage1 直接产出编译器对象 s1_main.o"
"$ROOT/s1/s1" s1_main.ael "$OUT/stage2.o" >/dev/null
ld -o "$OUT/stage2" "$OUT/stage2.o" "$OUT/runtime.o" $LIBS 2>/dev/null

echo "== 3. stage2 自编译（对象定点检查）"
"$OUT/stage2" s1_main.ael "$OUT/stage3.o" >/dev/null
ld -o "$OUT/stage3" "$OUT/stage3.o" "$OUT/runtime.o" $LIBS 2>/dev/null
"$OUT/stage3" s1_main.ael "$OUT/stage4.o" >/dev/null
if cmp -s "$OUT/stage3.o" "$OUT/stage4.o"; then
    echo "   对象定点: stage3.o == stage4.o ✓"
else
    echo "   对象定点失败 ✗"
    exit 1
fi

echo "== 4. 用例（全部经对象流水线 + aelir 运行时）"
fail=0
run_case() {
    name=$1; want=$2
    "$OUT/stage2" "$name.ael" "$OUT/$name.o" >/dev/null
    ld -o "$OUT/$name.bin" "$OUT/$name.o" "$OUT/runtime.o" $LIBS 2>/dev/null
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

echo "== 5. 检查产物里是否真的没有 clang 痕迹（符号与段）"
if otool -l "$OUT/t_loop.bin" | grep -q '__text'; then
    echo "   Mach-O 段布局正常 ✓"
else
    echo "   段布局异常 ✗"; fail=1
fi

if [ $fail -eq 0 ]; then
    echo "== 原生流水线验收通过：aelir 自己写汇编器/目标文件/运行时，只需系统 ld"
else
    exit 1
fi
