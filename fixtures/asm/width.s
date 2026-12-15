.intel_syntax noprefix
.text
.globl _main
_main:
  push rbp
  mov rbp, rsp
  sub rsp,      256  
  mov qword ptr [rip+_ael_ina], rdi
  mov qword ptr [rip+_ael_tho], rsi
  mov rax, 5000000000
  mov dword ptr [rbp-8], eax
  movsxd rax, dword ptr [rbp-8]
  push rax
  pop rdi
  call _bal
  mov rax, 70000
  mov word ptr [rbp-16], ax
  movsx rax, word ptr [rbp-16]
  push rax
  pop rdi
  call _bal
  mov rax, 5000000000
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
