.intel_syntax noprefix
.text
.globl _main
_main:
  push rbp
  mov rbp, rsp
  sub rsp, 256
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
  lea rax, [rbp-128]
  push rax
  mov rax, 42
  push rax
  pop rsi
  pop rdi
  call _fak
  lea rax, [rbp-128]
  push rax
  lea rax, [rip+.Lstr2]
  push rax
  pop rsi
  pop rdi
  call _hla
  mov rax, 12
  mov qword ptr [rbp-144], rax
  mov rax, qword ptr [rbp-144]
  push rax
  pop rdi
  call _bal
  lea rax, [rbp-128]
  push rax
  pop rdi
  call _bha
  lea rax, [rbp-64]
  push rax
  mov rax, 1537
  push rax
  mov rax, 438
  push rax
  pop rdx
  pop rsi
  pop rdi
  call _open
  mov qword ptr [rbp-136], rax
  mov rax, qword ptr [rbp-136]
  push rax
  lea rax, [rbp-128]
  push rax
  mov rax, qword ptr [rbp-144]
  push rax
  pop rdx
  pop rsi
  pop rdi
  call _write
  mov rax, qword ptr [rbp-136]
  push rax
  pop rdi
  call _close
  lea rax, [rbp-128]
  push rax
  pop rdi
  call _bha
  mov rax, 0
  leave
  ret
  leave
  ret
.section __TEXT,__cstring
.Lstr0: .asciz "/tmp/w3.txt"
.Lstr1: .asciz "mov rax, "
.Lstr2: .asciz "\n"
