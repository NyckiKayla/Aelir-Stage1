.intel_syntax noprefix
.text
.globl _main
_main:
  push rbp
  mov rbp, rsp
  sub rsp,      256  
  mov qword ptr [rip+_ael_ina], rdi
  mov qword ptr [rip+_ael_tho], rsi
  lea rax, [rbp-64]
  push rax
  lea rax, [rip+.Lstr0]
  push rax
  pop rsi
  pop rdi
  call _imi
  lea rax, [rbp-64]
  push rax
  mov rax, 1234
  push rax
  pop rsi
  pop rdi
  call _fak
  lea rax, [rbp-64]
  push rax
  lea rax, [rip+.Lstr1]
  push rax
  pop rsi
  pop rdi
  call _hla
  lea rax, [rbp-64]
  push rax
  mov rax, 7
  push rax
  pop rsi
  pop rdi
  call _fak
  lea rax, [rbp-64]
  push rax
  pop rdi
  call _bha
  lea rax, [rbp-64]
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
.Lstr0: .asciz "n="
.Lstr1: .asciz ",-"
