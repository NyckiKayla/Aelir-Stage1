.intel_syntax noprefix
.text
.globl _lay_zero
_lay_zero:
  push rbp
  mov rbp, rsp
  sub rsp, 256
  lea rax, [rip+.Larr6]
  push rax
  mov rax, 0
  pop rcx
  lea rax, [rcx + rax*8]
  push rax
  mov rax, 0
  pop rcx
  mov qword ptr [rcx], rax
  mov rax, 0
  leave
  ret
  leave
  ret
.globl _lay_col
_lay_col:
  push rbp
  mov rbp, rsp
  sub rsp, 256
  mov qword ptr [rbp-8], rdi
  mov qword ptr [rbp-16], rsi
  mov qword ptr [rbp-24], rdx
  mov qword ptr [rbp-32], rcx
  lea rax, [rip+.Larr6]
  push rax
  mov rax, 0
  pop rcx
  lea rax, [rcx + rax*8]
  mov rax, qword ptr [rax]
  mov qword ptr [rbp-40], rax
  lea rax, [rip+.Larr0]
  push rax
  mov rax, qword ptr [rbp-40]
  pop rcx
  lea rax, [rcx + rax*8]
  push rax
  mov rax, qword ptr [rbp-8]
  pop rcx
  mov qword ptr [rcx], rax
  lea rax, [rip+.Larr1]
  push rax
  mov rax, qword ptr [rbp-40]
  pop rcx
  lea rax, [rcx + rax*8]
  push rax
  mov rax, qword ptr [rbp-16]
  pop rcx
  mov qword ptr [rcx], rax
  lea rax, [rip+.Larr2]
  push rax
  mov rax, qword ptr [rbp-40]
  pop rcx
  lea rax, [rcx + rax*8]
  push rax
  mov rax, qword ptr [rbp-24]
  pop rcx
  mov qword ptr [rcx], rax
  lea rax, [rip+.Larr4]
  push rax
  mov rax, qword ptr [rbp-40]
  pop rcx
  lea rax, [rcx + rax*8]
  push rax
  mov rax, qword ptr [rbp-16]
  pop rcx
  mov qword ptr [rcx], rax
  lea rax, [rip+.Larr5]
  push rax
  mov rax, qword ptr [rbp-40]
  pop rcx
  lea rax, [rcx + rax*8]
  push rax
  mov rax, qword ptr [rbp-32]
  pop rcx
  mov qword ptr [rcx], rax
  lea rax, [rip+.Larr6]
  push rax
  mov rax, 0
  pop rcx
  lea rax, [rcx + rax*8]
  push rax
  mov rax, qword ptr [rbp-40]
  push rax
  mov rax, 1
  pop rcx
  add rax, rcx
  pop rcx
  mov qword ptr [rcx], rax
  mov rax, 0
  leave
  ret
  leave
  ret
