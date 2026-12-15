#!/bin/sh
# aelir 回归测试
#
#   sh tests/run.sh            只用 stage1 的纯可执行链（最快）
#   sh tests/run.sh --all      三条链都跑（.s + clang / .o + ld / 纯可执行）
#   S1=./s1/stage2 sh tests/run.sh   换一个编译器来跑
#
# 正向用例：tests/cases/NAME.ael 配 NAME.out（stdout 逐字节比）
# 反向用例：tests/err/NAME.ael 配 NAME.expect（必须失败、不产出产物、输出要含这些行）
# 单文件写盘上限 128MiB：防止自旋/失控输出把磁盘写爆（单位 512B 块）
ulimit -f 262144 2>/dev/null || true
set -u
cd "$(dirname "$0")/.."
ROOT=$PWD
S1=${S1:-$ROOT/s1/s1}
ALL=0
[ "${1:-}" = "--all" ] && ALL=1
OUT=/tmp/aelir_tests
rm -rf "$OUT"; mkdir -p "$OUT"
"$S1" "$ROOT/s1/runtime.ael" "$OUT/runtime.o" >"$OUT/rt.log" 2>&1 || { printf '  ✗ runtime.o 编译\n'; sed -n '1,3p' "$OUT/rt.log"; exit 1; }

pass=0; fail=0
fail_names=""

ok()  { pass=$((pass+1)); }
bad() { fail=$((fail+1)); fail_names="$fail_names $1"; printf '  ✗ %s\n' "$1"; }

