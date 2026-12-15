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
  mov rax, 65
  pop rcx
  mov byte ptr [rbp+rcx], al
  mov rax, 1
  mov rcx, rax
  sub rcx, 64
  push rcx
  mov rax, 66
  pop rcx
  mov byte ptr [rbp+rcx], al
  mov rax, 2
  mov rcx, rax
  sub rcx, 64
  push rcx
  mov rax, 0
  pop rcx
  mov byte ptr [rbp+rcx], al
  lea rax, [rbp-64]
  push rax
  pop rdi
  call _bha
  lea rax, [rbp-64]
  push rax
  lea rax, [rip+.Lstr0]
  push rax
  pop rsi
  pop rdi
  call _hla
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
  lea rax, [rbp-96]
  push rax
  lea rax, [rip+.Lstr1]
  push rax
  pop rsi
  pop rdi
  call _imi
  lea rax, [rbp-96]
  push rax
  pop rdi
  call _bha
  mov rax, 1
  mov rcx, rax
  sub rcx, 96
  movzx rax, byte ptr [rbp+rcx]
  push rax
  pop rdi
  call _bal
  mov rax, 0
  leave
  ret
  leave
  ret
.section __TEXT,__cstring
.Lstr0: .asciz "CD"
.Lstr1: .asciz "zulu"