.globl _lay_item_h
_lay_item_h:
  push rbp
  mov rbp, rsp
  sub rsp, 256
  mov qword ptr [rbp-8], rdi
  lea rax, [rip+.Larr6]
  push rax
  mov rax, 0
  pop rcx
  lea rax, [rcx + rax*8]
  mov rax, qword ptr [rax]
  push rax
  mov rax, 1
  pop rcx
  sub rcx, rax
  mov rax, rcx
  mov qword ptr [rbp-16], rax
  lea rax, [rip+.Larr0]
  push rax
  mov rax, qword ptr [rbp-16]
  pop rcx
  lea rax, [rcx + rax*8]
  mov rax, qword ptr [rax]
  push rax
  lea rax, [rip+.Larr1]
  push rax
  mov rax, qword ptr [rbp-16]
  pop rcx
  lea rax, [rcx + rax*8]
  mov rax, qword ptr [rax]
  push rax
  mov rax, 1024
  pop rcx
  imul rax, rcx
  pop rcx
  add rax, rcx
  push rax
  lea rax, [rip+.Larr2]
  push rax
  mov rax, qword ptr [rbp-16]
  pop rcx
  lea rax, [rcx + rax*8]
  mov rax, qword ptr [rax]
  push rax
  mov rax, 1048576
  pop rcx
  imul rax, rcx
  pop rcx
  add rax, rcx
  push rax
  mov rax, qword ptr [rbp-8]
  push rax
  mov rax, 1073741824
  pop rcx
  imul rax, rcx
  pop rcx
  add rax, rcx
  mov qword ptr [rbp-24], rax
  lea rax, [rip+.Larr4]
  push rax
  mov rax, qword ptr [rbp-16]
  pop rcx
  lea rax, [rcx + rax*8]
  push rax
  lea rax, [rip+.Larr4]
  push rax
  mov rax, qword ptr [rbp-16]
  pop rcx
  lea rax, [rcx + rax*8]
  mov rax, qword ptr [rax]
  push rax
  mov rax, qword ptr [rbp-8]
  pop rcx
  add rax, rcx
  push rax
  lea rax, [rip+.Larr5]
  push rax
  mov rax, qword ptr [rbp-16]
  pop rcx
  lea rax, [rcx + rax*8]
  mov rax, qword ptr [rax]
  pop rcx
  add rax, rcx
  pop rcx
  mov qword ptr [rcx], rax
  mov rax, qword ptr [rbp-24]
  leave
  ret
  leave
  ret
.globl _lay_close
_lay_close:
  push rbp
  mov rbp, rsp
  sub rsp, 256
  lea rax, [rip+.Larr6]
  push rax
  mov rax, 0
  pop rcx
  lea rax, [rcx + rax*8]
  push rax
  lea rax, [rip+.Larr6]
  push rax
  mov rax, 0
  pop rcx
  lea rax, [rcx + rax*8]
  mov rax, qword ptr [rax]
  push rax
  mov rax, 1
  pop rcx
  sub rcx, rax
  mov rax, rcx
  pop rcx
  mov qword ptr [rcx], rax
  mov rax, 0
  leave
  ret
  leave
  ret
.globl _rxx
_rxx:
  push rbp
  mov rbp, rsp
  sub rsp, 256
  mov qword ptr [rbp-8], rdi
  mov rax, qword ptr [rbp-8]
  push rax
  mov rax, 1024
  pop rcx
  mov r8, rax
  mov rax, rcx
  cqo
  idiv r8
  mov rax, rdx
  leave
  ret
  leave
  ret
.globl _ryy
_ryy:
  push rbp
  mov rbp, rsp
  sub rsp, 256
  mov qword ptr [rbp-8], rdi
  mov rax, qword ptr [rbp-8]
  push rax
  mov rax, 1024
  pop rcx
  mov r8, rax
  mov rax, rcx
  cqo
  idiv r8
  push rax
  mov rax, 1024
  pop rcx
  mov r8, rax
  mov rax, rcx
  cqo
  idiv r8
  mov rax, rdx
  leave
  ret
  leave
  ret
.globl _rww
_rww:
  push rbp
  mov rbp, rsp
  sub rsp, 256
  mov qword ptr [rbp-8], rdi
  mov rax, qword ptr [rbp-8]
  push rax
  mov rax, 1048576
  pop rcx
  mov r8, rax
  mov rax, rcx
  cqo
  idiv r8
  push rax
  mov rax, 1024
  pop rcx
  mov r8, rax
  mov rax, rcx
  cqo
  idiv r8
  mov rax, rdx
  leave
  ret
  leave
  ret
.globl _rhh
_rhh:
  push rbp
  mov rbp, rsp
  sub rsp, 256
  mov qword ptr [rbp-8], rdi
  mov rax, qword ptr [rbp-8]
  push rax
  mov rax, 1073741824
  pop rcx
  mov r8, rax
  mov rax, rcx
  cqo
  idiv r8
  leave
  ret
  leave
  ret
