.intel_syntax noprefix
.text
.globl _isprime
_isprime:
  push rbp
  mov rbp, rsp
  sub rsp,      256  
  mov qword ptr [rbp-8], rdi
  movsxd rax, dword ptr [rbp-8]
  push rax
  mov rax, 2
  pop rcx
  cmp rcx, rax
  setl al
  movzx rax, al
  cmp rax, 0
  je .Lfalse0
  mov rax, 0
  leave
  ret
  jmp .Lend0
.Lfalse0:
.Lend0:
  mov rax, 2
  mov qword ptr [rbp-16], rax
.Lstart1:
  movsxd rax, dword ptr [rbp-16]
  push rax
  movsxd rax, dword ptr [rbp-16]
  pop rcx
  imul rax, rcx
  push rax
  movsxd rax, dword ptr [rbp-8]
  pop rcx
  cmp rcx, rax
  setle al
  movzx rax, al
  cmp rax, 0
  je .Lend1
  movsxd rax, dword ptr [rbp-8]
  push rax
  movsxd rax, dword ptr [rbp-16]
  pop rcx
  mov r8, rax
  mov rax, rcx
  cqo
  idiv r8
  mov rax, rdx
  push rax
  mov rax, 0
  pop rcx
  cmp rcx, rax
  sete al
  movzx rax, al
  cmp rax, 0
  je .Lfalse2
  mov rax, 0
  leave
  ret
  jmp .Lend2
.Lfalse2:
.Lend2:
  movsxd rax, dword ptr [rbp-16]
  push rax
  mov rax, 1
  pop rcx
  add rax, rcx
  mov dword ptr [rbp-16], eax
  jmp .Lstart1
.Lend1:
  mov rax, 1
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
  mov rax, 0
  mov qword ptr [rbp-8], rax
  mov rax, 0
  mov qword ptr [rbp-16], rax
.Lstart3:
  movsxd rax, dword ptr [rbp-16]
  push rax
  mov rax, 1000
  pop rcx
  cmp rcx, rax
  setl al
  movzx rax, al
  cmp rax, 0
  je .Lend3
  movsxd rax, dword ptr [rbp-16]
  push rax
  pop rdi
  call _isprime
  push rax
  mov rax, 1
  pop rcx
  cmp rcx, rax
  sete al
  movzx rax, al
  cmp rax, 0
  je .Lfalse4
  movsxd rax, dword ptr [rbp-8]
  push rax
  mov rax, 1
  pop rcx
  add rax, rcx
  mov dword ptr [rbp-8], eax
  jmp .Lend4
.Lfalse4:
.Lend4:
  movsxd rax, dword ptr [rbp-16]
  push rax
  mov rax, 1
  pop rcx
  add rax, rcx
  mov dword ptr [rbp-16], eax
  jmp .Lstart3
.Lend3:
  movsxd rax, dword ptr [rbp-8]
  push rax
  pop rdi
  call _bal
  mov rax, 0
  leave
  ret
  leave
  ret
.section __TEXT,__cstring
