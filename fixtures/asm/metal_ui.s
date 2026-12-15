.intel_syntax noprefix
.text
.globl _aelir_frame
_aelir_frame:
  push rbp
  mov rbp, rsp
  sub rsp, 256
  mov rax, 19
  push rax
  mov rax, 0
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
  call _ael_abi
  mov qword ptr [rbp-16], rax
  mov rax, qword ptr [rbp-16]
  push rax
  mov rax, 0
  pop rcx
  cmp rcx, rax
  setne al
  movzx rax, al
  cmp rax, 0
  je .Lfalse0
  lea rax, [rip+.Larr0]
  push rax
  mov rax, 0
  pop rcx
  lea rax, [rcx + rax*8]
  push rax
  lea rax, [rip+.Larr0]
  push rax
  mov rax, 0
  pop rcx
  lea rax, [rcx + rax*8]
  mov rax, qword ptr [rax]
  push rax
  mov rax, 1
  pop rcx
  add rax, rcx
  pop rcx
  mov qword ptr [rcx], rax
  jmp .Lend0
.Lfalse0:
.Lend0:
  mov rax, 18
  push rax
  mov rax, 1052692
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
  call _ael_abi
  lea rax, [rip+.Larr0]
  push rax
  mov rax, 0
  pop rcx
  lea rax, [rcx + rax*8]
  mov rax, qword ptr [rax]
  push rax
  mov rax, 0
  pop rcx
  cmp rcx, rax
  sete al
  movzx rax, al
  cmp rax, 0
  je .Lfalse1
  mov rax, 16
  push rax
  mov rax, 40
  push rax
  mov rax, 40
  push rax
  mov rax, 180
  push rax
  mov rax, 110
  push rax
  mov rax, 12597547
  push rax
  pop r9
  pop r8
  pop rcx
  pop rdx
  pop rsi
  pop rdi
  call _ael_abi
  jmp .Lend1
.Lfalse1:
  mov rax, 16
  push rax
  mov rax, 40
  push rax
  mov rax, 40
  push rax
  mov rax, 180
  push rax
  mov rax, 110
  push rax
  mov rax, 65280
  push rax
  pop r9
  pop r8
  pop rcx
  pop rdx
  pop rsi
  pop rdi
  call _ael_abi
.Lend1:
  mov rax, 17
  push rax
  mov rax, 40
  push rax
  mov rax, 170
  push rax
  lea rax, [rip+.Lstr0]
  push rax
  mov rax, 20
  push rax
  mov rax, 16777215
  push rax
  pop r9
  pop r8
  pop rcx
  pop rdx
  pop rsi
  pop rdi
  call _ael_abi
  mov rax, 17
  push rax
  mov rax, 40
  push rax
  mov rax, 200
  push rax
  lea rax, [rip+.Lstr1]
  push rax
  mov rax, 18
  push rax
  mov rax, 13421772
  push rax
  pop r9
  pop r8
  pop rcx
  pop rdx
  pop rsi
  pop rdi
  call _ael_abi
  mov rax, 17
  push rax
  mov rax, 40
  push rax
  mov rax, 230
  push rax
  lea rax, [rip+.Lstr2]
  push rax
  mov rax, 18
  push rax
  mov rax, 11184810
  push rax
  pop r9
  pop r8
  pop rcx
  pop rdx
  pop rsi
  pop rdi
  call _ael_abi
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
  mov rax, 640
  push rax
  mov rax, 480
  push rax
  lea rax, [rip+.Lstr3]
  push rax
  pop rdx
  pop rsi
  pop rdi
  call _aelr_run
  mov rax, 0
  leave
  ret
  leave
  ret
.section __TEXT,__cstring
.Lstr0: .asciz "aelir metal ui"
.Lstr1: .asciz "click to toggle"
.Lstr2: .asciz "renderer: 100% metal"
.Lstr3: .asciz "aelir metal ui"
.section __DATA,__bss
.Larr0:
  .zero 64
