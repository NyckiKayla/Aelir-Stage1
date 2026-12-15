.intel_syntax noprefix
.text
.globl _main
_main:
  push rbp
  mov rbp, rsp
  sub rsp,      256  
  mov qword ptr [rip+_ael_ina], rdi
  mov qword ptr [rip+_ael_tho], rsi
  lea rax, [rbp-16]
  push rax
  lea rax, [rip+.Lstr0]
  push rax
  pop rsi
  pop rdi
  call _imi
  lea rax, [rbp-16]
  push rax
  mov rax, 0
  push rax
  pop rsi
  pop rdi
  call _khi
  push rax
  pop rdi
  call _bal
  lea rax, [rbp-16]
  push rax
  mov rax, 1
  push rax
  pop rsi
  pop rdi
  call _khi
  push rax
  pop rdi
  call _bal
  lea rax, [rbp-16]
  push rax
  mov rax, 3
  push rax
  pop rsi
  pop rdi
  call _khi
  push rax
  pop rdi
  call _bal
  mov rax, 0
  leave
  ret
  leave
  ret
.section __TEXT,__cstring
.Lstr0: .asciz "zulu"
