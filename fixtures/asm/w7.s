.intel_syntax noprefix
.text
.globl _main
_main:
  push rbp
  mov rbp, rsp
  sub rsp, 256
  lea rax, [rbp-71]
  push rax
  lea rax, [rip+.Lstr0]
  push rax
  pop rsi
  pop rdi
  call _imi
  lea rax, [rbp-71]
  push rax
  pop rdi
  call _strlen
  mov qword ptr [rbp-72], rax
  lea rax, [rbp-71]
  push rax
  pop rdi
  call _bha
  mov rax, qword ptr [rbp-72]
  push rax
  pop rdi
  call _bal
  mov rax, 0
  leave
  ret
  leave
  ret
.section __TEXT,__cstring
.Lstr0: .asciz "abcd"
