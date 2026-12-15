.intel_syntax noprefix
.text
.globl _main
_main:
  push rbp
  mov rbp, rsp
  sub rsp,      256  
  mov qword ptr [rip+_ael_ina], rdi
  mov qword ptr [rip+_ael_tho], rsi
  mov rax, 1
  push rax
  mov rax, 2
  push rax
  mov rax, 3
  pop rcx
  imul rax, rcx
  pop rcx
  add rax, rcx
  mov qword ptr [rbp-8], rax
  mov rax, 1
  push rax
  mov rax, 2
  pop rcx
  add rax, rcx
  push rax
  mov rax, 3
  pop rcx
  imul rax, rcx
  mov qword ptr [rbp-16], rax
  mov rax, 10
  push rax
  mov rax, 3
  pop rcx
  sub rcx, rax
  mov rax, rcx
  push rax
  mov rax, 2
  pop rcx
  sub rcx, rax
  mov rax, rcx
  mov qword ptr [rbp-24], rax
  mov rax, 20
  push rax
  mov rax, 5
  pop rcx
  mov r8, rax
  mov rax, rcx
  cqo
  idiv r8
  push rax
  mov rax, 3
  pop rcx
  mov r8, rax
  mov rax, rcx
  cqo
  idiv r8
  mov rax, rdx
  mov qword ptr [rbp-32], rax
  mov rax, 5
  neg rax
  push rax
  mov rax, 2
  pop rcx
  add rax, rcx
  mov qword ptr [rbp-40], rax
  movsxd rax, dword ptr [rbp-8]
  push rax
  pop rdi
  call _bal
  movsxd rax, dword ptr [rbp-16]
  push rax
  pop rdi
  call _bal
  movsxd rax, dword ptr [rbp-24]
  push rax
  pop rdi
  call _bal
  movsxd rax, dword ptr [rbp-32]
  push rax
  pop rdi
  call _bal
  movsxd rax, dword ptr [rbp-40]
  push rax
  pop rdi
  call _bal
  mov rax, 0
  leave
  ret
  leave
  ret
.section __TEXT,__cstring
