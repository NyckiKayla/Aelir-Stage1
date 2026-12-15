.intel_syntax noprefix
.text
.globl _main
_main:
  push rbp
  mov rbp, rsp
  sub rsp,      256  
  mov qword ptr [rip+_ael_ina], rdi
  mov qword ptr [rip+_ael_tho], rsi
  lea rax, [rip+.Larr1]
  push rax
  mov rax, 2
  pop rcx
  lea rax, [rcx + rax*8]
  push rax
  mov rax, 99
  pop rcx
  mov qword ptr [rcx], rax
  mov rax, 2
  lea rcx, [rip+.Larr1]
  lea rax, [rcx + rax*8]
  mov qword ptr [rbp-72], rax
  mov rax, qword ptr [rbp-72]
  mov rax, qword ptr [rax]
  push rax
  pop rdi
  call _bal
  mov rax, 1
  imul rax, 16
  lea rcx, [rip+.Larr0+120]
  sub rcx, rax
  push rcx
  mov rax, 5
  pop rcx
  mov qword ptr [rcx-0], rax
  mov rax, 1
  imul rax, 16
  lea rcx, [rip+.Larr0+120]
  sub rcx, rax
  mov rax, rcx
  mov qword ptr [rbp-80], rax
  mov rax, qword ptr [rbp-80]
  mov rax, qword ptr [rax-0]
  push rax
  pop rdi
  call _bal
  mov rax, 2
  imul rax, 16
  add rax, 8
  mov rcx, rax
  neg rcx
  push rcx
  mov rax, 7
  pop rcx
  mov qword ptr [rbp+rcx], rax
  mov rax, 2
  imul rax, 16
  add rax, 8
  mov rcx, rax
  neg rcx
  lea rax, [rbp+rcx]
  mov qword ptr [rbp-80], rax
  mov rax, qword ptr [rbp-80]
  mov rax, qword ptr [rax-0]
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
.Larr1:
  .zero 64
