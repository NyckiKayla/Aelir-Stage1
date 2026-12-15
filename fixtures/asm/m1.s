.intel_syntax noprefix
.text
.globl _main
_main:
  push rbp
  mov rbp, rsp
  sub rsp, 256
  lea rax, [rip+.Lstr0]
  push rax
  pop rdi
  call _ael_cls
  mov qword ptr [rbp-8], rax
  lea rax, [rip+.Lstr1]
  push rax
  pop rdi
  call _ael_sel
  mov qword ptr [rbp-16], rax
  mov rax, qword ptr [rbp-8]
  push rax
  mov rax, qword ptr [rbp-16]
  push rax
  mov rax, 0
  push rax
  mov rax, 0
  push rax
  mov rax, 0
  push rax
  mov rax, 0
  push rax
  pop r9
  pop r8
  pop rcx
  pop rdx
  pop rsi
  pop rdi
  call _ael_msg
  mov qword ptr [rbp-24], rax
  mov rax, qword ptr [rbp-24]
  push rax
  pop rdi
  call _bal
  mov rax, 0
  leave
  ret
  leave
  ret
.section __TEXT,__cstring
.Lstr0: .asciz "NSApplication"
.Lstr1: .asciz "sharedApplication"
