.intel_syntax noprefix
.text
.globl _setp
_setp:
  push rbp
  mov rbp, rsp
  sub rsp,      256  
  mov qword ptr [rbp-8], rdi
  mov rax, qword ptr [rbp-8]
  push rax
  mov rax, 9
  pop rcx
  mov qword ptr [rcx], rax
  mov rax, 0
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
  mov rax, 0
  mov qword ptr [rbp-8], rax
  lea rax, [rbp-8]
  push rax
  pop rdi
  call _setp
  movsxd rax, dword ptr [rbp-8]
  push rax
  pop rdi
  call _bal
  mov rax, 0
  leave
  ret
  leave
  ret
.section __TEXT,__cstring
