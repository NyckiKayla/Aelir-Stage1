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
  mov qword ptr [rbp-8], rax
  movsxd rax, dword ptr [rbp-8]
  push rax
  mov rax, 1
  pop rcx
  cmp rcx, rax
  setg al
  movzx rax, al
  cmp rax, 0
  je .Lfalse0
  movsxd rax, dword ptr [rbp-8]
  push rax
  mov rax, 5
  pop rcx
  cmp rcx, rax
  setl al
  movzx rax, al
  cmp rax, 0
  je .Lfalse0
  mov rax, 1
  jmp .Lend0
.Lfalse0:
  xor rax, rax
.Lend0:
  cmp rax, 0
  je .Lfalse1
  mov rax, 1
  push rax
  pop rdi
  call _bal
  jmp .Lend1
.Lfalse1:
.Lend1:
  movsxd rax, dword ptr [rbp-8]
  push rax
  mov rax, 0
  pop rcx
  cmp rcx, rax
  sete al
  movzx rax, al
  cmp rax, 0
  jne .Ltrue2
  movsxd rax, dword ptr [rbp-8]
  push rax
  mov rax, 3
  pop rcx
  cmp rcx, rax
  sete al
  movzx rax, al
  cmp rax, 0
  jne .Ltrue2
  xor rax, rax
  jmp .Lend2
.Ltrue2:
  mov rax, 1
.Lend2:
  cmp rax, 0
  je .Lfalse3
  mov rax, 2
  push rax
  pop rdi
  call _bal
  jmp .Lend3
.Lfalse3:
.Lend3:
  movsxd rax, dword ptr [rbp-8]
  push rax
  mov rax, 4
  pop rcx
  cmp rcx, rax
  sete al
  movzx rax, al
  cmp rax, 0
  sete al
  movzx rax, al
  cmp rax, 0
  je .Lfalse4
  mov rax, 3
  push rax
  pop rdi
  call _bal
  jmp .Lend4
.Lfalse4:
.Lend4:
  mov rax, 0
  leave
  ret
  leave
  ret
.section __TEXT,__cstring
