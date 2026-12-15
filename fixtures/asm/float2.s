.intel_syntax noprefix
.text
.globl _main
_main:
  push rbp
  mov rbp, rsp
  sub rsp,      256  
  mov qword ptr [rip+_ael_ina], rdi
  mov qword ptr [rip+_ael_tho], rsi
  mov rax, qword ptr [rip+.Lf0]
  mov qword ptr [rbp-8], rax
  mov rax, qword ptr [rip+.Lf1]
  mov qword ptr [rbp-16], rax
  mov rax, qword ptr [rbp-8]
  push rax
  mov rax, qword ptr [rbp-16]
  pop rcx
  mov rsi, rax
  mov rdi, rcx
  call _fmul
  push rax
  pop rdi
  call _fra
  mov rax, qword ptr [rbp-8]
  push rax
  mov rax, qword ptr [rbp-16]
  pop rcx
  mov rsi, rax
  mov rdi, rcx
  call _fsub
  push rax
  pop rdi
  call _fra
  mov rax, qword ptr [rbp-16]
  push rax
  mov rax, qword ptr [rbp-8]
  pop rcx
  mov rsi, rax
  mov rdi, rcx
  call _fdiv
  push rax
  pop rdi
  call _fra
  mov rax, qword ptr [rbp-8]
  push rax
  mov rax, qword ptr [rbp-16]
  pop rcx
  mov rsi, rax
  mov rdi, rcx
  call _fadd
  push rax
  mov rax, qword ptr [rip+.Lf2]
  pop rcx
  mov rsi, rax
  mov rdi, rcx
  call _fmul
  push rax
  pop rdi
  call _fra
  mov rax, qword ptr [rip+.Lf3]
  push rax
  mov rax, qword ptr [rbp-8]
  pop rcx
  mov rsi, rax
  mov rdi, rcx
  call _fsub
  push rax
  pop rdi
  call _fra
  mov rax, qword ptr [rbp-8]
  push rax
  mov rax, qword ptr [rbp-16]
  pop rcx
  mov rsi, rax
  mov rdi, rcx
  call _fle
  push rax
  pop rdi
  call _bal
  mov rax, qword ptr [rbp-8]
  push rax
  mov rax, qword ptr [rbp-16]
  pop rcx
  mov rsi, rax
  mov rdi, rcx
  call _fne
  push rax
  pop rdi
  call _bal
  mov rax, 3
  push rax
  mov rax, 4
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
.section __TEXT,__literal8
.Lf0: .double 2.5
.Lf1: .double 4.0
.Lf2: .double 2.0
.Lf3: .double 0.0
