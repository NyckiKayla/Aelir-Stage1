.intel_syntax noprefix
.text
.globl _main
_main:
  push rbp
  mov rbp, rsp
  sub rsp, 256
  mov rax, 3
  mov qword ptr [rbp-8], rax
.Lstart0:
  mov rax, qword ptr [rbp-8]
  push rax
  mov rax, 0
  pop rcx
  cmp rcx, rax
  setne al
  movzx rax, al
  cmp rax, 0
  je .Lend0
  mov rax, qword ptr [rbp-8]
  push rax
  mov rax, 1
  pop rcx
  sub rcx, rax
  mov rax, rcx
  mov qword ptr [rbp-8], rax
  jmp .Lstart0
.Lend0:
  mov rax, qword ptr [rbp-8]
  push rax
  pop rdi
  call _bal
  mov rax, 0
  leave
  ret
  leave
  ret
.section __TEXT,__cstring
