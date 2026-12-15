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
  imul rax, 8
  add rax, 40
  mov rcx, rax
  neg rcx
  push rcx
  mov rax, 2
  pop rcx
  mov qword ptr [rbp+rcx], rax
  mov rax, 1
  imul rax, 8
  add rax, 8
  mov rcx, rax
  neg rcx
  push rcx
  mov rax, 5
  pop rcx
  mov qword ptr [rbp+rcx], rax
  mov rax, 0
  imul rax, 8
  add rax, 40
  mov rcx, rax
  neg rcx
  mov rax, qword ptr [rbp+rcx]
  push rax
  mov rax, 1
  pop rcx
  sub rcx, rax
  mov rax, rcx
  imul rax, 8
  add rax, 8
  mov rcx, rax
  neg rcx
  mov rax, qword ptr [rbp+rcx]
  push rax
  pop rdi
  call _bal
  mov rax, 0
  leave
  ret
  leave
  ret
.section __TEXT,__cstring
