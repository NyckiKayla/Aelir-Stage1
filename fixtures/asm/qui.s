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
  imul rax, 8
  add rax, 8
  mov rcx, rax
  neg rcx
  push rcx
  mov rax, 10
  pop rcx
  mov qword ptr [rbp+rcx], rax
  mov rax, 1
  imul rax, 8
  add rax, 8
  mov rcx, rax
  neg rcx
  push rcx
  mov rax, 20
  pop rcx
  mov qword ptr [rbp+rcx], rax
  mov rax, 2
  imul rax, 8
  add rax, 8
  mov rcx, rax
  neg rcx
  push rcx
  mov rax, 30
  pop rcx
  mov qword ptr [rbp+rcx], rax
  mov rax, 0
  mov qword ptr [rbp-32], rax
  xor rax, rax
  mov qword ptr [rbp-48], rax
.Lstart0:
  mov rax, qword ptr [rbp-48]
  push rax
  mov rax, 3
  pop rcx
  cmp rcx, rax
  setl al
  movzx rax, al
  cmp rax, 0
  je .Lend0
  lea rax, [rbp-8]
  push rax
  mov rax, qword ptr [rbp-48]
  pop rcx
  imul rax, 8
  sub rcx, rax
  mov rax, rcx
  mov rax, qword ptr [rax]
  mov qword ptr [rbp-40], rax
  movsxd rax, dword ptr [rbp-32]
  push rax
  movsxd rax, dword ptr [rbp-40]
  pop rcx
  add rax, rcx
  mov dword ptr [rbp-32], eax
  mov rax, qword ptr [rbp-48]
  push rax
  mov rax, 1
  pop rcx
  add rax, rcx
  mov qword ptr [rbp-48], rax
  jmp .Lstart0
.Lend0:
  movsxd rax, dword ptr [rbp-32]
  push rax
  pop rdi
  call _bal
  mov rax, 0
  leave
  ret
  leave
  ret
.section __TEXT,__cstring