# ---------- 正向 ----------
for src in tests/cases/*.ael; do
    name=$(basename "$src" .ael)
    want="tests/cases/$name.out"

    # 链 1：纯可执行
    bin="$OUT/$name.exe"
    if ! "$S1" "$src" "$bin" >"$OUT/$name.log" 2>&1; then
        bad "$name(exe 编译)"; sed -n '1,3p' "$OUT/$name.log"; continue
    fi
    got=$("$bin" 2>&1)
    if [ "$got" = "$(cat "$want")" ]; then ok; else bad "$name(exe 输出)"; printf '    期望 [%s]\n    实得 [%s]\n' "$(cat "$want")" "$got"; fi

    if [ $ALL -eq 1 ]; then
        # 链 2：.s + clang
        asm="$OUT/$name.s"
        if "$S1" "$src" "$asm" >"$OUT/$name.s.log" 2>&1 &&
           clang -o "$OUT/$name.cbin" "$asm" "$OUT/runtime.o" 2>"$OUT/$name.clang.log"; then
            got2=$("$OUT/$name.cbin" 2>&1)
            if [ "$got2" = "$(cat "$want")" ]; then ok; else bad "$name(.s 输出)"; printf '    实得 [%s]\n' "$got2"; fi
        else
            bad "$name(.s 编译)"; sed -n '1,3p' "$OUT/$name.s.log"
        fi
        # 链 3：.o + ld
        obj="$OUT/$name.o"
        SDK=$(xcrun --show-sdk-path 2>/dev/null || echo /)
        if "$S1" "$src" "$obj" >"$OUT/$name.o.log" 2>&1 &&
           ld -o "$OUT/$name.obin" "$obj" "$OUT/runtime.o" -lSystem -L"$SDK/usr/lib" -syslibroot "$SDK" \
              -arch x86_64 -platform_version macos 11.0 11.0 2>"$OUT/$name.ld.log"; then
            got3=$("$OUT/$name.obin" 2>&1)
            if [ "$got3" = "$(cat "$want")" ]; then ok; else bad "$name(.o 输出)"; printf '    实得 [%s]\n' "$got3"; fi
        else
            bad "$name(.o 编译)"; sed -n '1,3p' "$OUT/$name.o.log"
        fi
    fi
done

# ---------- 裸机镜像（自定义 AELKIMG，无 ELF/PE/Mach-O）----------
if "$S1" --kernel tests/lang/kernel.ael "$OUT/kernel.bin" >"$OUT/kernel.log" 2>&1; then
    if python3 - "$OUT/kernel.bin" >"$OUT/kernel.chk" 2>&1 <<'PY'
import struct, sys
b = open(sys.argv[1], 'rb').read()
assert b[:8] == b'AELKIMG1', b[:8]
ver, arch = struct.unpack_from('<II', b, 8)
base, entry, toff, tsz, coff, csz, doff, dsz = struct.unpack_from('<QQQQQQQQ', b, 16)
assert ver == 1 and arch == 1, (ver, arch)
assert base == 0x100000, hex(base)
assert toff == 80 and tsz > 0, (toff, tsz)
assert base + 80 <= entry < base + 80 + tsz, (hex(entry), tsz)
assert len(b) == doff + dsz, (len(b), doff, dsz)  # 80 头 + text + cstring + data（含对齐）
print('ok')
PY
    then ok; else bad "kernel(镜像头)"; cat "$OUT/kernel.chk"; fi
else
    bad "kernel(编译)"; sed -n '1,3p' "$OUT/kernel.log"
fi

# ---------- IEK1 可执行容器（kind=2：头解析 → 入口定位 → 段映射 → CRC 校验）----------
if python3 "$ROOT/tests/iek/mk_fixture.py" "$OUT/min.ila" >"$OUT/iek_mk.log" 2>&1 &&
   python3 "$ROOT/tests/iek/load_iek.py" "$OUT/min.ila" >"$OUT/iek.out" 2>"$OUT/iek.err"; then
    if [ "$(cat "$OUT/iek.out")" = "$(cat "$ROOT/tests/iek/min.out")" ]; then
        ok
    else
        bad "iek(容器加载校验)"
        diff -u "$ROOT/tests/iek/min.out" "$OUT/iek.out" | sed -n '1,12p' | sed 's/^/    /'
    fi
else
    bad "iek(容器构建/加载)"
    sed -n '1,6p' "$OUT/iek.err" | sed 's/^/    /'
fi

# ---------- s1 直出 IEK kind=2（编译器自己打包；无外部汇编器/链接器）----------
if "$S1" --iek tests/lang/kernel.ael "$OUT/s1.ila" >"$OUT/s1_iek.log" 2>&1; then
    if ! cmp -s "$OUT/s1.ila" "$ROOT/tests/iek/s1_kernel.ila"; then
        bad "iek(s1 直出字节比对)"
        cmp -l "$OUT/s1.ila" "$ROOT/tests/iek/s1_kernel.ila" | head -6 | sed 's/^/    /'
    elif ! python3 "$ROOT/tests/iek/load_iek.py" "$OUT/s1.ila" >"$OUT/s1_iek.out" 2>"$OUT/s1_iek.err"; then
        bad "iek(s1 直出加载)"; sed -n '1,6p' "$OUT/s1_iek.err" | sed 's/^/    /'
    else
        ok
    fi
else
    bad "iek(s1 直出编译)"; sed -n '1,6p' "$OUT/s1_iek.log" | sed 's/^/    /'
fi

# 负向：篡改段内 1 字节 → CRC mismatch → 必须退出 1
python3 - "$OUT/s1.ila" "$OUT/s1_bad.ila" <<'PY'
import struct, sys
src, dst = sys.argv[1], sys.argv[2]
b = bytearray(open(src, 'rb').read())
data_off = struct.unpack_from('<Q', b, 40)[0]
b[data_off + 16] ^= 0xff  # text 段首字节（跳过 16B /entry 描述符）
open(dst, 'wb').write(b)
PY
if python3 "$ROOT/tests/iek/load_iek.py" "$OUT/s1_bad.ila" >"$OUT/s1_bad.out" 2>"$OUT/s1_bad.err"; then
    bad "iek(篡改段应被 CRC 拒绝)"
else
    if grep -q 'crc mismatch' "$OUT/s1_bad.err"; then ok
    else bad "iek(篡改报错信息)"; sed -n '1,4p' "$OUT/s1_bad.err" | sed 's/^/    /'; fi
fi

# ---------- 借用检查（阶段 I：IR + 借用检查器）----------
for src in tests/check/*.ael; do
    name=$(basename "$src" .ael)
    want="tests/check/$name.expect"
    [ -f "$want" ] || continue
    gotout=$("$S1" --check "$src" 2>&1)
    code=$?
    if [ "$name" = "clean" ]; then
        if [ $code -ne 0 ]; then
            bad "$name(干净的程序应该检查通过，实际退出码 $code)"; continue
        fi
    else
        if [ $code -eq 0 ]; then
            bad "$name(该报问题却没报)"; continue
        fi
    fi
    miss=0
    while IFS= read -r line; do
        [ -z "$line" ] && continue
        case "$gotout" in
            *"$line"*) ;;
            *) miss=1; printf '    缺少 [%s]\n' "$line" ;;
        esac
    done < "$want"
    if [ $miss -eq 0 ]; then ok; else bad "$name(检查输出)"; printf '%s\n' "$gotout" | sed -n '1,4p' | sed 's/^/    | /'; fi
done

# ---------- 依赖清单（--deps：增量构建靠它知道这次编译读了哪些文件）----------
# 菱形导入的 fixture：主源 + d2 + d4 + d3，d4 被两边各 uti 一次但只能出现一遍。
depf="$OUT/deps.txt"
if "$S1" --deps tests/cases/diamond.ael >"$depf" 2>"$OUT/deps.err"; then
    if [ "$(wc -l <"$depf" | tr -d ' ')" = "4" ] && [ "$(grep -c 'd4\.ael' "$depf")" = "1" ]; then
        ok
    else
        bad "deps(清单条数/去重)"; sed 's/^/    /' "$depf"
    fi
    miss=0
    while IFS= read -r depf1; do
        [ -z "$depf1" ] && continue
        [ -f "$depf1" ] || miss=1
    done <"$depf"
    if [ $miss -eq 0 ]; then ok; else bad "deps(报了一个不存在的路径)"; sed 's/^/    /' "$depf"; fi
else
    bad "deps(展开失败)"; sed -n '1,3p' "$OUT/deps.err"
fi
# 打不开的输入必须失败且说清楚（不能静默打一张空清单，增量构建会以为没依赖）
if "$S1" --deps "$OUT/definitely-no-such-file.ael" >"$OUT/deps_miss.out" 2>&1; then
    bad "deps(缺文件应该失败)"
else
    case "$(cat "$OUT/deps_miss.out")" in
        *"打不开输入文件"*) ok ;;
        *) bad "deps(缺文件的报错)"; cat "$OUT/deps_miss.out" ;;
    esac
fi

# ---------- 增量构建缓存（s1/build_cache.sh）----------
# 命令本身往产物里追加一行，数行数就知道这一步到底跑了没有。
#   第 1 次：跑（1 行）
#   第 2 次：输入没变 → 跳过（还是 1 行）
#   第 3 次：依赖内容变了 → 重跑（2 行）
#   第 4 次：AELIR_FORCE=1 → 强制重跑（3 行）
cachedir="$OUT/cachetest"
rm -rf "$cachedir"; mkdir -p "$cachedir"
printf 'one\n' >"$cachedir/src.txt"
cache_probe() {
    (
        . ./s1/build_cache.sh
        AELIR_CACHE_DIR="$cachedir/cache" bc_init "$PWD" t
        BC_DEPS="$cachedir/src.txt"
        BC_KEY="cache probe"
        bc_run probe "$cachedir/out.txt" -- sh -c 'echo built >>"$1"' probe "$cachedir/out.txt"
    )
}
if cache_probe >"$OUT/cache1.log" 2>&1 && [ "$(wc -l <"$cachedir/out.txt" | tr -d ' ')" = "1" ]; then
    ok
else
    bad "build_cache(第一次没跑)"; cat "$OUT/cache1.log"
fi
if cache_probe >"$OUT/cache2.log" 2>&1 && [ "$(wc -l <"$cachedir/out.txt" | tr -d ' ')" = "1" ]; then
    ok
else
    bad "build_cache(输入没变却重跑了)"; cat "$OUT/cache2.log"
fi
printf 'two\n' >>"$cachedir/src.txt"
if cache_probe >"$OUT/cache3.log" 2>&1 && [ "$(wc -l <"$cachedir/out.txt" | tr -d ' ')" = "2" ]; then
    ok
else
    bad "build_cache(依赖变了却没重跑)"; cat "$OUT/cache3.log"
fi
if AELIR_FORCE=1 cache_probe >"$OUT/cache4.log" 2>&1 && [ "$(wc -l <"$cachedir/out.txt" | tr -d ' ')" = "3" ]; then
    ok
else
    bad "build_cache(AELIR_FORCE=1 没强制重建)"; cat "$OUT/cache4.log"
fi

# ---------- 大文件（> 500KB：以前会被静默截断）----------
python3 - "$OUT/bigsrc.ael" <<'PY'
import sys
n = 30000
lines = ["ino main():", "    ino a", "    a = 0"]
lines += ["    a = a + 1"] * n
lines += ["    bal(a)", "    bha(\"\\n\")", "    buy 0"]
open(sys.argv[1], "w").write("\n".join(lines) + "\n")
PY
if "$S1" "$OUT/bigsrc.ael" "$OUT/bigsrc.exe" >"$OUT/bigsrc.log" 2>&1; then
    got=$("$OUT/bigsrc.exe")
    if [ "$got" = "30000" ]; then ok; else bad "bigsrc(输出 $got)"; fi
else
    bad "bigsrc(编译)"; sed -n '1,3p' "$OUT/bigsrc.log"
fi

# ---------- 重定位多于 32768 条（以前 a_rs/a_rt 只有 32768 格，写穿到后面的静态数组）----------
python3 - "$OUT/bigreloc.ael" <<'PY2'
import sys
n = 6000
refs = " + ".join(["g[0]"] * 6)
lines = ["ino g[8]", "ino main():", "    ino a", "    a = 0"]
lines += ["    a = a + " + refs + " + 1"] * n
lines += ["    bal(a)", "    buy 0"]
open(sys.argv[1], "w").write("\n".join(lines) + "\n")
PY2
if "$S1" "$OUT/bigreloc.ael" "$OUT/bigreloc.exe" >"$OUT/bigreloc.log" 2>&1; then
    got=$("$OUT/bigreloc.exe" 2>&1)
    if [ "$got" = "6000" ]; then ok; else bad "bigreloc(输出 $got)"; fi
else
    bad "bigreloc(编译)"; sed -n '1,3p' "$OUT/bigreloc.log" | sed 's/^/    /'
fi

# ---------- 反向 ----------
for src in tests/err/*.ael; do
    name=$(basename "$src" .ael)
    want="tests/err/$name.expect"
    [ -f "$want" ] || continue
    rm -f "$OUT/$name.bin"
    gotout=$("$S1" "$src" "$OUT/$name.bin" 2>&1)
    code=$?
    if [ $code -eq 0 ]; then
        bad "$name(应该失败却成功了)"
        continue
    fi
    if [ -f "$OUT/$name.bin" ]; then
        bad "$name(失败了却写出了产物)"
        continue
    fi
    miss=0
    while IFS= read -r line; do
        [ -z "$line" ] && continue
        case "$gotout" in
            *"$line"*) ;;
            *) miss=1; printf '    缺少 [%s]\n' "$line" ;;
        esac
    done < "$want"
    if [ $miss -eq 0 ]; then ok; else bad "$name(报错内容)"; printf '%s\n' "$gotout" | sed -n '1,3p' | sed 's/^/    | /'; fi
done

# ---------- 工具（tools/*.ael：编得过，wc / grep 还真跑一遍）----------
for src in tools/*.ael; do
    [ -f "$src" ] || continue
    name=$(basename "$src" .ael)
    exe="$OUT/tool_$name"
    if "$S1" "$src" "$exe" >"$OUT/tool_$name.log" 2>&1; then
        ok
    else
        bad "tools/$name(编译)"; sed -n '1,3p' "$OUT/tool_$name.log"
    fi
done
if [ -x "$OUT/tool_wc" ] && [ -x "$OUT/tool_grep" ]; then
    printf 'hello world\naelir 语言\n第三个 hello 行\n' > "$OUT/t.txt"
    "$OUT/tool_wc" "$OUT/t.txt" > "$OUT/wc.out" 2>&1
    case "$(cat "$OUT/wc.out")" in
        "3 7 "*"t.txt") ok ;;
        *) bad "tools/wc(输出)"; cat "$OUT/wc.out" ;;
    esac
    "$OUT/tool_grep" hello "$OUT/t.txt" > "$OUT/grep.out" 2>&1
    if [ "$(cat "$OUT/grep.out")" = "1:hello world
3:第三个 hello 行" ]; then ok; else bad "tools/grep(输出)"; cat "$OUT/grep.out"; fi
fi

# ---------- 浏览器（B1 DOM）：用被测编译器编 aelir-web，再过 tests/web 的 fixture ----------
if [ -f s1/webengine/main.ael ]; then
    if "$S1" s1/webengine/main.ael "$OUT/aelir-web" >"$OUT/browser.log" 2>&1; then
        if BROWSER="$OUT/aelir-web" sh tests/web/run.sh >"$OUT/web.log" 2>&1; then
            ok
        else
            bad "tests/web(DOM fixture)"; sed -n '1,14p' "$OUT/web.log"
        fi
    else
        bad "s1/browser(编译)"; sed -n '1,4p' "$OUT/browser.log"
    fi
fi

# ---------- IDE 内置编译器（进程内编译：编辑器点「编译」走的就是它）----------
# 只在 s1/s1_ide 存在、且不比 s1/ide.ael 旧的时候跑（免得拿一个过期的二进制下结论）
if [ -x s1/s1_ide ]; then
    if [ s1/ide.ael -nt s1/s1_ide ]; then
        printf '  ⚠ 跳过 IDE 自检（s1/ide.ael 比 s1/s1_ide 新，先跑 sh s1/ide_build.sh）\n'
    else
        # 自检会把「当前目录」当成项目目录来扫（列文件、打开、编译），
        # 所以在临时目录里跑，别让 IDE 的逻辑碰到仓库里的源码
        rm -rf "$OUT/ide_sandbox"; mkdir -p "$OUT/ide_sandbox"
        cp s1/t_loop.ael "$OUT/ide_sandbox/t_loop.ael"
        out=$(cd "$OUT/ide_sandbox" && "$OLDPWD/s1/s1_ide" --selftest 2>&1)
        case "$out" in
            *"编译状态 1"*"编译成功"*"运行结束"*) ok ;;
            *)
                bad "IDE 内置编译器(编译/运行)"
                printf '%s\n' "$out" | sed -n '1,12p' | sed 's/^/    /'
                ;;
        esac
        # 编辑器查找：ino 应匹配 2 处，第一次 Enter 跳到位置 0
        nout=$(s1/s1_ide --findtest 2>&1)
        case "$nout" in
            *"查找 [ino] 匹配 2"*"首匹配 0"*"跳转后光标 0"*) ok ;;
            *)
                bad "IDE 编辑器查找"
                printf '%s\n' "$nout" | sed -n '1,8p' | sed 's/^/    /'
                ;;
        esac
        # 文件树筛选：输入 app 后只剩 app.ael
        fout=$(s1/s1_ide --filtest --dir s1/browser 2>&1)
        case "$fout" in
            *"筛选 [app]"*"app.ael"*) ok ;;
            *)
                bad "IDE 文件树筛选"
                printf '%s\n' "$fout" | sed -n '1,8p' | sed 's/^/    /'
                ;;
        esac
        # UTF-8 退格：删掉「中」的 3 个字节后再打半角冒号，不能留下坏字节/空白
        cout=$(s1/s1_ide --colontest 2>&1)
        case "$cout" in
            *":a"*"len 3"*"cx 1"*) ok ;;
            *)
                bad "IDE UTF-8 退格后冒号"
                printf '%s\n' "$cout" | sed -n '1,6p' | sed 's/^/    /'
                ;;
        esac
        out=$(s1/s1_ide --idemtest 2>&1)
        case "$out" in
            *"一样"*"检查通过"*) ok ;;
            *)
                bad "IDE 内置编译器(重复编译/借用检查)"
                printf '%s\n' "$out" | sed -n '1,12p' | sed 's/^/    /'
                ;;
        esac
        # IDE 的二进制本身就能当编译器用：--compile 的 .s/.o 要和被测编译器逐字节相同
        if s1/s1_ide --compile s1/t_loop.ael "$OUT/idecli.s" >"$OUT/idecli.log" 2>&1 &&
           "$S1" s1/t_loop.ael "$OUT/refcli.s" >/dev/null 2>&1 &&
           cmp -s "$OUT/idecli.s" "$OUT/refcli.s"; then
            ok
        else
            bad "IDE 编译器模式(--compile .s)"
            sed -n '1,6p' "$OUT/idecli.log" | sed 's/^/    /'
        fi
        if s1/s1_ide --compile s1/t_loop.ael "$OUT/idecli.o" >"$OUT/idecli2.log" 2>&1 &&
           "$S1" s1/t_loop.ael "$OUT/refcli.o" >/dev/null 2>&1 &&
           cmp -s "$OUT/idecli.o" "$OUT/refcli.o"; then
            ok
        else
            bad "IDE 编译器模式(--compile .o)"
            sed -n '1,6p' "$OUT/idecli2.log" | sed 's/^/    /'
        fi
        if s1/s1_ide --compile s1/t_loop.ael "$OUT/ideprog" >"$OUT/idecli3.log" 2>&1 &&
           [ "$("$OUT/ideprog" | tr -d '\n')" = "12" ]; then
            ok
        else
            bad "IDE 编译器模式(--compile 可执行)"
            sed -n '1,6p' "$OUT/idecli3.log" | sed 's/^/    /'
        fi
        if s1/s1_ide --check s1/t_loop.ael >"$OUT/idechk.log" 2>&1 &&
           grep -q "没有发现问题" "$OUT/idechk.log"; then
            ok
        else
            bad "IDE 编译器模式(--check)"
            sed -n '1,6p' "$OUT/idechk.log" | sed 's/^/    /'
        fi
        # 双击 / 拖进来那条“待打开文件”路径（--opentest 走的是同一段代码）
        if ( cd "$OUT/ide_sandbox" && "$OLDPWD/s1/s1_ide" --opentest t_loop.ael >"$OUT/ideopen.log" 2>&1 ) &&
           grep -q "打开 t_loop.ael" "$OUT/ideopen.log"; then
            ok
        else
            bad "IDE 按路径打开(--opentest)"
            sed -n '1,6p' "$OUT/ideopen.log" | sed 's/^/    /'
        fi
        # 仓库根的 ./aelir 入口（包着同一个二进制）
        if [ -x ./aelir ] &&
           AELIR_BIN="./s1/s1_ide" ./aelir compile s1/t_loop.ael "$OUT/aelir_cli.s" >"$OUT/aelir_cli.log" 2>&1 &&
           cmp -s "$OUT/aelir_cli.s" "$OUT/refcli.s"; then
            ok
        else
            bad "aelir compile(单文件入口)"
            sed -n '1,6p' "$OUT/aelir_cli.log" 2>/dev/null | sed 's/^/    /'
        fi
        if [ -x ./aelir ] &&
           [ "$(AELIR_BIN="./s1/s1_ide" ./aelir run s1/t_loop.ael 2>"$OUT/aelir_run.log")" = "12" ]; then
            ok
        else
            bad "aelir run(单文件入口)"
            sed -n '1,6p' "$OUT/aelir_run.log" 2>/dev/null | sed 's/^/    /'
        fi
    fi
fi


# ---------- 声明式 UI 的样式编译器（s1/dui）：.dui → CSS ----------
# 关键词表是唯一事实来源，先确认生成物和表一致，再比编译产物。
if python3 tools/mk_dui_kw.py --check >"$OUT/duikw.log" 2>&1; then
    ok
else
    bad "dui 关键词表与 s1/dui_kw.ael 不一致"
    sed -n '1,4p' "$OUT/duikw.log" | sed 's/^/    /'
fi
if [ -x s1/dui ]; then
    for f in tests/dui/*.dui; do
        name=$(basename "$f" .dui)
        want="tests/dui/$name.css"
        [ -f "$want" ] || continue
        got=$(./s1/dui "$f" 2>&1)
        printf '%s\n' "$got" >"$OUT/dui_$name.css"
        if [ "$got" = "$(cat "$want")" ]; then
            ok
        else
            bad "dui 编译 $name"
            diff -u "$want" "$OUT/dui_$name.css" | sed -n '1,12p' | sed 's/^/    /'
        fi
    done
    # 拉丁语关键词和祖鲁语关键词必须译出同一份 CSS
    if [ -f tests/dui/cover-zulu.dui ] &&
       ./s1/dui tests/dui/cover-zulu.dui >"$OUT/dui_cover_zulu.css" 2>&1 &&
       cmp -s "$OUT/dui_cover_zulu.css" tests/dui/cover.css; then
        ok
    else
        bad "dui 祖鲁语关键词（应该和拉丁语译出同一份 CSS）"
        diff -u tests/dui/cover.css "$OUT/dui_cover_zulu.css" 2>/dev/null | sed -n '1,10p' | sed 's/^/    /'
    fi
    # 枚举属性的值拼错也要报错（oste: flexis 这种）
    printf '.y {\n  oste: flexis;\n}\n' >"$OUT/dui_badval.dui"
    if ./s1/dui --check "$OUT/dui_badval.dui" >"$OUT/dui_badval.log" 2>&1; then
        bad "dui 枚举值拼错居然没报错"
    else
        if grep -q "只认枚举取值" "$OUT/dui_badval.log"; then
            ok
        else
            bad "dui 枚举值报错信息不对"
            sed -n '1,4p' "$OUT/dui_badval.log" | sed 's/^/    /'
        fi
    fi
    # 拼错的关键词要报错（不能悄悄透传成 CSS）
    printf '.x {\n  isikhala_sohlamgu: 4px;\n}\n' >"$OUT/dui_bad.dui"
    if ./s1/dui --check "$OUT/dui_bad.dui" >"$OUT/dui_bad.log" 2>&1; then
        bad "dui 拼错的关键词居然没报错"
    else
        if grep -q "认不出的关键词" "$OUT/dui_bad.log"; then
            ok
        else
            bad "dui 报错信息不对"
            sed -n '1,4p' "$OUT/dui_bad.log" | sed 's/^/    /'
        fi
    fi
else
    bad "s1/dui 没构建（sh s1/dui_build.sh）"
fi

# ---------- 搜索引擎表（离线：表 / 地址拼接 / “像不像本地路径”）----------
if [ -x s1/aelir-web ] && [ -f tests/web/engines.txt ]; then
    out=$(./s1/aelir-web --enginecheck 2>&1)
    printf '%s\n' "$out" >"$OUT/engines.txt"
    if [ "$out" = "$(cat tests/web/engines.txt)" ]; then
        ok
    else
        bad "搜索引擎表(--enginecheck)"
        diff -u tests/web/engines.txt "$OUT/engines.txt" | sed -n '1,12p' | sed 's/^/    /'
    fi
else
    bad "s1/aelir-web 没构建（sh s1/browser_build.sh）"
fi

# ---------- 自带结果页的抽取（离线：拿一份引擎结果页，只测“抽条目”）----------
if [ -x s1/aelir-web ] && [ -f tests/web/serp/bing_tiny.html ]; then
    out=$(./s1/aelir-web --serpfile tests/web/serp/bing_tiny.html 2>&1)
    printf '%s\n' "$out" >"$OUT/serp_tiny.out"
    if [ "$out" = "$(cat tests/web/serp/bing_tiny.out)" ]; then
        ok
    else
        bad "结果页抽取(--serpfile)"
        diff -u tests/web/serp/bing_tiny.out "$OUT/serp_tiny.out" | sed -n '1,12p' | sed 's/^/    /'
    fi
fi
# 样式源和生成物要一致（结果页的 CSS 由 tools/mk_serp_css.py 从 about_search.css 生成）
if python3 tools/mk_serp_css.py --check >"$OUT/serpcss.log" 2>&1; then
    ok
else
    bad "s1/webengine/serp_css.ael 与 about_search.css 不一致"
    sed -n '1,4p' "$OUT/serpcss.log" | sed 's/^/    /'
fi

# ---------- 语言侧：原子操作 / 内存屏障 / 内联汇编（tests/lang/atomic.ael）----------
if [ -f tests/lang/atomic.ael ] && [ -x s1/s1 ]; then
    if s1/s1 tests/lang/atomic.ael "$OUT/atomic.bin" >"$OUT/atomic.log" 2>&1; then
        "$OUT/atomic.bin" >"$OUT/atomic.out" 2>&1
        if [ "$(cat "$OUT/atomic.out")" = "$(cat tests/lang/atomic.out)" ]; then
            ok
        else
            bad "ato/bam/hln/adr（输出对不上）"
            diff -u tests/lang/atomic.out "$OUT/atomic.out" | sed -n '1,12p' | sed 's/^/    /'
        fi
        # 机器码里真的要有 lock 前缀（F0）——语义对但没用 lock 就等于没原子
        if command -v objdump >/dev/null 2>&1; then
            if objdump -d "$OUT/atomic.bin" 2>/dev/null | grep -q "lock"; then
                ok
            else
                bad "ato 生成的指令里没有 lock 前缀"
            fi
        fi
    else
        bad "ato/bam/hln/adr 编译失败"
        sed -n '1,6p' "$OUT/atomic.log" | sed 's/^/    /'
    fi
fi

# ---------- 编译器优化：常量折叠 + 相邻 push/pop 合并（tests/lang/opt.ael）----------
if [ -f tests/lang/opt.ael ] && [ -x s1/s1 ]; then
    if s1/s1 tests/lang/opt.ael "$OUT/opt.s" >"$OUT/opt.log" 2>&1; then
        # 1) 常量折叠：2 + 3 * 4 直接算成 14
        if grep -q "  mov rax, 14" "$OUT/opt.s"; then
            ok
        else
            bad "常量折叠没生效（找不到 mov rax, 14）"
            sed -n '1,6p' "$OUT/opt.s" | sed 's/^/    /'
        fi
        # 2) 相邻 push rax / pop 应该已经被合并成 mov
        if grep -A1 "^  push rax$" "$OUT/opt.s" | grep -q "^  pop "; then
            bad "相邻 push rax / pop 没被合并"
        else
            ok
        fi
        # 关掉优化应该能复原（排查开关还在）
        AELIR_NO_PEEP=1 s1/s1 tests/lang/opt.ael "$OUT/opt_nopeep.s" >/dev/null 2>&1
        if grep -A1 "^  push rax$" "$OUT/opt_nopeep.s" | grep -q "^  pop "; then
            ok
        else
            bad "AELIR_NO_PEEP 开关没生效"
        fi
    else
        bad "编译器优化自检源编不过"
        sed -n '1,6p' "$OUT/opt.log" | sed 's/^/    /'
    fi
fi

# ---------- 语言侧：整数位宽边界值（tests/lang/width.ael：2^31/2^32、负数除法、移位、ato）----------
if [ -f tests/lang/width.ael ] && [ -x s1/s1 ]; then
    if s1/s1 tests/lang/width.ael "$OUT/width.bin" >"$OUT/width.log" 2>&1; then
        "$OUT/width.bin" >"$OUT/width.out" 2>&1
        if [ "$(cat "$OUT/width.out")" = "$(cat tests/lang/width.out)" ]; then
            ok
        else
            bad "整数位宽边界值（输出对不上）"
            diff -u tests/lang/width.out "$OUT/width.out" | sed -n '1,14p' | sed 's/^/    /'
        fi
    else
        bad "整数位宽自检源编不过"
        sed -n '1,6p' "$OUT/width.log" | sed 's/^/    /'
    fi
fi

# ---------- 语言侧 fixture 也走 .s / .o 两条链（和 tests/cases 一样三链对齐）----------
# switch 的跳转表只在 exe/.o 上开、.s 走二分派发，这里保证两条链结果一致。
lang3() {
    src=$1; tag=$2
    want="tests/lang/$tag.out"
    asm="$OUT/$tag.s"
    if ! "$S1" "$src" "$asm" >/dev/null 2>&1; then
        bad "$tag(.s 编译)"; return
    fi
    if clang -o "$OUT/$tag.cbin" "$asm" "$OUT/runtime.o" 2>"$OUT/$tag.clang.log"; then
        if [ "$("$OUT/$tag.cbin" 2>&1)" = "$(cat "$want")" ]; then ok; else bad "$tag(.s 输出)"; fi
    else
        bad "$tag(.s 链接)"; sed -n '1,3p' "$OUT/$tag.clang.log" | sed 's/^/    /'
    fi
    if [ ! -f "$OUT/runtime.o" ] && [ -f "$ROOT/s1/runtime.ael" ]; then
        "$S1" "$ROOT/s1/runtime.ael" "$OUT/runtime.o" >/dev/null 2>&1
    fi
    if [ -f "$OUT/runtime.o" ] && "$S1" "$src" "$OUT/$tag.o" >"$OUT/$tag.olog" 2>&1; then
        SDK=$(xcrun --show-sdk-path 2>/dev/null || echo /)
        if ld -o "$OUT/$tag.obin" "$OUT/$tag.o" "$OUT/runtime.o" -lSystem \
              -L"$SDK/usr/lib" -syslibroot "$SDK" -arch x86_64 \
              -platform_version macos 11.0 11.0 2>"$OUT/$tag.ld.log"; then
            if [ "$("$OUT/$tag.obin" 2>&1)" = "$(cat "$want")" ]; then ok; else bad "$tag(.o 输出)"; fi
        else
            bad "$tag(.o 链接)"; sed -n '1,3p' "$OUT/$tag.ld.log" | sed 's/^/    /'
        fi
    else
        bad "$tag(.o 编译)"; sed -n '1,3p' "$OUT/$tag.olog" | sed 's/^/    /'
    fi
}

if [ -x s1/s1 ] && command -v clang >/dev/null 2>&1; then
    for pair in "tests/lang/atomic.ael atomic" "tests/lang/width.ael width" "tests/cases/switch_list.ael switch_list"; do
        file=$(printf '%s' "$pair" | cut -d' ' -f1)
        tag=$(printf '%s' "$pair" | cut -d' ' -f2)
        [ -f "$file" ] || continue
        if [ "$tag" = "switch_list" ]; then
            continue    # 已经在 tests/cases 里跑三条链
        fi
        lang3 "$file" "$tag"
    done
fi

# ---------- 汇编器缓冲频繁 realloc：产物必须逐字节不变 ----------
if [ -x s1/s1 ] && [ -f tests/cases/switch.ael ]; then
    if s1/s1 tests/cases/switch.ael "$OUT/cap_a.bin" >"$OUT/cap_a.log" 2>&1 &&
       AELIR_ASM_SMALL=1 s1/s1 tests/cases/switch.ael "$OUT/cap_b.bin" >>"$OUT/cap_a.log" 2>&1; then
        if cmp -s "$OUT/cap_a.bin" "$OUT/cap_b.bin"; then
            ok
        else
            bad "汇编器小容量 realloc(产物不同)"
        fi
    else
        bad "汇编器小容量 realloc(编译失败)"
        sed -n '1,4p' "$OUT/cap_a.log" | sed 's/^/    /'
    fi
fi

# ---------- 汇编器行编码缓存 / 换行 8 字节扫描：关掉任何一个，产物必须逐字节不变 ----------
# 行编码缓存按「行文本 → 字节」直接贴，跳过解析；关掉它（AELIR_NOCACHE=1）走老路。
# 换行扫描用 8 字节 hasZero；关掉它（AELIR_NOSWAR=1）逐字节扫。两条都拿真 fixture
# 对拍：.o 逐字节相同才算对。
for src in tests/cases/switch_table.ael tests/cases/switch_list.ael tests/cases/buf.ael s1/t_ctl.ael; do
    [ -f "$src" ] || continue
    nm=$(basename "$src" .ael)
    if s1/s1 "$src" "$OUT/ac_a.o" >"$OUT/ac_a.log" 2>&1; then
        for mode in NOCACHE NOSWAR; do
            if env "AELIR_$mode=1" s1/s1 "$src" "$OUT/ac_b.o" >>"$OUT/ac_a.log" 2>&1; then
                if cmp -s "$OUT/ac_a.o" "$OUT/ac_b.o"; then
                    ok
                else
                    bad "汇编器行编码缓存(AELIR_$mode 产物不同 $nm)"
                fi
            else
                bad "汇编器行编码缓存(AELIR_$mode 编译失败 $nm)"
                sed -n '1,4p' "$OUT/ac_a.log" | sed 's/^/    /'
            fi
        done
    else
        bad "汇编器行编码缓存(基线编译失败 $nm)"
        sed -n '1,4p' "$OUT/ac_a.log" | sed 's/^/    /'
    fi
done

# ---------- 越界检查（AELIR_BOUNDS=1）：合法程序行为不变 ----------
if [ -f tests/lang/bounds.ael ] && [ -x s1/s1 ]; then
    if AELIR_BOUNDS=1 s1/s1 tests/lang/bounds.ael "$OUT/bounds.bin" >"$OUT/bounds.log" 2>&1; then
        "$OUT/bounds.bin" >"$OUT/bounds.out" 2>&1
        if [ "$(cat "$OUT/bounds.out")" = "$(cat tests/lang/bounds.out)" ]; then
            ok
        else
            bad "越界检查(合法程序输出变了)"
            diff -u tests/lang/bounds.out "$OUT/bounds.out" | sed -n '1,10p' | sed 's/^/    /'
        fi
    else
        bad "越界检查(开着检查编不过)"
        sed -n '1,6p' "$OUT/bounds.log" | sed 's/^/    /'
    fi
fi

# ---------- 越界检查：真越界必须被抓住（退出码非 0 + stderr 有"越界"）----------
if [ -f tests/lang/bounds_err.ael ] && [ -x s1/s1 ]; then
    if AELIR_BOUNDS=1 s1/s1 tests/lang/bounds_err.ael "$OUT/bounds_err.bin" >"$OUT/be.log" 2>&1; then
        "$OUT/bounds_err.bin" >"$OUT/be.out" 2>"$OUT/be.err"
        code=$?
        if [ $code -ne 0 ] && grep -q "越界" "$OUT/be.err"; then
            ok
        else
            bad "越界检查(越界没抓住：退出码 $code)"
            sed -n '1,3p' "$OUT/be.err" | sed 's/^/    /'
        fi
    else
        bad "越界检查(越界程序编不过)"
        sed -n '1,6p' "$OUT/be.log" | sed 's/^/    /'
    fi
fi

# ---------- DUI 独立引擎（源码在才跑；二进制没有就现编）----------
if [ -f s1/sylvanui/demo.ael ]; then
    if [ ! -x s1/sylvanui/dui_app ]; then
        if ! sh s1/sylvanui/build.sh >"$OUT/dui_app_build.log" 2>&1; then
            bad "dui_app(编不出)"
            sed -n '1,8p' "$OUT/dui_app_build.log" | sed 's/^/    /'
        fi
    fi
    if [ -x s1/sylvanui/dui_app ]; then
        if s1/sylvanui/dui_app --selftest >"$OUT/dui_app.out" 2>&1 && grep -q "dui_app selftest ok" "$OUT/dui_app.out"; then
            ok
        else
            bad "dui_app(自检)"
            sed -n '1,10p' "$OUT/dui_app.out" | sed 's/^/    /'
        fi
    fi
fi

# ---------- 结构体布局随机对拍（要 python3；--all 时跑 40 个 seed）----------
if command -v python3 >/dev/null 2>&1; then
    nseed=20
    [ $ALL -eq 1 ] && nseed=40
    if sh tests/layout/run.sh 1 $nseed >"$OUT/layout.log" 2>&1; then
        ok
    else
        bad "结构体布局随机对拍($nseed 个 seed)"
        tail -6 "$OUT/layout.log" | sed 's/^/    /'
    fi
fi

echo
if [ $fail -eq 0 ]; then
    echo "== 测试全部通过（$pass 项）"
else
    echo "== 通过 $pass 项，失败 $fail 项：$fail_names"
    exit 1
fi