.globl _hit
_hit:
  push rbp
  mov rbp, rsp
  sub rsp, 256
  mov qword ptr [rbp-8], rdi
  mov qword ptr [rbp-16], rsi
  mov qword ptr [rbp-24], rdx
  mov rax, qword ptr [rbp-8]
  push rax
  pop rdi
  call _rxx
  mov qword ptr [rbp-32], rax
  mov rax, qword ptr [rbp-8]
  push rax
  pop rdi
  call _ryy
  mov qword ptr [rbp-40], rax
  mov rax, qword ptr [rbp-8]
  push rax
  pop rdi
  call _rww
  mov qword ptr [rbp-48], rax
  mov rax, qword ptr [rbp-8]
  push rax
  pop rdi
  call _rhh
  mov qword ptr [rbp-56], rax
  mov rax, qword ptr [rbp-16]
  push rax
  mov rax, qword ptr [rbp-32]
  pop rcx
  cmp rcx, rax
  setge al
  movzx rax, al
  cmp rax, 0
  je .Lfalse0
  mov rax, qword ptr [rbp-16]
  push rax
  mov rax, qword ptr [rbp-32]
  push rax
  mov rax, qword ptr [rbp-48]
  pop rcx
  add rax, rcx
  pop rcx
  cmp rcx, rax
  setl al
  movzx rax, al
  cmp rax, 0
  je .Lfalse1
  mov rax, qword ptr [rbp-24]
  push rax
  mov rax, qword ptr [rbp-40]
  pop rcx
  cmp rcx, rax
  setge al
  movzx rax, al
  cmp rax, 0
  je .Lfalse2
  mov rax, qword ptr [rbp-24]
  push rax
  mov rax, qword ptr [rbp-40]
  push rax
  mov rax, qword ptr [rbp-56]
  pop rcx
  add rax, rcx
  pop rcx
  cmp rcx, rax
  setl al
  movzx rax, al
  cmp rax, 0
  je .Lfalse3
  mov rax, 1
  leave
  ret
  jmp .Lend3
.Lfalse3:
.Lend3:
  jmp .Lend2
.Lfalse2:
.Lend2:
  jmp .Lend1
.Lfalse1:
.Lend1:
  jmp .Lend0
.Lfalse0:
.Lend0:
  mov rax, 0
  leave
  ret
  leave
  ret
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
  mov qword ptr [rbp-8], rax
  mov rax, qword ptr [rbp-8]
  push rax
  mov rax, 1
  pop rcx
  cmp rcx, rax
  sete al
  movzx rax, al
  cmp rax, 0
  je .Lfalse4
  mov rax, 20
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
  mov rax, 21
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
  mov qword ptr [rbp-24], rax
  mov rax, 0
  mov qword ptr [rbp-32], rax
.Lstart5:
  mov rax, qword ptr [rbp-32]
  push rax
  mov rax, 4
  pop rcx
  cmp rcx, rax
  setl al
  movzx rax, al
  cmp rax, 0
  je .Lend5
  lea rax, [rip+.Larr7]
  push rax
  mov rax, qword ptr [rbp-32]
  pop rcx
  lea rax, [rcx + rax*8]
  mov rax, qword ptr [rax]
  push rax
  mov rax, qword ptr [rbp-16]
  push rax
  mov rax, qword ptr [rbp-24]
  push rax
  pop rdx
  pop rsi
  pop rdi
  call _hit
  push rax
  mov rax, 1
  pop rcx
  cmp rcx, rax
  sete al
  movzx rax, al
  cmp rax, 0
  je .Lfalse6
  lea rax, [rip+.Larr8]
  push rax
  mov rax, 0
  pop rcx
  lea rax, [rcx + rax*8]
  push rax
  mov rax, qword ptr [rbp-32]
  pop rcx
  mov qword ptr [rcx], rax
  jmp .Lend6
