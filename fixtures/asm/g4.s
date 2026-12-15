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
  movsxd rax, dword ptr [rbp-8]
  imul rax, 16
  lea rcx, [rip+.Larr0+120]
  sub rcx, rax
  push rcx
  mov rax, 5
  pop rcx
  mov qword ptr [rcx-0], rax
  movsxd rax, dword ptr [rbp-8]
  imul rax, 16
  lea rcx, [rip+.Larr0+120]
  sub rcx, rax
  mov rax, qword ptr [rcx-0]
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
