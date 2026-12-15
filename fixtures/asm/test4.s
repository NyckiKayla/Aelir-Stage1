.intel_syntax noprefix
.text
.globl _main
_main:
  push rbp
  mov rbp, rsp
  sub rsp,      256  
  mov qword ptr [rip+_ael_ina], rdi
  mov qword ptr [rip+_ael_tho], rsi
  mov rax, 0
  mov qword ptr [rbp-8], rax
  mov rax, 0
  mov qword ptr [rbp-16], rax
.Lstart0:
  movsxd rax, dword ptr [rbp-8]
  push rax
  mov rax, 4
  pop rcx
  cmp rcx, rax
  setl al
  movzx rax, al
  cmp rax, 0
  je .Lend0
  movsxd rax, dword ptr [rbp-16]
  push rax
  movsxd rax, dword ptr [rbp-8]
  pop rcx
  add rax, rcx
  mov dword ptr [rbp-16], eax
  movsxd rax, dword ptr [rbp-8]
  push rax
  mov rax, 1
  pop rcx
  add rax, rcx
  mov dword ptr [rbp-8], eax
  jmp .Lstart0
.Lend0:
  movsxd rax, dword ptr [rbp-16]
  push rax
  mov rax, 6
  pop rcx
  cmp rcx, rax
  sete al
  movzx rax, al
  cmp rax, 0
  je .Lfalse1
  movsxd rax, dword ptr [rbp-16]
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
