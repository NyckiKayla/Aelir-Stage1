.intel_syntax noprefix
.text
.globl _main
_main:
  push rbp
  mov rbp, rsp
  sub rsp,      256  
  mov qword ptr [rip+_ael_ina], rdi
  mov qword ptr [rip+_ael_tho], rsi
  lea rax, [rip+.Lstr0]
  push rax
  pop rdi
  call _bha
  lea rax, [rip+.Lstr1]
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
.Lstr0: .asciz "ni\303\251 \317\200 \344\275\240\345\245\275"
.Lstr1: .asciz "\317\200"
