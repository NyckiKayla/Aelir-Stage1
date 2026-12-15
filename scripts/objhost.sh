#!/bin/sh
# aelir 目标文件流水线验收：.ael --(stage1)--> Mach-O .o --(ld)--> 可执行
# 全程不经过 clang/汇编器；只有 runtime.s 在引导阶段用 clang 汇编一次。
set -e
cd "$(dirname "$0")"
ROOT=$(cd .. && pwd)
OUT=/tmp/aelir_objhost
mkdir -p "$OUT"
SDK=$(xcrun --show-sdk-path 2>/dev/null || echo /)
LIBS="-lSystem -L$SDK/usr/lib -syslibroot $SDK -arch x86_64 -platform_version macos 11.0 11.0"

echo "== 0. 引导：S0 与 stage1"
cd "$ROOT" && ./build.sh >/dev/null
cd "$ROOT/s1" && ./build.sh >/dev/null
clang -c "$ROOT/runtime.s" -o "$OUT/runtime.o"

echo "== 1. stage1 直接把自身编译成 Mach-O 对象"
"$ROOT/s1/s1" s1_main.ael "$OUT/stage2.o" >/dev/null
ld -o "$OUT/stage2" "$OUT/stage2.o" "$OUT/runtime.o" $LIBS 2>/dev/null

echo "== 2. 用这份对象链接出的编译器再编译自身（对象定点）"
"$OUT/stage2" s1_main.ael "$OUT/stage3.o" >/dev/null
ld -o "$OUT/stage3" "$OUT/stage3.o" "$OUT/runtime.o" $LIBS 2>/dev/null
"$OUT/stage3" s1_main.ael "$OUT/stage4.o" >/dev/null
if cmp -s "$OUT/stage3.o" "$OUT/stage4.o"; then
    echo "   对象定点: stage3.o == stage4.o ✓"
else
    echo "   对象定点失败 ✗"
    exit 1
fi

echo "== 3. stage2/stage3 跑用例（对象流水线）"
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

echo "== 4. 第三级编译器也验证一遍"
"$OUT/stage3" t_ctl.ael "$OUT/s3ctl.o" >/dev/null
ld -o "$OUT/s3ctl.bin" "$OUT/s3ctl.o" "$OUT/runtime.o" $LIBS 2>/dev/null
got=$("$OUT/s3ctl.bin" | tr '\n' ' ' | sed 's/ *$//')
[ "$got" = "12 5" ] && echo "   stage3 => $got ✓" || { echo "   stage3 => $got ✗"; fail=1; }

if [ $fail -eq 0 ]; then
    echo "== 目标文件流水线验收通过：aelir 自己产出 Mach-O 对象，ld 链接即可运行"
else
    exit 1
fi
