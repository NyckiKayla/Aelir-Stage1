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
  mov dword ptr [rbp-40], eax
.Lstart0:
  movsxd rax, dword ptr [rbp-40]
  push rax
  mov rax, 4
  pop rcx
  cmp rcx, rax
  setl al
  movzx rax, al
  cmp rax, 0
  je .Lend0
  movsxd rax, dword ptr [rbp-40]
  imul rax, 8
  add rax, 8
  mov rcx, rax
  neg rcx
  push rcx
  movsxd rax, dword ptr [rbp-40]
  push rax
  mov rax, 10
  pop rcx
  imul rax, rcx
  pop rcx
  mov qword ptr [rbp+rcx], rax
  movsxd rax, dword ptr [rbp-40]
  push rax
  mov rax, 1
  pop rcx
  add rax, rcx
  mov dword ptr [rbp-40], eax
  jmp .Lstart0
.Lend0:
  mov rax, 2
  imul rax, 8
  add rax, 8
  mov rcx, rax
  neg rcx
  mov rax, qword ptr [rbp+rcx]
  push rax
  pop rdi
  call _bal
  mov rax, 3
  imul rax, 8
  add rax, 8
  mov rcx, rax
  neg rcx
  lea rax, [rbp+rcx]
  mov qword ptr [rbp-48], rax
  mov rax, qword ptr [rbp-48]
  mov rax, qword ptr [rax]
  push rax
  pop rdi
  call _bal
  mov rax, 0
  leave
  ret
  leave
  ret
.section __TEXT,__cstring
