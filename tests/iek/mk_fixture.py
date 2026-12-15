#!/usr/bin/env python3
# -*- coding: utf-8 -*-
# 造最小 IEK1 可执行容器（kind=2）：一段 payload + /entry 描述符。
# payload = x86-64 `mov rax, 0x2a; ret`（8 字节）；entry=base=0x400000。
import os, sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, '..', '..', '..', 'freebsd', 'tools'))
import mk_iek  # noqa: E402

# 48 C7 C0 2A 00 00 00   mov rax, 0x2a
# C3                      ret
BLOB = bytes([0x48, 0xC7, 0xC0, 0x2A, 0x00, 0x00, 0x00, 0xC3])
BASE = 0x400000

def main():
    out = sys.argv[1]
    mk_iek.pack_exec(
        segments=[('/seg/text', BASE, 0o755, BLOB)],
        entry=BASE, base=BASE, out=out,
        name='iek-min', version='1.0')

if __name__ == '__main__':
    main()
