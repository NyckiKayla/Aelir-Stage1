.intel_syntax noprefix
.text
.globl _main
_main:
  push rbp
  mov rbp, rsp
  sub rsp,      384  
  lea rax, [rbp-64]
  push rax
  lea rax, [rip+.Lstr0]
  push rax
  pop rsi
  pop rdi
  call _imi
  lea rax, [rbp-128]
  push rax
  lea rax, [rip+.Lstr1]
  push rax
  pop rsi
  pop rdi
  call _imi
  lea rax, [rbp-256]
  push rax
  lea rax, [rip+.Lstr2]
  push rax
  pop rsi
  pop rdi
  call _imi
  mov rax, 0
  mov rcx, rax
  sub rcx, 320
  push rcx
  mov rax, 0
  pop rcx
  mov byte ptr [rbp+rcx], al
  lea rax, [rbp-320]
  push rax
  mov rax, 11
  push rax
  pop rsi
  pop rdi
  call _fak
  lea rax, [rbp-320]
  push rax
  lea rax, [rip+.Lstr3]
  push rax
  pop rsi
  pop rdi
  call _hla
  lea rax, [rbp-320]
  push rax
  pop rdi
  call _bha
  lea rax, [rbp-320]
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
.Lstr0: .asciz "x"
.Lstr1: .asciz "y"
.Lstr2: .asciz "z"
.Lstr3: .asciz "\n"
