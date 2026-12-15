#!/bin/sh
# aelir 自举验收：S0 -> stage1 -> stage2(自编译) -> stage3(定点)
# 用法: ./selfhost.sh        （在 s1/ 目录或仓库根目录均可）
set -e
cd "$(dirname "$0")"
ROOT=$(cd .. && pwd)
OUT=/tmp/aelir_selfhost
mkdir -p "$OUT"

echo "== 1. S0 构建 stage1"
cd "$ROOT" && ./build.sh >/dev/null
cd "$ROOT/s1" && ./build.sh >/dev/null

echo "== 2. stage1 编译自身 -> stage2"
"$ROOT/s1/s1" s1_main.ael "$OUT/stage2.s" >/dev/null
clang -o "$OUT/stage2" "$OUT/stage2.s" "$ROOT/runtime.s"

echo "== 3. stage2 编译自身 -> stage3，stage3 再编译自身 -> stage4"
"$OUT/stage2" s1_main.ael "$OUT/stage3.s" >/dev/null
clang -o "$OUT/stage3" "$OUT/stage3.s" "$ROOT/runtime.s"
"$OUT/stage3" s1_main.ael "$OUT/stage4.s" >/dev/null

# 注意：stage1 由 S0 编译，S0 的 ino 是 32 位、stage1 自己的是 64 位，
# 所以比较从 stage3 起（同为 aelir 语义）。
if cmp -s "$OUT/stage3.s" "$OUT/stage4.s"; then
    echo "   定点: stage3 输出 == stage4 输出 ✓"
else
    echo "   定点失败: stage3/stage4 汇编不同 ✗"
    exit 1
fi

echo "== 4. stage2 跑 stage1 用例"
fail=0
run_case() {
    name=$1; want=$2
    "$OUT/stage2" "$name.ael" "$OUT/$name.s" >/dev/null
    clang -o "$OUT/$name.bin" "$OUT/$name.s" "$ROOT/runtime.s"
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

echo "== 5. stage3 编译 t_ctl 并运行（第三级）"
"$OUT/stage3" t_ctl.ael "$OUT/stage3_ctl.s" >/dev/null
clang -o "$OUT/stage3_ctl" "$OUT/stage3_ctl.s" "$ROOT/runtime.s"
got3=$("$OUT/stage3_ctl" | tr '\n' ' ' | sed 's/ *$//')
[ "$got3" = "12 5" ] && echo "   stage3 => $got3 ✓" || { echo "   stage3 => $got3 ✗"; fail=1; }

if [ $fail -eq 0 ]; then
    echo "== 自举验收通过：aelir stage1 已能完整编译自身并保持行为一致"
else
    exit 1
fi
