.intel_syntax noprefix
.text
.globl _main
_main:
  push rbp
  mov rbp, rsp
  sub rsp,      256  
  mov qword ptr [rip+_ael_ina], rdi
  mov qword ptr [rip+_ael_tho], rsi
  mov rax, 0
  push rax
  pop rdi
  call _bal
  mov rax, 1
  push rax
  pop rdi
  call _bal
  mov rax, 10
  push rax
  pop rdi
  call _bal
  mov rax, 11
  push rax
  pop rdi
  call _bal
  mov rax, 0
  leave
  ret
  leave
  ret
.section __TEXT,__cstring