.Lfalse6:
.Lend6:
  mov rax, qword ptr [rbp-32]
  push rax
  mov rax, 1
  pop rcx
  add rax, rcx
  mov qword ptr [rbp-32], rax
  jmp .Lstart5
.Lend5:
  jmp .Lend4
.Lfalse4:
.Lend4:
  mov rax, qword ptr [rbp-8]
  push rax
  mov rax, 6
  pop rcx
  cmp rcx, rax
  sete al
  movzx rax, al
  cmp rax, 0
  je .Lfalse7
  mov rax, 20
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
  mov qword ptr [rbp-40], rax
  mov rax, 21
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
  mov qword ptr [rbp-48], rax
  lea rax, [rip+.Larr9]
  push rax
  mov rax, 0
  pop rcx
  lea rax, [rcx + rax*8]
  push rax
  mov rax, 99
  pop rcx
  mov qword ptr [rcx], rax
  mov rax, 0
  mov qword ptr [rbp-32], rax
.Lstart8:
  mov rax, qword ptr [rbp-32]
  push rax
  mov rax, 4
  pop rcx
  cmp rcx, rax
  setl al
  movzx rax, al
  cmp rax, 0
  je .Lend8
  lea rax, [rip+.Larr7]
  push rax
  mov rax, qword ptr [rbp-32]
  pop rcx
  lea rax, [rcx + rax*8]
  mov rax, qword ptr [rax]
  push rax
  mov rax, qword ptr [rbp-40]
  push rax
  mov rax, qword ptr [rbp-48]
  push rax
  pop rdx
  pop rsi
  pop rdi
  call _hit
  push rax
  mov rax, 1
  pop rcx
  cmp rcx, rax
  sete al
  movzx rax, al
  cmp rax, 0
  je .Lfalse9
  lea rax, [rip+.Larr9]
  push rax
  mov rax, 0
  pop rcx
  lea rax, [rcx + rax*8]
  push rax
  mov rax, qword ptr [rbp-32]
  pop rcx
  mov qword ptr [rcx], rax
  jmp .Lend9
.Lfalse9:
.Lend9:
  mov rax, qword ptr [rbp-32]
  push rax
  mov rax, 1
  pop rcx
  add rax, rcx
  mov qword ptr [rbp-32], rax
  jmp .Lstart8
.Lend8:
  jmp .Lend7
.Lfalse7:
.Lend7:
  mov rax, qword ptr [rbp-8]
  push rax
  mov rax, 7
  pop rcx
  cmp rcx, rax
  sete al
  movzx rax, al
  cmp rax, 0
  je .Lfalse10
  mov rax, 20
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
  mov qword ptr [rbp-56], rax
  mov rax, 21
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
  mov qword ptr [rbp-64], rax
  mov rax, 0
  mov qword ptr [rbp-32], rax
.Lstart11:
  mov rax, qword ptr [rbp-32]
  push rax
  mov rax, 4
  pop rcx
  cmp rcx, rax
  setl al
  movzx rax, al
  cmp rax, 0
  je .Lend11
  lea rax, [rip+.Larr7]
  push rax
  mov rax, qword ptr [rbp-32]
  pop rcx
  lea rax, [rcx + rax*8]
  mov rax, qword ptr [rax]
  push rax
  mov rax, qword ptr [rbp-56]
  push rax
  mov rax, qword ptr [rbp-64]
  push rax
  pop rdx
  pop rsi
  pop rdi
  call _hit
  push rax
  mov rax, 1
  pop rcx
  cmp rcx, rax
  sete al
  movzx rax, al
  cmp rax, 0
  je .Lfalse12
  lea rax, [rip+.Larr8]
  push rax
  mov rax, 0
  pop rcx
  lea rax, [rcx + rax*8]
  push rax
  mov rax, qword ptr [rbp-32]
  pop rcx
  mov qword ptr [rcx], rax
  lea rax, [rip+.Larr11]
  push rax
  mov rax, 0
  pop rcx
  lea rax, [rcx + rax*8]
  push rax
  mov rax, 0
  pop rcx
  mov qword ptr [rcx], rax
  jmp .Lend12
