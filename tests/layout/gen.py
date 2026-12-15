#!/usr/bin/env python3
"""结构体布局对拍生成器：同一份随机规格，分别吐 C 和 Aelir 两份源码，
比 sizeof / offsetof / 位域取值。用法：

    python3 gen.py SEED out.c out.ael

规格覆盖 Aelir 目前承认的结构体写法：
    uhl/fus/ino 标量、指针、标量数组、内嵌结构体、结构体数组、位域组、union、pac
"""
import random
import sys

SC = {
    "uhl": ("unsigned char", "unsigned char", 8),
    "fus": ("short", "short", 16),
    "ino": ("long long", "long long", 64),
    # Aelir 没有 4 字节标量，用「位域宽度超过类型」合成：uhl x: 32 是无符号，
    # fus x: 32 是有符号。这里按 C 的 uint16_t / uint32_t / int32_t 对拍。
    "u16": ("unsigned short", "unsigned short", 16),
    "u32": ("unsigned int", "unsigned int", 32),
    "i32": ("int", "int", 32),
}

# 合成位宽的 Aelir 写法：C 的 uint32_t 就是 uhl 上 32 位宽的位域
AELT = {"u16": "uhl", "u32": "uhl", "i32": "fus"}


class Struct:
    def __init__(self, name, fields, packed, is_union):
        self.name = name
        self.fields = fields
        self.packed = packed
        self.is_union = is_union


def gen_spec(rng, seed, count=6):
    structs = []
    for i in range(count):
        name = "S%d" % i
        is_union = rng.random() < 0.15
        packed = rng.random() < 0.3
        n = rng.randint(1, 4) if is_union else rng.randint(1, 7)
        fields = []
        for j in range(n):
            if is_union:
                kind = rng.choice(["scalar", "bit", "nested", "nested"])
                if kind == "nested" and not structs:
                    kind = "scalar"
            else:
                kinds = ["scalar", "scalar", "arr", "bit", "ptr"]
                if structs:
                    kinds += ["nested", "arrn", "nested"]
                kind = rng.choice(kinds)
            f = {"k": kind, "n": "f%d" % j}
            if kind == "bit":
                f["t"] = rng.choice(list(SC))
            if kind in ("scalar", "arr"):
                # 标量/数组只走 Aelir 真有的类型，合成位宽只在位域里出现
                f["t"] = rng.choice(["uhl", "fus", "ino"])
            if kind == "arr":
                f["len"] = rng.randint(1, 5)
            if kind in ("nested", "arrn"):
                f["st"] = rng.choice(structs).name
                if kind == "arrn":
                    f["len"] = rng.randint(1, 3)
            if kind == "bit":
                left = SC[f["t"]][2]
                grp = []
                if f["t"] in ("u16", "u32", "i32"):
                    # 合成标量只整宽出现，别拆成窄位域（C 那边单元宽度会不一样）
                    grp = [left]
                    left = 0
                if f["t"] == "ino" and packed and rng.random() < 0.2:
                    # 64 位整宽位域前面先占 4 位：这一档会伸到第 9 个字节，
                    # 读的时候得按「低 8 字节右移 + 第 9 字节补高位」拼
                    grp = [4, left]
                    left = 0
                while left > 0 and len(grp) < 3:
                    if len(grp) == 0 and rng.random() < 0.3:
                        w = left          # 整单元宽的位域（8/16/64 位都试）
                    else:
                        w = rng.randint(1, min(left, 12))
                    grp.append(w)
                    left -= w
                f["widths"] = grp
                top = [1 << w for w in grp]
                if f["t"] != "uhl":
                    # signed 位域：只喂正数，避免把「截断」当成布局差异
                    top = [1 << (w - 1) for w in grp]
                f["vals"] = [((seed * 37 + j * 91 + k * 13) % t)
                             for k, t in enumerate(top)]
                # Aelir 里 63/64 位的位域靠 0x7FFF.. 掩码 + 立即数装寄存器，单独留一档
            fields.append(f)
        structs.append(Struct(name, fields, packed, is_union))
    return structs


