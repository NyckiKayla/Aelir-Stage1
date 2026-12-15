.intel_syntax noprefix
.text
.globl _sum
_sum:
  push rbp
  mov rbp, rsp
  sub rsp,      256  
  mov qword ptr [rbp-8], rdi
  mov rax, 0
  mov dword ptr [rbp-16], eax
.Lstart0:
  mov rax, qword ptr [rbp-8]
  push rax
  mov rax, 0
  pop rcx
  cmp rcx, rax
  setne al
  movzx rax, al
  cmp rax, 0
  je .Lend0
  movsxd rax, dword ptr [rbp-16]
  push rax
  mov rax, qword ptr [rbp-8]
  mov rax, qword ptr [rax-0]
  pop rcx
  add rax, rcx
  mov dword ptr [rbp-16], eax
  mov rax, qword ptr [rbp-8]
  mov rax, qword ptr [rax-8]
  mov qword ptr [rbp-8], rax
  jmp .Lstart0
.Lend0:
  movsxd rax, dword ptr [rbp-16]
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
  mov rax, 10
  mov qword ptr [rbp-8], rax
  mov rax, 20
  mov qword ptr [rbp-24], rax
  mov rax, 0
  mov qword ptr [rbp-32], rax
  lea rax, [rbp-24]
  mov qword ptr [rbp-16], rax
  lea rax, [rbp-8]
  push rax
  pop rdi
  call _sum
  push rax
  pop rdi
  call _bal
  mov rax, 0
  leave
  ret
  leave
  ret
.section __TEXT,__cstring