.Lfalse12:
.Lend12:
  mov rax, qword ptr [rbp-32]
  push rax
  mov rax, 1
  pop rcx
  add rax, rcx
  mov qword ptr [rbp-32], rax
  jmp .Lstart11
.Lend11:
  jmp .Lend10
.Lfalse10:
.Lend10:
  mov rax, qword ptr [rbp-8]
  push rax
  mov rax, 5
  pop rcx
  cmp rcx, rax
  sete al
  movzx rax, al
  cmp rax, 0
  je .Lfalse13
  mov rax, 27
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
  mov qword ptr [rbp-72], rax
  mov rax, qword ptr [rbp-72]
  push rax
  mov rax, 48
  pop rcx
  cmp rcx, rax
  sete al
  movzx rax, al
  cmp rax, 0
  je .Lfalse14
  lea rax, [rip+.Larr10]
  push rax
  mov rax, 0
  pop rcx
  lea rax, [rcx + rax*8]
  push rax
  lea rax, [rip+.Larr10]
  push rax
  mov rax, 0
  pop rcx
  lea rax, [rcx + rax*8]
  mov rax, qword ptr [rax]
  push rax
  mov rax, 1
  pop rcx
  add rax, rcx
  push rax
  mov rax, 4
  pop rcx
  mov r8, rax
  mov rax, rcx
  cqo
  idiv r8
  mov rax, rdx
  pop rcx
  mov qword ptr [rcx], rax
  jmp .Lend14
.Lfalse14:
.Lend14:
  mov rax, qword ptr [rbp-72]
  push rax
  mov rax, 36
  pop rcx
  cmp rcx, rax
  sete al
  movzx rax, al
  cmp rax, 0
  je .Lfalse15
  lea rax, [rip+.Larr8]
  push rax
  mov rax, 0
  pop rcx
  lea rax, [rcx + rax*8]
  push rax
  lea rax, [rip+.Larr10]
  push rax
  mov rax, 0
  pop rcx
  lea rax, [rcx + rax*8]
  mov rax, qword ptr [rax]
  pop rcx
  mov qword ptr [rcx], rax
  jmp .Lend15
.Lfalse15:
.Lend15:
  jmp .Lend13
.Lfalse13:
.Lend13:
  mov rax, qword ptr [rbp-8]
  push rax
  mov rax, 4
  pop rcx
  cmp rcx, rax
  sete al
  movzx rax, al
  cmp rax, 0
  je .Lfalse16
  mov rax, 27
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
  mov qword ptr [rbp-80], rax
  lea rax, [rip+.Larr11]
  push rax
  mov rax, 0
  pop rcx
  lea rax, [rcx + rax*8]
  push rax
  lea rax, [rip+.Larr11]
  push rax
  mov rax, 0
  pop rcx
  lea rax, [rcx + rax*8]
  mov rax, qword ptr [rax]
  push rax
  mov rax, qword ptr [rbp-80]
  push rax
  mov rax, 20
  pop rcx
  imul rax, rcx
  pop rcx
  add rax, rcx
  pop rcx
  mov qword ptr [rcx], rax
  jmp .Lend16
