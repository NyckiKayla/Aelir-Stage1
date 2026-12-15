.intel_syntax noprefix
.text
.globl _f
_f:
  push rbp
  mov rbp, rsp
  sub rsp,      256  
  lea rax, [rip+.Larr1]
  push rax
  lea rax, [rip+.Larr0]
  push rax
  lea rax, [rip+.Larr2]
  push rax
  mov rax, 0
  pop rcx
  lea rax, [rcx + rax*8]
  mov rax, qword ptr [rax]
  pop rcx
  lea rax, [rcx + rax*8]
  mov rax, qword ptr [rax]
  pop rcx
  lea rax, [rcx + rax*8]
  mov rax, qword ptr [rax]
  leave
  ret
.globl _main
_main:
  push rbp
  mov rbp, rsp
  sub rsp,      256  
  mov qword ptr [rip+_ael_ina], rdi
  mov qword ptr [rip+_ael_tho], rsi
  lea rax, [rip+.Larr0]
  push rax
  mov rax, 0
  pop rcx
  lea rax, [rcx + rax*8]
  push rax
  lea rax, [rip+.Larr1]
  push rax
  mov rax, 1
  pop rcx
  lea rax, [rcx + rax*8]
  push rax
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
