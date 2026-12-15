.intel_syntax noprefix
.text
.globl _main
_main:
  push rbp
  mov rbp, rsp
  sub rsp,      256  
  mov qword ptr [rip+_ael_ina], rdi
  mov qword ptr [rip+_ael_tho], rsi
  mov rax, 0
  mov rcx, rax
  sub rcx, 64
  push rcx
  mov rax, 0
  pop rcx
  mov byte ptr [rbp+rcx], al
  lea rax, [rbp-64]
  push rax
  mov rax, 0
  push rax
  pop rsi
  pop rdi
  call _fak
  lea rax, [rbp-64]
  push rax
  lea rax, [rip+.Lstr0]
  push rax
  pop rsi
  pop rdi
  call _hla
  lea rax, [rbp-64]
  push rax
  mov rax, 0
  push rax
  mov rax, 42
  pop rcx
  sub rcx, rax
  mov rax, rcx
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
  mov rax, 100
  push rax
  pop rsi
  pop rdi
  call _fak
  lea rax, [rbp-64]
  push rax
  pop rdi
  call _bha
  mov rax, 0
  leave
  ret
  leave
  ret
.section __TEXT,__cstring
.Lstr0: .asciz " "
.Lstr1: .asciz " "
