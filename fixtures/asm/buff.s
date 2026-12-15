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
  lea rax, [rbp-135]
  push rax
  lea rax, [rip+.Lstr1]
  push rax
  pop rsi
  pop rdi
  call _imi
  lea rax, [rbp-135]
  push rax
  mov rax, 42
  push rax
  pop rsi
  pop rdi
  call _fak
  lea rax, [rbp-135]
  push rax
  lea rax, [rip+.Lstr2]
  push rax
  pop rsi
  pop rdi
  call _hla
  lea rax, [rbp-71]
  push rax
  pop rdi
  call _bha
  mov rax, 0
  push rax
  pop rdi
  call _bal
  lea rax, [rbp-135]
  push rax
  pop rdi
  call _bha
  lea rax, [rbp-135]
  push rax
  pop rdi
  call _bud
  push rax
  pop rdi
  call _bal
  mov rax, 0
  leave
  ret
  leave
  ret
.section __TEXT,__cstring
.Lstr0: .asciz "/tmp/x.txt"
.Lstr1: .asciz "mov rax, "
.Lstr2: .asciz "\n"
