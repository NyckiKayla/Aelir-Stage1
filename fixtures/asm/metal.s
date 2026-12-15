.intel_syntax noprefix
.text
.globl _main
_main:
  push rbp
  mov rbp, rsp
  sub rsp, 256
  lea rax, [rip+.Lstr0]
  push rax
  mov rax, 640
  push rax
  mov rax, 480
  push rax
  pop rdx
  pop rsi
  pop rdi
  call _mshim
  mov rax, 0
  leave
  ret
  leave
  ret
.section __TEXT,__cstring
.Lstr0: .asciz "aelir metal"