.Lfalse16:
.Lend16:
  mov rax, 18
  push rax
  mov rax, 1052948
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
  mov rax, 17
  push rax
  mov rax, 24
  push rax
  mov rax, 16
  push rax
  lea rax, [rip+.Lstr0]
  push rax
  mov rax, 22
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
  call _lay_zero
  mov rax, 24
  push rax
  mov rax, 60
  push rax
  mov rax, 260
  push rax
  mov rax, 12
  push rax
  pop rcx
  pop rdx
  pop rsi
  pop rdi
  call _lay_col
  mov rax, 44
  push rax
  pop rdi
  call _lay_item_h
  mov qword ptr [rbp-88], rax
  mov rax, 44
  push rax
  pop rdi
  call _lay_item_h
  mov qword ptr [rbp-96], rax
  mov rax, 44
  push rax
  pop rdi
  call _lay_item_h
  mov qword ptr [rbp-104], rax
  mov rax, 44
  push rax
  pop rdi
  call _lay_item_h
  mov qword ptr [rbp-112], rax
  call _lay_close
  lea rax, [rip+.Larr7]
  push rax
  mov rax, 0
  pop rcx
  lea rax, [rcx + rax*8]
  push rax
  mov rax, qword ptr [rbp-88]
  pop rcx
  mov qword ptr [rcx], rax
  lea rax, [rip+.Larr7]
  push rax
  mov rax, 1
  pop rcx
  lea rax, [rcx + rax*8]
  push rax
  mov rax, qword ptr [rbp-96]
  pop rcx
  mov qword ptr [rcx], rax
  lea rax, [rip+.Larr7]
  push rax
  mov rax, 2
  pop rcx
  lea rax, [rcx + rax*8]
  push rax
  mov rax, qword ptr [rbp-104]
  pop rcx
  mov qword ptr [rcx], rax
  lea rax, [rip+.Larr7]
  push rax
  mov rax, 3
  pop rcx
  lea rax, [rcx + rax*8]
  push rax
  mov rax, qword ptr [rbp-112]
  pop rcx
  mov qword ptr [rcx], rax
  mov rax, 0
  mov qword ptr [rbp-32], rax
.Lstart17:
  mov rax, qword ptr [rbp-32]
  push rax
  mov rax, 4
  pop rcx
  cmp rcx, rax
  setl al
  movzx rax, al
  cmp rax, 0
  je .Lend17
  lea rax, [rip+.Larr7]
  push rax
  mov rax, qword ptr [rbp-32]
  pop rcx
  lea rax, [rcx + rax*8]
  mov rax, qword ptr [rax]
  mov qword ptr [rbp-120], rax
  mov rax, qword ptr [rbp-120]
  push rax
  pop rdi
  call _rxx
  mov qword ptr [rbp-128], rax
  mov rax, qword ptr [rbp-120]
  push rax
  pop rdi
  call _ryy
  mov qword ptr [rbp-136], rax
  mov rax, qword ptr [rbp-120]
  push rax
  pop rdi
  call _rww
  mov qword ptr [rbp-144], rax
  mov rax, qword ptr [rbp-120]
  push rax
  pop rdi
  call _rhh
  mov qword ptr [rbp-152], rax
  lea rax, [rip+.Larr8]
  push rax
  mov rax, 0
  pop rcx
  lea rax, [rcx + rax*8]
  mov rax, qword ptr [rax]
  push rax
  mov rax, qword ptr [rbp-32]
  pop rcx
  cmp rcx, rax
  sete al
  movzx rax, al
  cmp rax, 0
  je .Lfalse18
  mov rax, 24
  push rax
  mov rax, qword ptr [rbp-128]
  push rax
  mov rax, qword ptr [rbp-136]
  push rax
  mov rax, qword ptr [rbp-144]
  push rax
  mov rax, qword ptr [rbp-152]
  push rax
  mov rax, 167772160
  push rax
  mov rax, 2254540
  pop rcx
  add rax, rcx
  push rax
  pop r9
  pop r8
  pop rcx
  pop rdx
  pop rsi
  pop rdi
  call _ael_abi
  jmp .Lend18
