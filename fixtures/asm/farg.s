.intel_syntax noprefix
.text
.globl _addv
_addv:
  push rbp
  mov rbp, rsp
  sub rsp,      256  
  mov qword ptr [rbp-8], rdi
  mov qword ptr [rbp-16], rsi
  mov rax, qword ptr [rbp-8]
  mov rax, qword ptr [rax-0]
  push rax
  mov rax, qword ptr [rbp-16]
  mov rax, qword ptr [rax-0]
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
  mov qword ptr [rip+_ael_ina], rdi
  mov qword ptr [rip+_ael_tho], rsi
  mov rax, 3
  mov qword ptr [rbp-8], rax
  mov rax, 4
  mov qword ptr [rbp-24], rax
  lea rax, [rbp-8]
  push rax
  lea rax, [rbp-24]
  push rax
  pop rsi
  pop rdi
  call _addv
  push rax
  pop rdi
  call _bal
  mov rax, 0
  leave
  ret
  leave
  ret
.section __TEXT,__cstring
