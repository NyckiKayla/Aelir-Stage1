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
  mov dword ptr [rbp-8], eax
  movsxd rax, dword ptr [rbp-8]
  mov rdi, rax
  call _guq
  mov qword ptr [rbp-16], rax
  mov rax, qword ptr [rbp-16]
  push rax
  pop rdi
  call _fra
  mov rax, qword ptr [rbp-16]
  push rax
  mov rax, qword ptr [rip+.Lf0]
  pop rcx
  mov rsi, rax
  mov rdi, rcx
  call _fadd
  push rax
  pop rdi
  call _fra
  mov rax, qword ptr [rip+.Lf1]
  mov qword ptr [rbp-16], rax
  mov rax, qword ptr [rbp-16]
  mov rdi, rax
  call _phe
  mov dword ptr [rbp-8], eax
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
.section __TEXT,__literal8
.Lf0: .double 1.0
.Lf1: .double 2.75
