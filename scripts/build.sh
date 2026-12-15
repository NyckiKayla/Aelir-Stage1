#!/usr/bin/env bash
# 构建 s1/s1（stage1 编译器）
#
#   有 s1/stage2 时：用 stage2 直接产出可执行文件（不需要 stage0，也不需要 clang/ld）
#   没有 stage2 时：退回引导链 —— stage0(./aelirc) → 汇编文本 → clang
#
# 也就是说 stage0 只在“第一次引导”或“stage2 丢了”的时候才用得上。
#
# ⚠ s1/stage2 要是**当前源码**编出来的编译器。它停在上古版本时（比如「浏览器 B10」
#   那一轮），编译器源码里用到它之后才有的语义就会**被它按老语义编**，于是自举出来的
#   s1/s1 一跑就崩（实测：`ude` 下标它按 8 字节步长编，编出来的编译器编什么都 SIGBUS）。
#   改了语义（不是只改性能）之后，务必刷新：`cp s1/s1 s1/stage2` 再
#   `sh s1/build.sh` 两遍，`cmp s1/s1 s1/stage2` 相同即到定点。
set -e
cd "$(dirname "$0")"
ROOT=$(cd .. && pwd)

if [ -x "$ROOT/s1/stage2" ]; then
    # 两级自举：stage2 是“ino 还是 32 位”那会儿的产物，它编出来的编译器自己
    # 也带着 32 位的 ino；所以先用它编一个中转编译器（它已经包含当前源码的
    # 64 位代码生成规则），再用这个中转编译器编出真正的 s1/s1。
    echo "== 用 stage2 自举（两级：stage2 → 中转 → s1/s1，不需要 stage0 / clang）"
    "$ROOT/s1/stage2" s1_main.ael /tmp/s1_boot
    /tmp/s1_boot s1_main.ael "$ROOT/s1/s1"
else
    echo "== 没有 stage2，走引导链：stage0 → 汇编文本 → clang"
    cd "$ROOT" && ./build.sh >/dev/null
    "$ROOT/aelirc" s1/s1_main.ael /tmp/s1main.s
    clang -o "$ROOT/s1/s1" /tmp/s1main.s "$ROOT/runtime.s"
fi
echo "built s1/s1"
