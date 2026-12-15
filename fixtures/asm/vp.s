.intel_syntax noprefix
.text
.globl _bump
_bump:
  push rbp
  mov rbp, rsp
  sub rsp, 256
  mov qword ptr [rbp-8], rdi
  mov rax, rdi
  mov rdx, qword ptr [rax-0]
  mov qword ptr [rbp-8], rdx
  mov rdx, qword ptr [rax-8]
  mov qword ptr [rbp-16], rdx
  mov rax, qword ptr [rbp-8]
  push rax
  mov rax, 100
  pop rcx
  add rax, rcx
  mov qword ptr [rbp-8], rax
  mov rax, qword ptr [rbp-8]
  leave
  ret
  leave
  ret
.globl _main
_main:
  push rbp
  mov rbp, rsp
  sub rsp, 256
  mov rax, 5
  mov qword ptr [rbp-8], rax
  lea rax, [rbp-8]
  push rax
  pop rdi
  call _bump
  push rax
  pop rdi
  call _bal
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
