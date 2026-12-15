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
  mov dword ptr [rbp-16], eax
  movsxd rax, dword ptr [rbp-16]
  push rax
  pop rdi
  call _guq
  mov rdi, rax
  call _guq
  mov qword ptr [rbp-8], rax
  mov rax, qword ptr [rbp-8]
  push rax
  mov rax, qword ptr [rip+.Lf0]
  pop rcx
  mov rsi, rax
  mov rdi, rcx
  call _fmul
  push rax
  pop rdi
  call _fra
  mov rax, qword ptr [rbp-8]
  push rax
  pop rdi
  call _phe
  push rax
  pop rdi
  call _bal
  mov rax, qword ptr [rip+.Lf1]
  push rax
  pop rdi
  call _fra
  mov rax, qword ptr [rip+.Lf2]
  push rax
  pop rdi
  call _fra
  mov rax, 0
  leave
  ret
  leave
  ret
.section __TEXT,__cstring
.section __TEXT,__literal8
.Lf0: .double 2.0
.Lf1: .double 1e3
.Lf2: .double 2.5e-1
