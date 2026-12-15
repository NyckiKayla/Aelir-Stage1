.intel_syntax noprefix
.text
.globl _b
_b:
  push rbp
  mov rbp, rsp
  sub rsp,      256  
  mov qword ptr [rbp-8], rdi
  mov rax, qword ptr [rbp-8]
  push rax
  mov rax, 10
  pop rcx
  imul rax, rcx
  leave
  ret
  leave
  ret
.globl _a
_a:
  push rbp
  mov rbp, rsp
  sub rsp,      256  
  mov qword ptr [rbp-8], rdi
  mov rax, qword ptr [rbp-8]
  push rax
  mov rax, 1
  pop rcx
  add rax, rcx
  leave
  ret
  leave
  ret
.globl _main
_main:
  push rbp
  mov rbp, rsp
  sub rsp,      256  
  mov rax, 4
  push rax
  pop rdi
  call _a
  push rax
  pop rdi
  call _bal
  mov rax, 4
  push rax
  pop rdi
  call _b
  push rax
  pop rdi
  call _bal
  mov rax, 0
  leave
  ret
  leave
  ret
.section __TEXT,__cstring