def ctype(f, structs):
    if f["k"] == "scalar":
        return SC[f["t"]][0]
    if f["k"] == "ptr":
        return "void *"
    if f["k"] == "arr":
        return "%s[%d]" % (SC[f["t"]][0], f["len"])
    if f["k"] == "nested":
        return "%s %s" % (("union" if next(x for x in structs if x.name == f["st"]).is_union else "struct"), f["st"])
    if f["k"] == "arrn":
        return "%s %s[%d]" % (("union" if next(x for x in structs if x.name == f["st"]).is_union else "struct"), f["st"], f["len"])
    raise AssertionError(f["k"])


def c_decl(f, structs):
    t = ctype(f, structs)
    if t.endswith("]"):
        head, tail = t.split("[", 1)
        return "%s%s %s[%s" % (head.strip(), "", f["n"], tail)
    return "%s %s" % (t, f["n"])


def emit_c(structs):
    out = ["#include <stdio.h>", "#include <stddef.h>", "#include <string.h>", ""]
    for s in structs:
        kw = "union" if s.is_union else "struct"
        attr = "__attribute__((packed)) " if s.packed else ""
        out.append("%s %s%s {" % (kw, attr, s.name))
        for f in s.fields:
            if f["k"] == "bit":
                base = SC[f["t"]][1]
                names = ", ".join("%s_%d:%d" % (f["n"], i, w)
                                  for i, w in enumerate(f["widths"]))
                out.append("\t%s %s;" % (base, names))
            else:
                out.append("\t%s;" % c_decl(f, structs))
        out.append("};")
    out.append("")
    out.append("int main() {")
    for s in structs:
        kw = "union" if s.is_union else "struct"
        out.append('  printf("%%zu\\n", sizeof(%s %s));' % (kw, s.name))
        for f in s.fields:
            if f["k"] == "bit":
                for i, v in enumerate(f["vals"]):
                    out.append("  { %s %s z; memset(&z, 0, sizeof(z));"
                               " z.%s_%d = %dULL;"
                               ' printf("%%lld\\n", (long long)z.%s_%d); }'
                               % (kw, s.name, f["n"], i, v, f["n"], i))
            else:
                out.append('  printf("%%zu\\n", offsetof(%s %s, %s));'
                           % (kw, s.name, f["n"]))
    out.append("  return 0;")
    out.append("}")
    return "\n".join(out) + "\n"


def ael_type_of(f):
    if f["k"] == "scalar" or f["k"] == "arr" or f["k"] == "bit":
        return AELT.get(f["t"], f["t"])
    if f["k"] == "ptr":
        return "ude"
    return "isa " + f["st"]


def emit_ael(structs):
    out = []
    for s in structs:
        kw = "nhl" if s.is_union else "isa"
        pre = "pac " if s.packed else ""
        out.append("%s%s %s:" % (pre, kw, s.name))
        for f in s.fields:
            if f["k"] == "bit":
                for i, w in enumerate(f["widths"]):
                    out.append("    %s %s_%d: %d"
                               % (AELT.get(f["t"], f["t"]), f["n"], i, w))
            elif f["k"] == "arr":
                out.append("    %s %s[%d]" % (f["t"], f["n"], f["len"]))
            elif f["k"] == "arrn":
                out.append("    isa %s %s[%d]" % (f["st"], f["n"], f["len"]))
            else:
                out.append("    %s %s" % (ael_type_of(f), f["n"]))
        out.append("")
    out.append("ino main():")
    uid = [0]

    def newv(sname):
        uid[0] += 1
        return "v%d" % uid[0]

    for s in structs:
        out.append("    bal(mag(%s))" % s.name)
        for f in s.fields:
            if f["k"] == "bit":
                for i, v in enumerate(f["vals"]):
                    z = newv(s.name)
                    out.append("    isa %s %s" % (s.name, z))
                    out.append("    %s.%s_%d = %d" % (z, f["n"], i, v))
                    out.append("    bal(%s.%s_%d)" % (z, f["n"], i))
            else:
                z = newv(s.name)
                out.append("    isa %s %s" % (s.name, z))
                out.append("    bal(&%s.%s - &%s)" % (z, f["n"], z))
    out.append("    buy 0")
    return "\n".join(out) + "\n"


def main():
    seed = int(sys.argv[1])
    rng = random.Random(seed)
    structs = gen_spec(rng, seed)
    open(sys.argv[2], "w").write(emit_c(structs))
    open(sys.argv[3], "w").write(emit_ael(structs))


if __name__ == "__main__":
    main()
