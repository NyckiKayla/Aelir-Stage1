.intel_syntax noprefix
.text
.globl _main
_main:
  push rbp
  mov rbp, rsp
  sub rsp, 256
  mov rax, 3
  mov qword ptr [rbp-8], rax
  lea rax, [rbp-8]
  mov qword ptr [rbp-24], rax
  mov rax, qword ptr [rbp-24]
  mov rax, qword ptr [rax-0]
  push rax
  pop rdi
  call _bal
  mov rax, qword ptr [rbp-24]
  push rax
  mov rax, 9
  pop rcx
  mov qword ptr [rcx-8], rax
  mov rax, qword ptr [rbp-16]
  push rax
  pop rdi
  call _bal
  mov rax, 0
  leave
  ret
  leave
  ret
.section __TEXT,__cstring
