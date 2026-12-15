.intel_syntax noprefix
.text
.globl _fill
_fill:
  push rbp
  mov rbp, rsp
  sub rsp,      256  
  mov qword ptr [rbp-8], rdi
  mov qword ptr [rbp-16], rsi
  mov qword ptr [rbp-24], rdx
  mov rax, 0
  mov dword ptr [rbp-32], eax
.Lstart0:
  movsxd rax, dword ptr [rbp-32]
  push rax
  movsxd rax, dword ptr [rbp-16]
  pop rcx
  cmp rcx, rax
  setl al
  movzx rax, al
  cmp rax, 0
  je .Lend0
  mov rax, qword ptr [rbp-8]
  push rax
  movsxd rax, dword ptr [rbp-32]
  imul rax, 16
  pop rcx
  sub rcx, rax
  push rcx
  movsxd rax, dword ptr [rbp-24]
  push rax
  movsxd rax, dword ptr [rbp-32]
  pop rcx
  add rax, rcx
  pop rcx
  mov qword ptr [rcx-0], rax
  mov rax, qword ptr [rbp-8]
  push rax
  movsxd rax, dword ptr [rbp-32]
  imul rax, 16
  pop rcx
  sub rcx, rax
  push rcx
  mov rax, 0
  pop rcx
  mov qword ptr [rcx-8], rax
  movsxd rax, dword ptr [rbp-32]
  push rax
  mov rax, 1
  pop rcx
  add rax, rcx
  mov dword ptr [rbp-32], eax
  jmp .Lstart0
.Lend0:
  mov rax, 0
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
  imul rax, 0
  add rax, 8
  mov rcx, rax
  neg rcx
  lea rax, [rbp+rcx]
  push rax
  mov rax, 4
  push rax
  mov rax, 100
  push rax
  pop rdx
  pop rsi
  pop rdi
  call _fill
  mov rax, 0
  imul rax, 16
  lea rcx, [rip+.Larr0+120]
  sub rcx, rax
  mov rax, rcx
  push rax
  mov rax, 3
  push rax
  mov rax, 7
  push rax
  pop rdx
  pop rsi
  pop rdi
  call _fill
  mov rax, 2
  imul rax, 0
  add rax, 8
  mov rcx, rax
  neg rcx
  mov rax, qword ptr [rbp+rcx]
  push rax
  pop rdi
  call _bal
  mov rax, 2
  imul rax, 16
  lea rcx, [rip+.Larr0+120]
  sub rcx, rax
  mov rax, qword ptr [rcx-0]
  push rax
  pop rdi
  call _bal
  mov rax, 0
  imul rax, 0
  add rax, 8
  mov rcx, rax
  neg rcx
  mov rax, qword ptr [rbp+rcx]
  push rax
  mov rax, 0
  imul rax, 16
  lea rcx, [rip+.Larr0+120]
  sub rcx, rax
  mov rax, qword ptr [rcx-0]
  pop rcx
  add rax, rcx
  push rax
  pop rdi
  call _bal
  mov rax, 0
  leave
  ret
  leave
  ret
.section __TEXT,__cstring
.section __DATA,__bss
.Larr0:
  .zero 128
