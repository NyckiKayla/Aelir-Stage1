.intel_syntax noprefix
.text
.globl _main
_main:
  push rbp
  mov rbp, rsp
  sub rsp, 256
  mov rax, 0
  mov qword ptr [rbp-32], rax
  lea rax, [rbp-24]
  mov qword ptr [rbp-16], rax
  mov rax, qword ptr [rbp-16]
  push rax
  mov rax, 42
  pop rcx
  mov qword ptr [rcx-0], rax
  mov rax, qword ptr [rbp-24]
  push rax
  pop rdi
  call _bal
  mov rax, qword ptr [rbp-16]
  mov rax, qword ptr [rax-0]
  push rax
  pop rdi
  call _bal
  mov rax, 0
  leave
  ret
  leave
  ret
.section __TEXT,__cstring
