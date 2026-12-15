.intel_syntax noprefix
.text
.globl _f
_f:
  push rbp
  mov rbp, rsp
  sub rsp,      256  
  lea rax, [rip+.Larr2]
  push rax
  mov rax, 0
  pop rcx
  lea rax, [rcx + rax*8]
  mov rax, qword ptr [rax]
  imul rax, 8
  lea rcx, [rip+.Larr0+24]
  sub rcx, rax
  mov rax, qword ptr [rcx-0]
  imul rax, 8
  lea rcx, [rip+.Larr1+24]
  sub rcx, rax
  mov rax, qword ptr [rcx-0]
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
  imul rax, 8
  lea rcx, [rip+.Larr0+24]
  sub rcx, rax
  push rcx
  mov rax, 1
  pop rcx
  mov qword ptr [rcx-0], rax
  mov rax, 1
  imul rax, 8
  lea rcx, [rip+.Larr1+24]
  sub rcx, rax
  push rcx
  mov rax, 7
  pop rcx
  mov qword ptr [rcx-0], rax
  lea rax, [rip+.Larr2]
  push rax
  mov rax, 0
  pop rcx
  lea rax, [rcx + rax*8]
  push rax
  mov rax, 0
  pop rcx
  mov qword ptr [rcx], rax
  call _f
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
  .zero 32
.Larr1:
  .zero 32
.Larr2:
  .zero 8
