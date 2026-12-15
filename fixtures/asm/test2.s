.intel_syntax noprefix
.text
.globl _fact
_fact:
  push rbp
  mov rbp, rsp
  sub rsp,      256  
  mov qword ptr [rbp-8], rdi
  movsxd rax, dword ptr [rbp-8]
  push rax
  mov rax, 1
  pop rcx
  cmp rcx, rax
  setle al
  movzx rax, al
  cmp rax, 0
  je .Lfalse0
  mov rax, 1
  leave
  ret
  jmp .Lend0
.Lfalse0:
.Lend0:
  movsxd rax, dword ptr [rbp-8]
  push rax
  movsxd rax, dword ptr [rbp-8]
  push rax
  mov rax, 1
  pop rcx
  sub rcx, rax
  mov rax, rcx
  push rax
  pop rdi
  sub rsp, 8
  call _fact
  add rsp, 8
  pop rcx
  imul rax, rcx
  leave
  ret
  leave
  ret
.globl _main
_main:
  push rbp
  mov rbp, rsp
  sub rsp,      256  
  mov qword ptr [rip+_ael_ina], rdi
  mov qword ptr [rip+_ael_tho], rsi
  mov rax, 5
  push rax
  pop rdi
  call _fact
  push rax
  pop rdi
  call _bal
  mov rax, 1
  push rax
  pop rdi
  call _fact
  push rax
  pop rdi
  call _bal
  mov rax, 0
  leave
  ret
  leave
  ret
.section __TEXT,__cstring
