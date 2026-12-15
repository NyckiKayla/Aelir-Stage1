.intel_syntax noprefix
.text
.globl _main
_main:
  push rbp
  mov rbp, rsp
  sub rsp, 256
  mov rax, 0
  imul rax, 16
  lea rcx, [rip+.Larr0]
  add rax, rcx
  push rax
  mov rax, 5
  pop rcx
  mov qword ptr [rcx+0], rax
  mov rax, 0
  imul rax, 16
  lea rcx, [rip+.Larr0]
  add rax, rcx
  mov rax, qword ptr [rax+0]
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
