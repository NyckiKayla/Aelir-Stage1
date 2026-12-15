.intel_syntax noprefix
.text
.globl _main
_main:
  push rbp
  mov rbp, rsp
  sub rsp, 256
  mov rax, 1
  push rax
  pop rdi
  call _nud
  mov rax, 2
  push rax
  pop rdi
  call _nud
  mov rax, 0
  leave
  ret
  leave
  ret
.section __TEXT,__cstring