.Lfalse18:
  lea rax, [rip+.Larr9]
  push rax
  mov rax, 0
  pop rcx
  lea rax, [rcx + rax*8]
  mov rax, qword ptr [rax]
  push rax
  mov rax, qword ptr [rbp-32]
  pop rcx
  cmp rcx, rax
  sete al
  movzx rax, al
  cmp rax, 0
  je .Lfalse19
  mov rax, 24
  push rax
  mov rax, qword ptr [rbp-128]
  push rax
  mov rax, qword ptr [rbp-136]
  push rax
  mov rax, qword ptr [rbp-144]
  push rax
  mov rax, qword ptr [rbp-152]
  push rax
  mov rax, 167772160
  push rax
  mov rax, 6118749
  pop rcx
  add rax, rcx
  push rax
  pop r9
  pop r8
  pop rcx
  pop rdx
  pop rsi
  pop rdi
  call _ael_abi
  jmp .Lend19
.Lfalse19:
  mov rax, 24
  push rax
  mov rax, qword ptr [rbp-128]
  push rax
  mov rax, qword ptr [rbp-136]
  push rax
  mov rax, qword ptr [rbp-144]
  push rax
  mov rax, qword ptr [rbp-152]
  push rax
  mov rax, 167772160
  push rax
  mov rax, 3158064
  pop rcx
  add rax, rcx
  push rax
  pop r9
  pop r8
  pop rcx
  pop rdx
  pop rsi
  pop rdi
  call _ael_abi
.Lend19:
.Lend18:
  mov rax, 28
  push rax
  lea rax, [rip+.Lstr1]
  push rax
  mov rax, 18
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
  mov qword ptr [rbp-160], rax
  mov rax, 17
  push rax
  mov rax, qword ptr [rbp-128]
  push rax
  mov rax, qword ptr [rbp-144]
  push rax
  mov rax, qword ptr [rbp-160]
  pop rcx
  sub rcx, rax
  mov rax, rcx
  push rax
  mov rax, 2
  pop rcx
  mov r8, rax
  mov rax, rcx
  cqo
  idiv r8
  pop rcx
  add rax, rcx
  push rax
  mov rax, qword ptr [rbp-136]
  push rax
  mov rax, qword ptr [rbp-152]
  push rax
  mov rax, 22
  pop rcx
  sub rcx, rax
  mov rax, rcx
  push rax
  mov rax, 2
  pop rcx
  mov r8, rax
  mov rax, rcx
  cqo
  idiv r8
  pop rcx
  add rax, rcx
  push rax
  lea rax, [rip+.Lstr2]
  push rax
  mov rax, 18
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
  lea rax, [rip+.Larr10]
  push rax
  mov rax, 0
  pop rcx
  lea rax, [rcx + rax*8]
  mov rax, qword ptr [rax]
  push rax
  mov rax, qword ptr [rbp-32]
  pop rcx
  cmp rcx, rax
  sete al
  movzx rax, al
  cmp rax, 0
  je .Lfalse20
  mov rax, 16
  push rax
  mov rax, qword ptr [rbp-128]
  push rax
  mov rax, 3
  pop rcx
  sub rcx, rax
  mov rax, rcx
  push rax
  mov rax, qword ptr [rbp-136]
  push rax
  mov rax, 3
  pop rcx
  sub rcx, rax
  mov rax, rcx
  push rax
  mov rax, qword ptr [rbp-144]
  push rax
  mov rax, 6
  pop rcx
  add rax, rcx
  push rax
  mov rax, 2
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
  mov rax, 16
  push rax
  mov rax, qword ptr [rbp-128]
  push rax
  mov rax, 3
  pop rcx
  sub rcx, rax
  mov rax, rcx
  push rax
  mov rax, qword ptr [rbp-136]
  push rax
  mov rax, qword ptr [rbp-152]
  pop rcx
  add rax, rcx
  push rax
  mov rax, 1
  pop rcx
  add rax, rcx
  push rax
  mov rax, qword ptr [rbp-144]
  push rax
  mov rax, 6
  pop rcx
  add rax, rcx
  push rax
  mov rax, 2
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
  mov rax, 16
  push rax
  mov rax, qword ptr [rbp-128]
  push rax
  mov rax, 3
  pop rcx
  sub rcx, rax
  mov rax, rcx
  push rax
  mov rax, qword ptr [rbp-136]
  push rax
  mov rax, 3
  pop rcx
  sub rcx, rax
  mov rax, rcx
  push rax
  mov rax, 2
  push rax
  mov rax, qword ptr [rbp-152]
  push rax
  mov rax, 6
  pop rcx
  add rax, rcx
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
  mov rax, 16
  push rax
  mov rax, qword ptr [rbp-128]
  push rax
  mov rax, qword ptr [rbp-144]
  pop rcx
  add rax, rcx
  push rax
  mov rax, 1
  pop rcx
  add rax, rcx
  push rax
  mov rax, qword ptr [rbp-136]
  push rax
  mov rax, 3
  pop rcx
  sub rcx, rax
  mov rax, rcx
  push rax
  mov rax, 2
  push rax
  mov rax, qword ptr [rbp-152]
  push rax
  mov rax, 6
  pop rcx
  add rax, rcx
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
  jmp .Lend20
