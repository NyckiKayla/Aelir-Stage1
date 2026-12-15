#!/bin/sh
# 把 fixtures/ 里搬走的测试夹具还原到仓库根目录。
#   sh fixtures/restore.sh        # 移动回根目录
#   sh fixtures/restore.sh link   # 不移动，在根目录建同名软链接（旧测试脚本按原路径也能跑）
set -e
cd "$(dirname "$0")"
ROOT=$(cd .. && pwd)
MODE=${1:-move}
for d in ael asm bin; do
    [ -d "$d" ] || continue
    for f in "$d"/*; do
        [ -f "$f" ] || continue
        base=$(basename "$f")
        if [ "$MODE" = "link" ]; then
            ln -sfn "fixtures/$d/$base" "$ROOT/$base"
        else
            mv "$f" "$ROOT/$base"
        fi
    done
done
if [ "$MODE" = "link" ]; then
    echo "已在仓库根目录建立 $(find ael asm bin -type f | wc -l | tr -d ' ') 个软链接。"
else
    echo "已把夹具移回仓库根目录。"
fi
