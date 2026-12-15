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
  imul rax, 16
  add rax, 8
  mov rcx, rax
  neg rcx
  push rcx
  mov rax, 1
  pop rcx
  mov qword ptr [rbp+rcx], rax
  mov rax, 1
  imul rax, 16
  add rax, 8
  mov rcx, rax
  neg rcx
  push rcx
  mov rax, 2
  pop rcx
  mov qword ptr [rbp+rcx], rax
  mov rax, 2
  imul rax, 16
  add rax, 8
  mov rcx, rax
  neg rcx
  push rcx
  mov rax, 3
  pop rcx
  mov qword ptr [rbp+rcx], rax
  mov rax, 3
  imul rax, 16
  add rax, 8
  mov rcx, rax
  neg rcx
  push rcx
  mov rax, 4
  pop rcx
  mov qword ptr [rbp+rcx], rax
  mov rax, 0
  imul rax, 16
  add rax, 8
  mov rcx, rax
  neg rcx
  mov rax, qword ptr [rbp+rcx]
  push rax
  pop rdi
  call _bal
  mov rax, 3
  imul rax, 16
  add rax, 8
  mov rcx, rax
  neg rcx
  mov rax, qword ptr [rbp+rcx]
  push rax
  pop rdi
  call _bal
  mov rax, 2
  imul rax, 16
  add rax, 16
  mov rcx, rax
  neg rcx
  push rcx
  mov rax, 77
  pop rcx
  mov qword ptr [rbp+rcx], rax
  mov rax, 2
  imul rax, 16
  add rax, 16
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
