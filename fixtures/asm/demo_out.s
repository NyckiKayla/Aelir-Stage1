.intel_syntax noprefix
.text
.globl _main
_main:
  push rbp
  mov rbp, rsp
  sub rsp,      256  
  mov qword ptr [rip+_ael_ina], rdi
  mov qword ptr [rip+_ael_tho], rsi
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
  lea rax, [rbp-128]
  push rax
  pop rdi
  call _bud
  mov dword ptr [rbp-144], eax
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
  mov dword ptr [rbp-136], eax
  movsxd rax, dword ptr [rbp-136]
  push rax
  lea rax, [rbp-128]
  push rax
  movsxd rax, dword ptr [rbp-144]
  push rax
  pop rdx
  pop rsi
  pop rdi
  call _write
  movsxd rax, dword ptr [rbp-136]
  push rax
  pop rdi
  call _close
  lea rax, [rbp-128]
  push rax
  pop rdi
  call _bha
  movsxd rax, dword ptr [rbp-144]
  push rax
  pop rdi
  call _bal
  mov rax, 0
  leave
  ret
  leave
  ret
.section __TEXT,__cstring
.Lstr0: .asciz "/tmp/aelir_out.txt"
.Lstr1: .asciz "mov rax, "
.Lstr2: .asciz "\n"
