.intel_syntax noprefix
.text
.globl _main
_main:
  push rbp
  mov rbp, rsp
  sub rsp, 256
  lea rax, [rbp-8]
  mov qword ptr [rbp-16], rax
  mov rax, qword ptr [rbp-16]
  push rax
  mov rax, 7
  pop rcx
  mov qword ptr [rcx-0], rax
  mov rax, qword ptr [rbp-8]
  push rax
  pop rdi
  call _bal
  mov rax, 0
  leave
  ret
  leave
  ret
.section __TEXT,__cstring
