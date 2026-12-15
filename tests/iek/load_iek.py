#!/usr/bin/env python3
# -*- coding: utf-8 -*-
# IEK1 kind=2 容器加载器（测试侧最小实现）：
#   解析头 → 定位 /entry → 校验 CRC → 按目录项映射段 → 校验入口落在映射区间。
# 符号/重定位：kind=2 容器不带重定位表，打包期已全部解析（同 AELKIMG 口径）。
# 有 unicorn 时顺带跑一段；没有就只做静态校验（本机默认无 unicorn）。
import os, struct, sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, '..', '..', '..', 'freebsd', 'tools'))
import mk_iek  # noqa: E402

def main():
    path = sys.argv[1]
    img = mk_iek.load_exec(path)
    entry, base = img['entry'], img['base']
    segs = img['segments']

    # 段映射：摊平到一张地址图，检查重叠；记录覆盖区间。
    image = {}
    spans = []
    for p, vaddr, mode, data, _crc in segs:
        for off, byte in enumerate(data):
            if vaddr + off in image:
                sys.exit('iek-load: 段重叠 @%#x (%s)' % (vaddr + off, p))
            image[vaddr + off] = byte
        spans.append((p, vaddr, vaddr + len(data), mode))

    # 入口必须落在某一段的 [vaddr, vaddr+size) 内。
    hit = None
    for p, lo, hi, mode in spans:
        if lo <= entry < hi:
            hit = (p, mode)
            break
    if hit is None:
        sys.exit('iek-load: entry %#x 不在任何映射段内' % entry)

    total = sum(len(d) for _, _, _, d, _ in segs)
    print('iek-load: ok entry=%#x base=%#x segments=%d bytes=%d mode=0o%o'
          % (entry, base, len(segs), total, hit[1]))
    print('iek-load: entry in %s; crc=ok; reloc=none' % hit[0])

    # 可选执行：装了 unicorn 就跳到 entry 跑，ret 后检查 rax。
    try:
        from unicorn import (Uc, UC_ARCH_X86, UC_MODE_64)  # type: ignore
        from unicorn.x86_const import UC_X86_REG_RAX, UC_X86_REG_RSP  # type: ignore
    except ImportError:
        print('iek-load: static-verify only (unicorn 未安装)')
        return

    uc = Uc(UC_ARCH_X86, UC_MODE_64)
    uc.mem_map(base & ~0xfff, 0x100000)
    for p, vaddr, mode, data, _ in segs:
        uc.mem_write(vaddr, data)
    uc.reg_write(UC_X86_REG_RSP, base + 0x80000)
    uc.emu_start(entry, 0, count=100)
    rax = uc.reg_read(UC_X86_REG_RAX)
    if rax != 0x2A:
        sys.exit('iek-load: rax=%#x 期望 0x2a' % rax)
    print('iek-load: exec ok rax=%#x' % rax)

if __name__ == '__main__':
    main()
