.intel_syntax noprefix
.text
.globl _make
_make:
  push rbp
  mov rbp, rsp
  sub rsp,      256  
  mov qword ptr [rbp-8], rdi
  mov qword ptr [rbp-16], rsi
  mov rax, qword ptr [rbp-8]
  push rax
  movsxd rax, dword ptr [rbp-16]
  pop rcx
  mov qword ptr [rcx-0], rax
  mov rax, qword ptr [rbp-8]
  push rax
  mov rax, 0
  pop rcx
  mov qword ptr [rcx-8], rax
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
  lea rax, [rbp-8]
  push rax
  mov rax, 42
  push rax
  pop rsi
  pop rdi
  call _make
  mov rax, qword ptr [rbp-8]
  push rax
  pop rdi
  call _bal
  mov rax, qword ptr [rbp-8]
  mov qword ptr [rbp-24], rax
  mov rax, qword ptr [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rax, 7
  mov qword ptr [rbp-24], rax
  mov rax, qword ptr [rbp-8]
  push rax
  pop rdi
  call _bal
  mov rax, 0
  leave
  ret
  leave
  ret
.section __TEXT,__cstring
