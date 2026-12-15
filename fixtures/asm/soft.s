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
  movsxd rax, dword ptr [rbp-8]
  push rax
  pop rdi
  call _bal
  mov rax, 0
  mov qword ptr [rbp-16], rax
.Lstart0:
  mov rax, qword ptr [rbp-16]
  push rax
  mov rax, 2
  pop rcx
  cmp rcx, rax
  setl al
  movzx rax, al
  cmp rax, 0
  je .Lend0
  movsxd rax, dword ptr [rbp-16]
  push rax
  pop rdi
  call _bal
.Lstart1:
  mov rax, qword ptr [rbp-16]
  push rax
  mov rax, 1
  pop rcx
  add rax, rcx
  mov qword ptr [rbp-16], rax
  jmp .Lstart0
.Lend0:
  mov rax, 0
  leave
  ret
  leave
  ret
.section __TEXT,__cstring
