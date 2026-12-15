.intel_syntax noprefix
.text
.globl _main
_main:
  push rbp
  mov rbp, rsp
  sub rsp,      256  
  mov qword ptr [rip+_ael_ina], rdi
  mov qword ptr [rip+_ael_tho], rsi
  mov rax, 3
  mov qword ptr [rbp-8], rax
  lea rax, [rbp-8]
  mov qword ptr [rbp-24], rax
  mov rax, qword ptr [rbp-24]
  mov rax, qword ptr [rax-0]
  push rax
  pop rdi
  call _bal
  mov rax, qword ptr [rbp-24]
  push rax
  mov rax, 9
  pop rcx
  mov qword ptr [rcx-8], rax
  mov rax, qword ptr [rbp-16]
  push rax
  pop rdi
  call _bal
  lea rax, [rip+.Lstr0]
  push rax
  pop rdi
  call _bud
  push rax
  pop rdi
  call _bal
  lea rax, [rip+.Lstr1]
  push rax
  lea rax, [rip+.Lstr2]
  push rax
  pop rsi
  pop rdi
  call _aeq
  push rax
  pop rdi
  call _bal
  lea rax, [rip+.Lstr3]
  push rax
  lea rax, [rip+.Lstr4]
  push rax
  pop rsi
  pop rdi
  call _aeq
  push rax
  pop rdi
  call _bal
  mov rax, 0
  leave
  ret
  leave
  ret
.section __TEXT,__cstring
.Lstr0: .asciz "hello"
.Lstr1: .asciz "ab"
.Lstr2: .asciz "ab"
.Lstr3: .asciz "ab"
.Lstr4: .asciz "ac"
