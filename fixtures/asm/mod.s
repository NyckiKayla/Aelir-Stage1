.intel_syntax noprefix
.text
.globl _add
_add:
  push rbp
  mov rbp, rsp
  sub rsp,      256  
  mov qword ptr [rbp-8], rdi
  mov qword ptr [rbp-16], rsi
  movsxd rax, dword ptr [rbp-8]
  push rax
  movsxd rax, dword ptr [rbp-16]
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
  mov rax, 2
  push rax
  mov rax, 3
  push rax
  pop rsi
  pop rdi
  call _add
  push rax
  pop rdi
  call _bal
  mov rax, 0
  leave
  ret
  leave
  ret
.section __TEXT,__cstring
