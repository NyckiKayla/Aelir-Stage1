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
  mov qword ptr [rbp-48], rax
.Lstart0:
  movsxd rax, dword ptr [rbp-48]
  push rax
  mov rax, 5
  pop rcx
  cmp rcx, rax
  setl al
  movzx rax, al
  cmp rax, 0
  je .Lend0
  movsxd rax, dword ptr [rbp-48]
  imul rax, 8
  add rax, 8
  mov rcx, rax
  neg rcx
  push rcx
  movsxd rax, dword ptr [rbp-48]
  push rax
  mov rax, 10
  pop rcx
  imul rax, rcx
  pop rcx
  mov qword ptr [rbp+rcx], rax
  movsxd rax, dword ptr [rbp-48]
  push rax
  mov rax, 1
  pop rcx
  add rax, rcx
  mov dword ptr [rbp-48], eax
  jmp .Lstart0
.Lend0:
  mov rax, 0
  mov qword ptr [rbp-56], rax
  mov rax, 0
  mov dword ptr [rbp-48], eax
.Lstart1:
  movsxd rax, dword ptr [rbp-48]
  push rax
  mov rax, 5
  pop rcx
  cmp rcx, rax
  setl al
  movzx rax, al
  cmp rax, 0
  je .Lend1
  movsxd rax, dword ptr [rbp-56]
  push rax
  movsxd rax, dword ptr [rbp-48]
  imul rax, 8
  add rax, 8
  mov rcx, rax
  neg rcx
  mov rax, qword ptr [rbp+rcx]
  pop rcx
  add rax, rcx
  mov dword ptr [rbp-56], eax
  movsxd rax, dword ptr [rbp-48]
  push rax
  mov rax, 1
  pop rcx
  add rax, rcx
  mov dword ptr [rbp-48], eax
  jmp .Lstart1
.Lend1:
  movsxd rax, dword ptr [rbp-56]
  push rax
  pop rdi
  call _bal
  mov rax, 0
  leave
  ret
  leave
  ret
.section __TEXT,__cstring
