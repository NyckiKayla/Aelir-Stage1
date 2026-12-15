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
  mov dword ptr [rbp-8], eax
.Lstart0:
  movsxd rax, dword ptr [rbp-8]
  push rax
  mov rax, 10
  pop rcx
  cmp rcx, rax
  setl al
  movzx rax, al
  cmp rax, 0
  je .Lend0
  movsxd rax, dword ptr [rbp-8]
  push rax
  mov rax, 1
  pop rcx
  add rax, rcx
  mov dword ptr [rbp-8], eax
  movsxd rax, dword ptr [rbp-8]
  push rax
  mov rax, 3
  pop rcx
  cmp rcx, rax
  sete al
  movzx rax, al
  cmp rax, 0
  je .Lfalse1
  jmp .Lstart0
  jmp .Lend1
.Lfalse1:
.Lend1:
  movsxd rax, dword ptr [rbp-8]
  push rax
  mov rax, 6
  pop rcx
  cmp rcx, rax
  sete al
  movzx rax, al
  cmp rax, 0
  je .Lfalse2
  jmp .Lend0
  jmp .Lend2
.Lfalse2:
.Lend2:
  movsxd rax, dword ptr [rbp-8]
  push rax
  pop rdi
  call _bal
  jmp .Lstart0
.Lend0:
  mov rax, 99
  push rax
  pop rdi
  call _bal
  mov rax, 0
  leave
  ret
  leave
  ret
.section __TEXT,__cstring
