.intel_syntax noprefix
.text
.globl _main
_main:
  push rbp
  mov rbp, rsp
  sub rsp, 256
  lea rax, [rip+.Lstr0]
  push rax
  mov rax, 420
  push rax
  mov rax, 300
  push rax
  pop rdx
  pop rsi
  pop rdi
  call _ael_win2
  call _ael_run
  mov rax, 0
  leave
  ret
  leave
  ret
.section __TEXT,__cstring
.Lstr0: .asciz "win2 only"
