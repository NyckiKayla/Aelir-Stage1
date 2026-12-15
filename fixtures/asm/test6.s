.intel_syntax noprefix
.text
.globl _msg
_msg:
  push rbp
  mov rbp, rsp
  sub rsp,      256  
  mov rax, 7
  push rax
  pop rdi
  call _bal
  leave
  ret
.globl _main
_main:
  push rbp
  mov rbp, rsp
  sub rsp,      256  
  mov qword ptr [rip+_ael_ina], rdi
  mov qword ptr [rip+_ael_tho], rsi
  call _msg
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
