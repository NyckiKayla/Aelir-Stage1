.intel_syntax noprefix
.text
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
  mov qword ptr [rbp-16], rax
  mov rax, qword ptr [rbp-8]
  push rax
  mov rax, qword ptr [rbp-16]
  pop rcx
  add rax, rcx
  push rax
  pop rdi
  call _bal
  mov rax, 0
  leave
  ret
  leave
  ret
.section __TEXT,__cstring
