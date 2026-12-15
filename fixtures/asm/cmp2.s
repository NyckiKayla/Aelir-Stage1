.intel_syntax noprefix
.text
.globl _main
_main:
  push rbp
  mov rbp, rsp
  sub rsp,      256  
  mov qword ptr [rip+_ael_ina], rdi
  mov qword ptr [rip+_ael_tho], rsi
  mov rax, 10
  mov dword ptr [rbp-8], eax
  movsxd rax, dword ptr [rbp-8]
  push rax
  mov rax, 5
  pop rcx
  add rax, rcx
  mov dword ptr [rbp-8], eax
  movsxd rax, dword ptr [rbp-8]
  push rax
  mov rax, 2
  pop rcx
  imul rax, rcx
  mov dword ptr [rbp-8], eax
  movsxd rax, dword ptr [rbp-8]
  push rax
  mov rax, 4
  pop rcx
  sub rcx, rax
  mov rax, rcx
  mov dword ptr [rbp-8], eax
  movsxd rax, dword ptr [rbp-8]
  push rax
  mov rax, 3
  pop rcx
  mov r8, rax
  mov rax, rcx
  cqo
  idiv r8
  mov dword ptr [rbp-8], eax
  movsxd rax, dword ptr [rbp-8]
  push rax
  pop rdi
  call _bal
  call _ina
  push rax
  pop rdi
  call _bal
  mov rax, 0
  push rax
  pop rdi
  call _tho
  mov qword ptr [rbp-16], rax
  mov rax, qword ptr [rbp-16]
  push rax
  pop rdi
  call _bha
  mov rax, 0
  leave
  ret
  leave
  ret
.section __TEXT,__cstring
