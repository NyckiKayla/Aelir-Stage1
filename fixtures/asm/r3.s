.intel_syntax noprefix
.text
.globl _f
_f:
  push rbp
  mov rbp, rsp
  sub rsp, 256
  mov qword ptr [rbp-8], rdi
  lea rax, [rip+.Larr0]
  push rax
  mov rax, 0
  pop rcx
  lea rax, [rcx + rax*8]
  push rax
  mov rax, qword ptr [rbp-8]
  pop rcx
  mov qword ptr [rcx], rax
  mov rax, 0
  leave
  ret
  leave
  ret
.globl _main
_main:
  push rbp
  mov rbp, rsp
  sub rsp, 256
  mov rax, 5
  push rax
  pop rdi
  call _f
  lea rax, [rip+.Larr0]
  push rax
  mov rax, 0
  pop rcx
  lea rax, [rcx + rax*8]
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
.section __DATA,__bss
.Larr0:
  .zero 64
