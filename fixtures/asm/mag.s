.intel_syntax noprefix
.text
.globl _get
_get:
  push rbp
  mov rbp, rsp
  sub rsp,      256  
  mov qword ptr [rbp-8], rdi
  mov rax, qword ptr [rbp-8]
  mov rax, qword ptr [rax-0]
  leave
  ret
  leave
  ret
.globl _main
_main:
  push rbp
  mov rbp, rsp
  sub rsp,      256  
  mov qword ptr [rip+_ael_ina], rdi
  mov qword ptr [rip+_ael_tho], rsi
  mov rax, 5
  mov qword ptr [rbp-8], rax
  lea rax, [rbp-8]
  push rax
  pop rdi
  call _get
  push rax
  pop rdi
  call _bal
  mov rax, 4
  push rax
  pop rdi
  call _bal
  mov rax, 2
  push rax
  pop rdi
  call _bal
  mov rax, 1
  push rax
  pop rdi
  call _bal
  mov rax, 8
  push rax
  pop rdi
  call _bal
  mov rax, 0
  leave
  ret
  leave
  ret
.section __TEXT,__cstring
