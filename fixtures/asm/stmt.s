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
  mov dword ptr [rbp-16], eax
.Lstart0:
  movsxd rax, dword ptr [rbp-16]
  push rax
  mov rax, 1
  pop rcx
  add rax, rcx
  mov dword ptr [rbp-16], eax
  movsxd rax, dword ptr [rbp-16]
  push rax
  mov rax, 5
  pop rcx
  cmp rcx, rax
  setl al
  movzx rax, al
  cmp rax, 0
  jne .Lstart0
.Lend0:
  movsxd rax, dword ptr [rbp-16]
  push rax
  pop rdi
  call _bal
  movsxd rax, dword ptr [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rax, qword ptr [rbp-24]
  cmp rax, 5
  jne .Lend2
  mov rax, 50
  push rax
  pop rdi
  call _bal
  jmp .Lstart1
.Lend2:
  mov rax, qword ptr [rbp-24]
  cmp rax, 7
  jne .Lend3
  mov rax, 70
  push rax
  pop rdi
  call _bal
  jmp .Lstart1
.Lend3:
  mov rax, 0
  push rax
  pop rdi
  call _bal
.Lstart1:
.Lham_top:
  mov rax, 1
  mov dword ptr [rbp-8], eax
  movsxd rax, dword ptr [rbp-8]
  push rax
  mov rax, 1
  pop rcx
  cmp rcx, rax
  sete al
  movzx rax, al
  cmp rax, 0
  je .Lfalse4
  jmp .Lham_done
  jmp .Lend4
.Lfalse4:
.Lend4:
  mov rax, 999
  push rax
  pop rdi
  call _bal
.Lham_done:
  mov rax, 42
  push rax
  pop rdi
  call _bal
  mov rax, 0
  leave
  ret
  leave
  ret
.section __TEXT,__cstring
