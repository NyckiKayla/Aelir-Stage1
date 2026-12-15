.intel_syntax noprefix
.text
.globl _main
_main:
  push rbp
  mov rbp, rsp
  sub rsp,      256  
  mov qword ptr [rip+_ael_ina], rdi
  mov qword ptr [rip+_ael_tho], rsi
  mov rax, 7
  mov qword ptr [rbp-8], rax
  mov rax, 0
  mov qword ptr [rbp-16], rax
  lea rax, [rbp-8]
  mov qword ptr [rbp-24], rax
  mov rax, qword ptr [rbp-24]
  mov rax, qword ptr [rax]
  mov dword ptr [rbp-16], eax
  movsxd rax, dword ptr [rbp-16]
  push rax
  pop rdi
  call _bal
  mov rax, 0
  leave
  ret
  leave
  ret
.section __TEXT,__cstring
