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
  lea rax, [rbp-71]
  push rax
  mov rax, 1537
  push rax
  mov rax, 438
  push rax
  pop rdx
  pop rsi
  pop rdi
  call _open
  mov qword ptr [rbp-72], rax
  mov rax, qword ptr [rbp-72]
  push rax
  lea rax, [rip+.Lstr1]
  push rax
  mov rax, 12
  push rax
  pop rdx
  pop rsi
  pop rdi
  call _write
  mov rax, qword ptr [rbp-72]
  push rax
  pop rdi
  call _close
  mov rax, 1
  push rax
  pop rdi
  call _bal
  mov rax, 0
  leave
  ret
  leave
  ret
.section __TEXT,__cstring
.Lstr0: .asciz "/tmp/w2.txt"
.Lstr1: .asciz "mov rax, 42\n"
