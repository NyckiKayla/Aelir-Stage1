.intel_syntax noprefix
.text
.globl _main
_main:
  push rbp
  mov rbp, rsp
  sub rsp, 256
  mov rax, 3
  mov qword ptr [rbp-8], rax
  lea rax, [rip+.Lstr0]
  push rax
  pop rdi
  call _bud
  push rax
  pop rdi
  call _bal
  mov rax, 0
  leave
  ret
  leave
  ret
.section __TEXT,__cstring
.Lstr0: .asciz "hello"
