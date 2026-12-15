.intel_syntax noprefix
.text
.globl _f
_f:
  push rbp
  mov rbp, rsp
  sub rsp, 256
  mov qword ptr [rbp-8], rdi
  mov rax, qword ptr [rbp-8]
  push rax
  pop rdi
  call _bal
  mov rax, 0
  leave
  ret
  leave
  ret
.globl _main
_main:
  push rbp
  mov rbp, rsp
  sub rsp, 256
  mov rax, 9
  mov qword ptr [rbp-8], rax
  lea rax, [rbp-8]
  push rax
  pop rdi
  call _f
  mov rax, 0
  leave
  ret
  leave
  ret
.section __TEXT,__cstring
