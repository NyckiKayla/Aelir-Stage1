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
  mov rax, 7
  mov qword ptr [rbp-8], rax
  movsxd rax, dword ptr [rbp-8]
  push rax
  mov rax, 5
  push rax
  pop rsi
  pop rdi
  call _add
  mov qword ptr [rbp-16], rax
  mov rax, 0
  mov qword ptr [rbp-24], rax
.Lstart0:
  movsxd rax, dword ptr [rbp-24]
  push rax
  mov rax, 3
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
  movsxd rax, dword ptr [rbp-24]
  push rax
  mov rax, 1
  pop rcx
  add rax, rcx
  mov dword ptr [rbp-24], eax
  jmp .Lstart0
.Lend0:
  movsxd rax, dword ptr [rbp-16]
  push rax
  mov rax, 10
  pop rcx
  cmp rcx, rax
  setg al
  movzx rax, al
  cmp rax, 0
  je .Lfalse1
  mov rax, 999
  push rax
  pop rdi
  call _bal
  jmp .Lend1
.Lfalse1:
  mov rax, 1
  neg rax
  push rax
  pop rdi
  call _bal
.Lend1:
  mov rax, 0
  leave
  ret
  leave
  ret
.section __TEXT,__cstring
