.intel_syntax noprefix
.text
.globl _main
_main:
  push rbp
  mov rbp, rsp
  sub rsp, 256
  mov rax, 0
  add rax, 15
  mov rcx, rax
  neg rcx
  push rcx
  mov rax, 65
  pop rcx
  mov byte ptr [rbp+rcx], al
  mov rax, 1
  add rax, 15
  mov rcx, rax
  neg rcx
  push rcx
  mov rax, 0
  pop rcx
  mov byte ptr [rbp+rcx], al
  lea rax, [rbp-15]
  push rax
  pop rdi
  call _bha
  mov rax, 0
  leave
  ret
  leave
  ret
.section __TEXT,__cstring
