.intel_syntax noprefix
.text
.globl _aelir_frame
_aelir_frame:
  push rbp
  mov rbp, rsp
  sub rsp, 256
  mov rax, 0
  leave
  ret
  leave
  ret
.globl _aelir_render
_aelir_render:
  push rbp
  mov rbp, rsp
  sub rsp, 256
  mov qword ptr [rbp-8], rdi
  mov rax, 0
  leave
  ret
  leave
  ret
.globl _main
_main:
  push rbp
  mov rbp, rsp
  sub rsp, 256
  call _ael_mkdelegate
  mov qword ptr [rbp-8], rax
  mov rax, qword ptr [rbp-8]
  push rax
  lea rax, [rip+.Lstr0]
  push rax
  pop rdi
  sub rsp, 8
  call _ael_sel
  add rsp, 8
  push rax
  lea rax, [rip+.Lstr1]
  push rax
  pop rdi
  call _ael_sel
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
  push rax
  pop rdi
  call _bal
  mov rax, qword ptr [rbp-8]
  push rax
  lea rax, [rip+.Lstr2]
  push rax
  pop rdi
  sub rsp, 8
  call _ael_sel
  add rsp, 8
  push rax
  lea rax, [rip+.Lstr3]
  push rax
  pop rdi
  call _ael_sel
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
  push rax
  pop rdi
  call _bal
  mov rax, qword ptr [rbp-8]
  push rax
  lea rax, [rip+.Lstr4]
  push rax
  pop rdi
  sub rsp, 8
  call _ael_sel
  add rsp, 8
  push rax
  lea rax, [rip+.Lstr5]
  push rax
  pop rdi
  call _ael_sel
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
  push rax
  pop rdi
  call _bal
  mov rax, 0
  leave
  ret
  leave
  ret
.section __TEXT,__cstring
.Lstr0: .asciz "respondsToSelector:"
.Lstr1: .asciz "mouseDown:"
.Lstr2: .asciz "respondsToSelector:"
.Lstr3: .asciz "scrollWheel:"
.Lstr4: .asciz "respondsToSelector:"
.Lstr5: .asciz "drawInMTKView:"