.Lfalse20:
.Lend20:
  mov rax, qword ptr [rbp-32]
  push rax
  mov rax, 1
  pop rcx
  add rax, rcx
  mov qword ptr [rbp-32], rax
  jmp .Lstart17
.Lend17:
  mov rax, 25
  push rax
  mov rax, 24
  push rax
  mov rax, 250
  push rax
  mov rax, 380
  push rax
  mov rax, 120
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
  mov rax, 0
  mov qword ptr [rbp-168], rax
.Lstart21:
  mov rax, qword ptr [rbp-168]
  push rax
  mov rax, 8
  pop rcx
  cmp rcx, rax
  setl al
  movzx rax, al
  cmp rax, 0
  je .Lend21
  mov rax, 258
  push rax
  mov rax, qword ptr [rbp-168]
  push rax
  mov rax, 22
  pop rcx
  imul rax, rcx
  pop rcx
  add rax, rcx
  push rax
  lea rax, [rip+.Larr11]
  push rax
  mov rax, 0
  pop rcx
  lea rax, [rcx + rax*8]
  mov rax, qword ptr [rax]
  pop rcx
  add rax, rcx
  mov qword ptr [rbp-176], rax
  mov rax, 17
  push rax
  mov rax, 32
  push rax
  mov rax, qword ptr [rbp-136]
  push rax
  lea rax, [rip+.Lstr3]
  push rax
  mov rax, 16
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
  mov rax, 26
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
  mov rax, qword ptr [rbp-168]
  push rax
  mov rax, 1
  pop rcx
  add rax, rcx
  mov qword ptr [rbp-168], rax
  jmp .Lstart21
.Lend21:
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
  mov rax, 360
  push rax
  mov rax, 240
  push rax
  lea rax, [rip+.Lstr4]
  push rax
  pop rdx
  pop rsi
  pop rdi
  call _aelr_open
  mov rax, 640
  push rax
  mov rax, 480
  push rax
  lea rax, [rip+.Lstr5]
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
.Lstr0: .asciz "layout + events"
.Lstr1: .asciz "button"
.Lstr2: .asciz "button"
.Lstr3: .asciz "scrollable row"
.Lstr4: .asciz "aelir window 2"
.Lstr5: .asciz "aelir layout demo"
.section __DATA,__bss
.Larr0:
  .zero 512
.Larr1:
  .zero 512
.Larr2:
  .zero 512
.Larr3:
  .zero 512
.Larr4:
  .zero 512
.Larr5:
  .zero 512
.Larr6:
  .zero 512
.Larr7:
  .zero 64
.Larr8:
  .zero 32
.Larr9:
  .zero 32
.Larr10:
  .zero 32
.Larr11:
  .zero 32
