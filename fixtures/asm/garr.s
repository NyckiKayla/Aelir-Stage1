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
  mov rax, 3
  pop rcx
  cmp rcx, rax
  setl al
  movzx rax, al
  cmp rax, 0
  je .Lend0
  movsxd rax, dword ptr [rbp-8]
  imul rax, 16
  lea rcx, [rip+.Larr0+120]
  sub rcx, rax
  push rcx
  movsxd rax, dword ptr [rbp-8]
  push rax
  mov rax, 1
  pop rcx
  add rax, rcx
  pop rcx
  mov qword ptr [rcx-0], rax
  movsxd rax, dword ptr [rbp-8]
  imul rax, 16
  lea rcx, [rip+.Larr0+120]
  sub rcx, rax
  push rcx
  movsxd rax, dword ptr [rbp-8]
  push rax
  mov rax, 10
  pop rcx
  imul rax, rcx
  pop rcx
  mov qword ptr [rcx-8], rax
  movsxd rax, dword ptr [rbp-8]
  push rax
  mov rax, 1
  pop rcx
  add rax, rcx
  mov dword ptr [rbp-8], eax
  jmp .Lstart0
.Lend0:
  mov rax, 0
  mov dword ptr [rbp-8], eax
.Lstart1:
  movsxd rax, dword ptr [rbp-8]
  push rax
  mov rax, 3
  pop rcx
  cmp rcx, rax
  setl al
  movzx rax, al
  cmp rax, 0
  je .Lend1
  movsxd rax, dword ptr [rbp-8]
  imul rax, 16
  lea rcx, [rip+.Larr0+120]
  sub rcx, rax
  mov rax, qword ptr [rcx-0]
  push rax
  pop rdi
  call _bal
  movsxd rax, dword ptr [rbp-8]
  imul rax, 16
  lea rcx, [rip+.Larr0+120]
  sub rcx, rax
  mov rax, qword ptr [rcx-8]
  push rax
  pop rdi
  call _bal
  movsxd rax, dword ptr [rbp-8]
  push rax
  mov rax, 1
  pop rcx
  add rax, rcx
  mov dword ptr [rbp-8], eax
  jmp .Lstart1
.Lend1:
  mov rax, 0
  leave
  ret
  leave
  ret
.section __TEXT,__cstring
.section __DATA,__bss
.Larr0:
  .zero 128
