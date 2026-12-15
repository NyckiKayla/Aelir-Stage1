.intel_syntax noprefix
.text
.globl _main
_main:
  push rbp
  mov rbp, rsp
  sub rsp, 256
  lea rax, [rip+.Lstr0]
  push rax
  mov rax, 420
  push rax
  mov rax, 300
  push rax
  pop rdx
  pop rsi
  pop rdi
  call _ael_win2
  mov qword ptr [rbp-8], rax
  lea rax, [rip+.Lstr1]
  push rax
  pop rdi
  call _ael_cls
  mov qword ptr [rbp-16], rax
  lea rax, [rip+.Lstr2]
  push rax
  pop rdi
  call _ael_sel
  mov qword ptr [rbp-24], rax
  mov rax, qword ptr [rbp-16]
  push rax
  mov rax, qword ptr [rbp-24]
  push rax
  lea rax, [rip+.Lstr3]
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
  mov qword ptr [rbp-32], rax
  lea rax, [rip+.Lstr4]
  push rax
  pop rdi
  call _ael_sel
  mov qword ptr [rbp-40], rax
  mov rax, qword ptr [rbp-8]
  push rax
  mov rax, qword ptr [rbp-40]
  push rax
  mov rax, qword ptr [rbp-32]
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
  lea rax, [rip+.Lstr5]
  push rax
  pop rdi
  call _ael_sel
  mov qword ptr [rbp-48], rax
  mov rax, qword ptr [rbp-8]
  push rax
  mov rax, qword ptr [rbp-48]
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
  lea rax, [rip+.Lstr6]
  push rax
  pop rdi
  call _ael_sel
  mov qword ptr [rbp-56], rax
  mov rax, qword ptr [rbp-8]
  push rax
  mov rax, qword ptr [rbp-56]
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
  call _ael_run
  mov rax, 0
  leave
  ret
  leave
  ret
.section __TEXT,__cstring
.Lstr0: .asciz "aelir L2"
.Lstr1: .asciz "NSString"
.Lstr2: .asciz "stringWithUTF8String:"
.Lstr3: .asciz "made by aelir"
.Lstr4: .asciz "setTitle:"
.Lstr5: .asciz "center"
.Lstr6: .asciz "makeKeyAndOrderFront:"
