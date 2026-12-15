#!/usr/bin/env python3
# 从 clang Mach-O 目标里取出 __text 段（支持 32/64 位）。
import struct, sys
def text(path):
    b=open(path,'rb').read()
    magic=struct.unpack_from('<I',b,0)[0]
    if magic==0xfeedface:
        ncmds=struct.unpack_from('<I',b,16)[0]; off=28
    elif magic==0xfeedfacf:
        ncmds=struct.unpack_from('<I',b,16)[0]; off=32
    else:
        raise SystemExit('不是 Mach-O: %#x' % magic)
    for _ in range(ncmds):
        cmd,size=struct.unpack_from('<II',b,off)
        if cmd==1:
            ns=struct.unpack_from('<I',b,off+48)[0]; so=off+56; sw=68
        elif cmd==0x19:
            ns=struct.unpack_from('<I',b,off+64)[0]; so=off+72; sw=80
        else:
            off+=size; continue
        for _ in range(ns):
            sect=b[so:so+sw]
            if sect[:16].rstrip(b'\0')==b'__text':
                if sw==80:
                    sz=struct.unpack_from('<Q',sect,40)[0]
                    do=struct.unpack_from('<I',sect,48)[0]
                else:
                    sz=struct.unpack_from('<I',sect,36)[0]; do=struct.unpack_from('<I',sect,40)[0]
                return b[do:do+sz]
            so+=sw
        off+=size
    raise SystemExit('找不到 __text')
if __name__=='__main__':
    open(sys.argv[2],'wb').write(text(sys.argv[1]))
