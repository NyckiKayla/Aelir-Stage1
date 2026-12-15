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
  mov rax, 0
  mov rcx, rax
  sub rcx, 71
  push rcx
  mov rax, 65
  pop rcx
  mov byte ptr [rbp+rcx], al
  lea rax, [rbp-135]
  push rax
  pop rdi
  call _bha
  lea rax, [rbp-71]
  push rax
  pop rdi
  call _bha
  mov rax, 0
  leave
  ret
  leave
  ret
.section __TEXT,__cstring
.Lstr0: .asciz "/tmp/w5.txt"
.Lstr1: .asciz "abc"
