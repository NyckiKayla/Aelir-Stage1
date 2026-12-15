.intel_syntax noprefix
.text
.globl _main
_main:
  push rbp
  mov rbp, rsp
  sub rsp, 256
  mov rax, 1
  mov qword ptr [rbp-8], rax
  mov rax, 2
  mov qword ptr [rbp-24], rax
  mov rax, 0
  mov qword ptr [rbp-32], rax
  lea rax, [rbp-24]
  mov qword ptr [rbp-16], rax
  mov rax, qword ptr [rbp-16]
  mov rax, qword ptr [rax-0]
  push rax
  pop rdi
  call _bal
  mov rax, qword ptr [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rax, qword ptr [rbp-40]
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
