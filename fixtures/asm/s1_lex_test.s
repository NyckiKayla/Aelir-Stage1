.intel_syntax noprefix
.text
.globl _read_all
_read_all:
  push rbp
  mov rbp, rsp
  sub rsp,      256  
  mov qword ptr [rbp-8], rdi
  mov qword ptr [rbp-16], rsi
  mov qword ptr [rbp-24], rdx
  mov rax, qword ptr [rbp-24]
  push rax
  mov rax, 0
  push rax
  mov rax, 0
  push rax
  pop rdx
  pop rsi
  pop rdi
  call _open
  mov dword ptr [rbp-32], eax
  movsxd rax, dword ptr [rbp-32]
  push rax
  mov rax, 0
  pop rcx
  cmp rcx, rax
  setl al
  movzx rax, al
  cmp rax, 0
  je .Lfalse0
  mov rax, 0
  push rax
  mov rax, 1
  pop rcx
  sub rcx, rax
  mov rax, rcx
  leave
  ret
  jmp .Lend0
.Lfalse0:
.Lend0:
  mov rax, 0
  mov dword ptr [rbp-48], eax
.Lstart1:
  mov rax, 1
  cmp rax, 0
  je .Lend1
  movsxd rax, dword ptr [rbp-32]
  push rax
  mov rax, qword ptr [rbp-8]
  push rax
  movsxd rax, dword ptr [rbp-48]
  pop rcx
  add rax, rcx
  push rax
  movsxd rax, dword ptr [rbp-16]
  push rax
  movsxd rax, dword ptr [rbp-48]
  pop rcx
  sub rcx, rax
  mov rax, rcx
  push rax
  mov rax, 1
  pop rcx
  sub rcx, rax
  mov rax, rcx
  push rax
  pop rdx
  pop rsi
  pop rdi
  call _read
  mov dword ptr [rbp-40], eax
  movsxd rax, dword ptr [rbp-40]
  push rax
  mov rax, 0
  pop rcx
  cmp rcx, rax
  setle al
  movzx rax, al
  cmp rax, 0
  je .Lfalse2
  jmp .Lend1
  jmp .Lend2
.Lfalse2:
.Lend2:
  movsxd rax, dword ptr [rbp-48]
  push rax
  movsxd rax, dword ptr [rbp-40]
  pop rcx
  add rax, rcx
  mov dword ptr [rbp-48], eax
  jmp .Lstart1
.Lend1:
  movsxd rax, dword ptr [rbp-32]
  push rax
  pop rdi
  call _close
  mov rax, qword ptr [rbp-8]
  push rax
  movsxd rax, dword ptr [rbp-48]
  push rax
  mov rax, 0
  push rax
  pop rdx
  pop rsi
  pop rdi
  call _bek
  movsxd rax, dword ptr [rbp-48]
  leave
  ret
  leave
  ret
.globl _load_lines
_load_lines:
  push rbp
  mov rbp, rsp
  sub rsp,      256  
  mov qword ptr [rbp-8], rdi
  mov qword ptr [rbp-16], rsi
  mov rax, 0
  mov dword ptr [rbp-24], eax
  mov rax, 0
  mov dword ptr [rbp-32], eax
.Lstart3:
  movsxd rax, dword ptr [rbp-24]
  push rax
  movsxd rax, dword ptr [rbp-16]
  pop rcx
  cmp rcx, rax
  setl al
  movzx rax, al
  cmp rax, 0
  je .Lend3
  mov rax, 0
  mov dword ptr [rbp-40], eax
.Lstart4:
  mov rax, qword ptr [rbp-8]
  push rax
  movsxd rax, dword ptr [rbp-24]
  push rax
  pop rsi
  pop rdi
  call _khi
  push rax
  mov rax, 32
  pop rcx
  cmp rcx, rax
  sete al
  movzx rax, al
  cmp rax, 0
  je .Lend4
  movsxd rax, dword ptr [rbp-24]
  push rax
  mov rax, 1
  pop rcx
  add rax, rcx
  mov dword ptr [rbp-24], eax
  movsxd rax, dword ptr [rbp-40]
  push rax
  mov rax, 1
  pop rcx
  add rax, rcx
  mov dword ptr [rbp-40], eax
  jmp .Lstart4
.Lend4:
  movsxd rax, dword ptr [rbp-32]
  imul rax, 24
  lea rcx, [rip+.Larr0+196600]
  sub rcx, rax
  push rcx
  movsxd rax, dword ptr [rbp-24]
  pop rcx
  mov qword ptr [rcx-0], rax
  movsxd rax, dword ptr [rbp-32]
  imul rax, 24
  lea rcx, [rip+.Larr0+196600]
  sub rcx, rax
  push rcx
  movsxd rax, dword ptr [rbp-40]
  pop rcx
  mov qword ptr [rcx-16], rax
.Lstart5:
  movsxd rax, dword ptr [rbp-24]
  push rax
  movsxd rax, dword ptr [rbp-16]
  pop rcx
  cmp rcx, rax
  setl al
  movzx rax, al
  cmp rax, 0
  je .Lfalse6
  mov rax, qword ptr [rbp-8]
  push rax
  movsxd rax, dword ptr [rbp-24]
  push rax
  pop rsi
  pop rdi
  call _khi
  push rax
  mov rax, 10
  pop rcx
  cmp rcx, rax
  setne al
  movzx rax, al
  cmp rax, 0
  je .Lfalse6
  mov rax, 1
  jmp .Lend6
.Lfalse6:
  xor rax, rax
.Lend6:
  cmp rax, 0
  je .Lend5
  movsxd rax, dword ptr [rbp-24]
  push rax
  mov rax, 1
  pop rcx
  add rax, rcx
  mov dword ptr [rbp-24], eax
  jmp .Lstart5
.Lend5:
  movsxd rax, dword ptr [rbp-24]
  mov dword ptr [rbp-48], eax
  movsxd rax, dword ptr [rbp-48]
  push rax
  movsxd rax, dword ptr [rbp-32]
  imul rax, 24
  lea rcx, [rip+.Larr0+196600]
  sub rcx, rax
  mov rax, qword ptr [rcx-0]
  pop rcx
  cmp rcx, rax
  setg al
  movzx rax, al
  cmp rax, 0
  je .Lfalse7
  mov rax, qword ptr [rbp-8]
  push rax
  movsxd rax, dword ptr [rbp-48]
  push rax
  mov rax, 1
  pop rcx
  sub rcx, rax
  mov rax, rcx
  push rax
  pop rsi
  pop rdi
  call _khi
  push rax
  mov rax, 13
  pop rcx
  cmp rcx, rax
  sete al
  movzx rax, al
  cmp rax, 0
  je .Lfalse7
  mov rax, 1
  jmp .Lend7
.Lfalse7:
  xor rax, rax
.Lend7:
  cmp rax, 0
  je .Lfalse8
  movsxd rax, dword ptr [rbp-48]
  push rax
  mov rax, 1
  pop rcx
  sub rcx, rax
  mov rax, rcx
  mov dword ptr [rbp-48], eax
  jmp .Lend8
.Lfalse8:
.Lend8:
  movsxd rax, dword ptr [rbp-32]
  imul rax, 24
  lea rcx, [rip+.Larr0+196600]
  sub rcx, rax
  push rcx
  movsxd rax, dword ptr [rbp-48]
  push rax
  movsxd rax, dword ptr [rbp-32]
  imul rax, 24
  lea rcx, [rip+.Larr0+196600]
  sub rcx, rax
  mov rax, qword ptr [rcx-0]
  pop rcx
  sub rcx, rax
  mov rax, rcx
  pop rcx
  mov qword ptr [rcx-8], rax
  movsxd rax, dword ptr [rbp-32]
  push rax
  mov rax, 1
  pop rcx
  add rax, rcx
  mov dword ptr [rbp-32], eax
  movsxd rax, dword ptr [rbp-24]
  push rax
  movsxd rax, dword ptr [rbp-16]
  pop rcx
  cmp rcx, rax
  setl al
  movzx rax, al
  cmp rax, 0
  je .Lfalse9
  movsxd rax, dword ptr [rbp-24]
  push rax
  mov rax, 1
  pop rcx
  add rax, rcx
  mov dword ptr [rbp-24], eax
  jmp .Lend9
.Lfalse9:
.Lend9:
  jmp .Lstart3
.Lend3:
  lea rax, [rip+.Larr2]
  push rax
  mov rax, 0
  pop rcx
  lea rax, [rcx + rax*8]
  push rax
  movsxd rax, dword ptr [rbp-32]
  pop rcx
  mov qword ptr [rcx], rax
  movsxd rax, dword ptr [rbp-32]
  leave
  ret
  leave
  ret
.globl _is_word
_is_word:
  push rbp
  mov rbp, rsp
  sub rsp,      256  
  mov qword ptr [rbp-8], rdi
  movsxd rax, dword ptr [rbp-8]
  push rax
  mov rax, 65
  pop rcx
  cmp rcx, rax
  setge al
  movzx rax, al
  cmp rax, 0
  je .Lfalse10
  movsxd rax, dword ptr [rbp-8]
  push rax
  mov rax, 90
  pop rcx
  cmp rcx, rax
  setle al
  movzx rax, al
  cmp rax, 0
  je .Lfalse10
  mov rax, 1
  jmp .Lend10
.Lfalse10:
  xor rax, rax
.Lend10:
  cmp rax, 0
  je .Lfalse11
  mov rax, 1
  leave
  ret
  jmp .Lend11
.Lfalse11:
.Lend11:
  movsxd rax, dword ptr [rbp-8]
  push rax
  mov rax, 97
  pop rcx
  cmp rcx, rax
  setge al
  movzx rax, al
  cmp rax, 0
  je .Lfalse12
  movsxd rax, dword ptr [rbp-8]
  push rax
  mov rax, 122
  pop rcx
  cmp rcx, rax
  setle al
  movzx rax, al
  cmp rax, 0
  je .Lfalse12
  mov rax, 1
  jmp .Lend12
.Lfalse12:
  xor rax, rax
.Lend12:
  cmp rax, 0
  je .Lfalse13
  mov rax, 1
  leave
  ret
  jmp .Lend13
.Lfalse13:
.Lend13:
  movsxd rax, dword ptr [rbp-8]
  push rax
  mov rax, 48
  pop rcx
  cmp rcx, rax
  setge al
  movzx rax, al
  cmp rax, 0
  je .Lfalse14
  movsxd rax, dword ptr [rbp-8]
  push rax
  mov rax, 57
  pop rcx
  cmp rcx, rax
  setle al
  movzx rax, al
  cmp rax, 0
  je .Lfalse14
  mov rax, 1
  jmp .Lend14
.Lfalse14:
  xor rax, rax
.Lend14:
  cmp rax, 0
  je .Lfalse15
  mov rax, 1
  leave
  ret
  jmp .Lend15
.Lfalse15:
.Lend15:
  movsxd rax, dword ptr [rbp-8]
  push rax
  mov rax, 95
  pop rcx
  cmp rcx, rax
  sete al
  movzx rax, al
  cmp rax, 0
  je .Lfalse16
  mov rax, 1
  leave
  ret
  jmp .Lend16
.Lfalse16:
.Lend16:
  mov rax, 0
  leave
  ret
  leave
  ret
.globl _is_digit
_is_digit:
  push rbp
  mov rbp, rsp
  sub rsp,      256  
  mov qword ptr [rbp-8], rdi
  movsxd rax, dword ptr [rbp-8]
  push rax
  mov rax, 48
  pop rcx
  cmp rcx, rax
  setge al
  movzx rax, al
  cmp rax, 0
  je .Lfalse17
  movsxd rax, dword ptr [rbp-8]
  push rax
  mov rax, 57
  pop rcx
  cmp rcx, rax
  setle al
  movzx rax, al
  cmp rax, 0
  je .Lfalse17
  mov rax, 1
  jmp .Lend17
.Lfalse17:
  xor rax, rax
.Lend17:
  cmp rax, 0
  je .Lfalse18
  mov rax, 1
  leave
  ret
  jmp .Lend18
.Lfalse18:
.Lend18:
  mov rax, 0
  leave
  ret
  leave
  ret
.globl _add_tok
_add_tok:
  push rbp
  mov rbp, rsp
  sub rsp,      256  
  mov qword ptr [rbp-8], rdi
  mov qword ptr [rbp-16], rsi
  mov qword ptr [rbp-24], rdx
  mov qword ptr [rbp-32], rcx
  mov qword ptr [rbp-40], r8
  lea rax, [rip+.Larr3]
  push rax
  mov rax, 0
  pop rcx
  lea rax, [rcx + rax*8]
  mov rax, qword ptr [rax]
  mov dword ptr [rbp-48], eax
  movsxd rax, dword ptr [rbp-48]
  imul rax, 40
  lea rcx, [rip+.Larr1+655352]
  sub rcx, rax
  push rcx
  movsxd rax, dword ptr [rbp-8]
  pop rcx
  mov qword ptr [rcx-0], rax
  movsxd rax, dword ptr [rbp-48]
  imul rax, 40
  lea rcx, [rip+.Larr1+655352]
  sub rcx, rax
  push rcx
  movsxd rax, dword ptr [rbp-16]
  pop rcx
  mov qword ptr [rcx-8], rax
  movsxd rax, dword ptr [rbp-48]
  imul rax, 40
  lea rcx, [rip+.Larr1+655352]
  sub rcx, rax
  push rcx
  movsxd rax, dword ptr [rbp-24]
  pop rcx
  mov qword ptr [rcx-16], rax
  movsxd rax, dword ptr [rbp-48]
  imul rax, 40
  lea rcx, [rip+.Larr1+655352]
  sub rcx, rax
  push rcx
  movsxd rax, dword ptr [rbp-32]
  pop rcx
  mov qword ptr [rcx-24], rax
  movsxd rax, dword ptr [rbp-48]
  imul rax, 40
  lea rcx, [rip+.Larr1+655352]
  sub rcx, rax
  push rcx
  movsxd rax, dword ptr [rbp-40]
  pop rcx
  mov qword ptr [rcx-32], rax
  lea rax, [rip+.Larr3]
  push rax
  mov rax, 0
  pop rcx
  lea rax, [rcx + rax*8]
  push rax
  movsxd rax, dword ptr [rbp-48]
  push rax
  mov rax, 1
  pop rcx
  add rax, rcx
  pop rcx
  mov qword ptr [rcx], rax
  movsxd rax, dword ptr [rbp-48]
  leave
  ret
  leave
  ret
.globl _tokenize
_tokenize:
  push rbp
  mov rbp, rsp
  sub rsp,      256  
  mov qword ptr [rbp-8], rdi
  mov rax, 0
  mov dword ptr [rbp-16], eax
  lea rax, [rip+.Larr3]
  push rax
  mov rax, 0
  pop rcx
  lea rax, [rcx + rax*8]
  push rax
  mov rax, 0
  pop rcx
  mov qword ptr [rcx], rax
.Lstart19:
  movsxd rax, dword ptr [rbp-16]
  push rax
  lea rax, [rip+.Larr2]
  push rax
  mov rax, 0
  pop rcx
  lea rax, [rcx + rax*8]
  mov rax, qword ptr [rax]
  pop rcx
  cmp rcx, rax
  setl al
  movzx rax, al
  cmp rax, 0
  je .Lend19
  movsxd rax, dword ptr [rbp-16]
  imul rax, 24
  lea rcx, [rip+.Larr0+196600]
  sub rcx, rax
  mov rax, qword ptr [rcx-0]
  mov dword ptr [rbp-24], eax
  movsxd rax, dword ptr [rbp-16]
  imul rax, 24
  lea rcx, [rip+.Larr0+196600]
  sub rcx, rax
  mov rax, qword ptr [rcx-0]
  push rax
  movsxd rax, dword ptr [rbp-16]
  imul rax, 24
  lea rcx, [rip+.Larr0+196600]
  sub rcx, rax
  mov rax, qword ptr [rcx-8]
  pop rcx
  add rax, rcx
  mov dword ptr [rbp-32], eax
.Lstart20:
  movsxd rax, dword ptr [rbp-24]
  push rax
  movsxd rax, dword ptr [rbp-32]
  pop rcx
  cmp rcx, rax
  setl al
  movzx rax, al
  cmp rax, 0
  je .Lend20
  mov rax, qword ptr [rbp-8]
  push rax
  movsxd rax, dword ptr [rbp-24]
  push rax
  pop rsi
  pop rdi
  call _khi
  mov dword ptr [rbp-40], eax
  movsxd rax, dword ptr [rbp-40]
  push rax
  mov rax, 35
  pop rcx
  cmp rcx, rax
  sete al
  movzx rax, al
  cmp rax, 0
  je .Lfalse21
  movsxd rax, dword ptr [rbp-32]
  mov dword ptr [rbp-24], eax
  jmp .Lend21
.Lfalse21:
  movsxd rax, dword ptr [rbp-40]
  push rax
  mov rax, 34
  pop rcx
  cmp rcx, rax
  sete al
  movzx rax, al
  cmp rax, 0
  je .Lfalse22
  mov rax, 4
  push rax
  movsxd rax, dword ptr [rbp-24]
  push rax
  mov rax, 1
  pop rcx
  add rax, rcx
  push rax
  mov rax, 0
  push rax
  mov rax, 0
  push rax
  movsxd rax, dword ptr [rbp-16]
  push rax
  pop r8
  pop rcx
  pop rdx
  pop rsi
  pop rdi
  call _add_tok
  movsxd rax, dword ptr [rbp-24]
  push rax
  mov rax, 1
  pop rcx
  add rax, rcx
  mov dword ptr [rbp-24], eax
.Lstart23:
  movsxd rax, dword ptr [rbp-24]
  push rax
  movsxd rax, dword ptr [rbp-32]
  pop rcx
  cmp rcx, rax
  setl al
  movzx rax, al
  cmp rax, 0
  je .Lfalse24
  mov rax, qword ptr [rbp-8]
  push rax
  movsxd rax, dword ptr [rbp-24]
  push rax
  pop rsi
  pop rdi
  call _khi
  push rax
  mov rax, 34
  pop rcx
  cmp rcx, rax
  setne al
  movzx rax, al
  cmp rax, 0
  je .Lfalse24
  mov rax, 1
  jmp .Lend24
.Lfalse24:
  xor rax, rax
.Lend24:
  cmp rax, 0
  je .Lend23
  mov rax, qword ptr [rbp-8]
  push rax
  movsxd rax, dword ptr [rbp-24]
  push rax
  pop rsi
  pop rdi
  call _khi
  push rax
  mov rax, 92
  pop rcx
  cmp rcx, rax
  sete al
  movzx rax, al
  cmp rax, 0
  je .Lfalse25
  movsxd rax, dword ptr [rbp-24]
  push rax
  mov rax, 1
  pop rcx
  add rax, rcx
  mov dword ptr [rbp-24], eax
  jmp .Lend25
.Lfalse25:
.Lend25:
  movsxd rax, dword ptr [rbp-24]
  push rax
  movsxd rax, dword ptr [rbp-32]
  pop rcx
  cmp rcx, rax
  setl al
  movzx rax, al
  cmp rax, 0
  je .Lfalse26
  movsxd rax, dword ptr [rbp-24]
  push rax
  mov rax, 1
  pop rcx
  add rax, rcx
  mov dword ptr [rbp-24], eax
  jmp .Lend26
.Lfalse26:
.Lend26:
  jmp .Lstart23
.Lend23:
  movsxd rax, dword ptr [rbp-24]
  push rax
  mov rax, 1
  pop rcx
  add rax, rcx
  mov dword ptr [rbp-24], eax
  jmp .Lend22
.Lfalse22:
  movsxd rax, dword ptr [rbp-40]
  push rax
  pop rdi
  call _is_word
  push rax
  mov rax, 1
  pop rcx
  cmp rcx, rax
  sete al
  movzx rax, al
  cmp rax, 0
  je .Lfalse27
  mov rax, 1
  push rax
  movsxd rax, dword ptr [rbp-24]
  push rax
  mov rax, 0
  push rax
  mov rax, 0
  push rax
  movsxd rax, dword ptr [rbp-16]
  push rax
  pop r8
  pop rcx
  pop rdx
  pop rsi
  pop rdi
  call _add_tok
  lea rax, [rip+.Larr3]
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
  mov dword ptr [rbp-56], eax
.Lstart28:
  movsxd rax, dword ptr [rbp-24]
  push rax
  movsxd rax, dword ptr [rbp-32]
  pop rcx
  cmp rcx, rax
  setl al
  movzx rax, al
  cmp rax, 0
  je .Lfalse29
  mov rax, qword ptr [rbp-8]
  push rax
  movsxd rax, dword ptr [rbp-24]
  push rax
  pop rsi
  pop rdi
  call _khi
  push rax
  pop rdi
  call _is_word
  push rax
  mov rax, 1
  pop rcx
  cmp rcx, rax
  sete al
  movzx rax, al
  cmp rax, 0
  je .Lfalse29
  mov rax, 1
  jmp .Lend29
.Lfalse29:
  xor rax, rax
.Lend29:
  cmp rax, 0
  je .Lend28
  movsxd rax, dword ptr [rbp-24]
  push rax
  mov rax, 1
  pop rcx
  add rax, rcx
  mov dword ptr [rbp-24], eax
  jmp .Lstart28
.Lend28:
  movsxd rax, dword ptr [rbp-56]
  imul rax, 40
  lea rcx, [rip+.Larr1+655352]
  sub rcx, rax
  push rcx
  movsxd rax, dword ptr [rbp-24]
  push rax
  movsxd rax, dword ptr [rbp-56]
  imul rax, 40
  lea rcx, [rip+.Larr1+655352]
  sub rcx, rax
  mov rax, qword ptr [rcx-8]
  pop rcx
  sub rcx, rax
  mov rax, rcx
  pop rcx
  mov qword ptr [rcx-16], rax
  jmp .Lend27
.Lfalse27:
  movsxd rax, dword ptr [rbp-40]
  push rax
  pop rdi
  call _is_digit
  push rax
  mov rax, 1
  pop rcx
  cmp rcx, rax
  sete al
  movzx rax, al
  cmp rax, 0
  je .Lfalse30
  mov rax, 2
  push rax
  movsxd rax, dword ptr [rbp-24]
  push rax
  mov rax, 0
  push rax
  mov rax, 0
  push rax
  movsxd rax, dword ptr [rbp-16]
  push rax
  pop r8
  pop rcx
  pop rdx
  pop rsi
  pop rdi
  call _add_tok
  lea rax, [rip+.Larr3]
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
  mov dword ptr [rbp-56], eax
.Lstart31:
  movsxd rax, dword ptr [rbp-24]
  push rax
  movsxd rax, dword ptr [rbp-32]
  pop rcx
  cmp rcx, rax
  setl al
  movzx rax, al
  cmp rax, 0
  je .Lfalse32
  mov rax, qword ptr [rbp-8]
  push rax
  movsxd rax, dword ptr [rbp-24]
  push rax
  pop rsi
  pop rdi
  call _khi
  push rax
  pop rdi
  call _is_digit
  push rax
  mov rax, 1
  pop rcx
  cmp rcx, rax
  sete al
  movzx rax, al
  cmp rax, 0
  je .Lfalse32
  mov rax, 1
  jmp .Lend32
.Lfalse32:
  xor rax, rax
.Lend32:
  cmp rax, 0
  je .Lend31
  movsxd rax, dword ptr [rbp-24]
  push rax
  mov rax, 1
  pop rcx
  add rax, rcx
  mov dword ptr [rbp-24], eax
  jmp .Lstart31
.Lend31:
  movsxd rax, dword ptr [rbp-24]
  push rax
  movsxd rax, dword ptr [rbp-32]
  pop rcx
  cmp rcx, rax
  setl al
  movzx rax, al
  cmp rax, 0
  je .Lfalse33
  mov rax, qword ptr [rbp-8]
  push rax
  movsxd rax, dword ptr [rbp-24]
  push rax
  pop rsi
  pop rdi
  call _khi
  push rax
  mov rax, 46
  pop rcx
  cmp rcx, rax
  sete al
  movzx rax, al
  cmp rax, 0
  je .Lfalse33
  mov rax, 1
  jmp .Lend33
.Lfalse33:
  xor rax, rax
.Lend33:
  cmp rax, 0
  je .Lfalse34
  movsxd rax, dword ptr [rbp-56]
  imul rax, 40
  lea rcx, [rip+.Larr1+655352]
  sub rcx, rax
  push rcx
  mov rax, 3
  pop rcx
  mov qword ptr [rcx-0], rax
  movsxd rax, dword ptr [rbp-24]
  push rax
  mov rax, 1
  pop rcx
  add rax, rcx
  mov dword ptr [rbp-24], eax
.Lstart35:
  movsxd rax, dword ptr [rbp-24]
  push rax
  movsxd rax, dword ptr [rbp-32]
  pop rcx
  cmp rcx, rax
  setl al
  movzx rax, al
  cmp rax, 0
  je .Lfalse36
  mov rax, qword ptr [rbp-8]
  push rax
  movsxd rax, dword ptr [rbp-24]
  push rax
  pop rsi
  pop rdi
  call _khi
  push rax
  pop rdi
  call _is_digit
  push rax
  mov rax, 1
  pop rcx
  cmp rcx, rax
  sete al
  movzx rax, al
  cmp rax, 0
  je .Lfalse36
  mov rax, 1
  jmp .Lend36
.Lfalse36:
  xor rax, rax
.Lend36:
  cmp rax, 0
  je .Lend35
  movsxd rax, dword ptr [rbp-24]
  push rax
  mov rax, 1
  pop rcx
  add rax, rcx
  mov dword ptr [rbp-24], eax
  jmp .Lstart35
.Lend35:
  jmp .Lend34
.Lfalse34:
.Lend34:
  movsxd rax, dword ptr [rbp-56]
  imul rax, 40
  lea rcx, [rip+.Larr1+655352]
  sub rcx, rax
  push rcx
  movsxd rax, dword ptr [rbp-24]
  push rax
  movsxd rax, dword ptr [rbp-56]
  imul rax, 40
  lea rcx, [rip+.Larr1+655352]
  sub rcx, rax
  mov rax, qword ptr [rcx-8]
  pop rcx
  sub rcx, rax
  mov rax, rcx
  pop rcx
  mov qword ptr [rcx-16], rax
  jmp .Lend30
.Lfalse30:
  mov rax, 0
  mov dword ptr [rbp-48], eax
  movsxd rax, dword ptr [rbp-24]
  push rax
  mov rax, 1
  pop rcx
  add rax, rcx
  push rax
  movsxd rax, dword ptr [rbp-32]
  pop rcx
  cmp rcx, rax
  setl al
  movzx rax, al
  cmp rax, 0
  je .Lfalse37
  mov rax, qword ptr [rbp-8]
  push rax
  movsxd rax, dword ptr [rbp-24]
  push rax
  mov rax, 1
  pop rcx
  add rax, rcx
  push rax
  pop rsi
  pop rdi
  call _khi
  mov dword ptr [rbp-48], eax
  jmp .Lend37
.Lfalse37:
.Lend37:
  movsxd rax, dword ptr [rbp-40]
  push rax
  mov rax, 61
  pop rcx
  cmp rcx, rax
  sete al
  movzx rax, al
  cmp rax, 0
  je .Lfalse38
  movsxd rax, dword ptr [rbp-48]
  push rax
  mov rax, 61
  pop rcx
  cmp rcx, rax
  sete al
  movzx rax, al
  cmp rax, 0
  je .Lfalse38
  mov rax, 1
  jmp .Lend38
.Lfalse38:
  xor rax, rax
.Lend38:
  cmp rax, 0
  je .Lfalse39
  mov rax, 5
  push rax
  movsxd rax, dword ptr [rbp-24]
  push rax
  mov rax, 2
  push rax
  mov rax, 100
  push rax
  movsxd rax, dword ptr [rbp-16]
  push rax
  pop r8
  pop rcx
  pop rdx
  pop rsi
  pop rdi
  call _add_tok
  movsxd rax, dword ptr [rbp-24]
  push rax
  mov rax, 2
  pop rcx
  add rax, rcx
  mov dword ptr [rbp-24], eax
  jmp .Lend39
.Lfalse39:
  movsxd rax, dword ptr [rbp-40]
  push rax
  mov rax, 33
  pop rcx
  cmp rcx, rax
  sete al
  movzx rax, al
  cmp rax, 0
  je .Lfalse40
  movsxd rax, dword ptr [rbp-48]
  push rax
  mov rax, 61
  pop rcx
  cmp rcx, rax
  sete al
  movzx rax, al
  cmp rax, 0
  je .Lfalse40
  mov rax, 1
  jmp .Lend40
.Lfalse40:
  xor rax, rax
.Lend40:
  cmp rax, 0
  je .Lfalse41
  mov rax, 5
  push rax
  movsxd rax, dword ptr [rbp-24]
  push rax
  mov rax, 2
  push rax
  mov rax, 101
  push rax
  movsxd rax, dword ptr [rbp-16]
  push rax
  pop r8
  pop rcx
  pop rdx
  pop rsi
  pop rdi
  call _add_tok
  movsxd rax, dword ptr [rbp-24]
  push rax
  mov rax, 2
  pop rcx
  add rax, rcx
  mov dword ptr [rbp-24], eax
  jmp .Lend41
.Lfalse41:
  movsxd rax, dword ptr [rbp-40]
  push rax
  mov rax, 60
  pop rcx
  cmp rcx, rax
  sete al
  movzx rax, al
  cmp rax, 0
  je .Lfalse42
  movsxd rax, dword ptr [rbp-48]
  push rax
  mov rax, 61
  pop rcx
  cmp rcx, rax
  sete al
  movzx rax, al
  cmp rax, 0
  je .Lfalse42
  mov rax, 1
  jmp .Lend42
.Lfalse42:
  xor rax, rax
.Lend42:
  cmp rax, 0
  je .Lfalse43
  mov rax, 5
  push rax
  movsxd rax, dword ptr [rbp-24]
  push rax
  mov rax, 2
  push rax
  mov rax, 102
  push rax
  movsxd rax, dword ptr [rbp-16]
  push rax
  pop r8
  pop rcx
  pop rdx
  pop rsi
  pop rdi
  call _add_tok
  movsxd rax, dword ptr [rbp-24]
  push rax
  mov rax, 2
  pop rcx
  add rax, rcx
  mov dword ptr [rbp-24], eax
  jmp .Lend43
.Lfalse43:
  movsxd rax, dword ptr [rbp-40]
  push rax
  mov rax, 62
  pop rcx
  cmp rcx, rax
  sete al
  movzx rax, al
  cmp rax, 0
  je .Lfalse44
  movsxd rax, dword ptr [rbp-48]
  push rax
  mov rax, 61
  pop rcx
  cmp rcx, rax
  sete al
  movzx rax, al
  cmp rax, 0
  je .Lfalse44
  mov rax, 1
  jmp .Lend44
.Lfalse44:
  xor rax, rax
.Lend44:
  cmp rax, 0
  je .Lfalse45
  mov rax, 5
  push rax
  movsxd rax, dword ptr [rbp-24]
  push rax
  mov rax, 2
  push rax
  mov rax, 103
  push rax
  movsxd rax, dword ptr [rbp-16]
  push rax
  pop r8
  pop rcx
  pop rdx
  pop rsi
  pop rdi
  call _add_tok
  movsxd rax, dword ptr [rbp-24]
  push rax
  mov rax, 2
  pop rcx
  add rax, rcx
  mov dword ptr [rbp-24], eax
  jmp .Lend45
.Lfalse45:
  movsxd rax, dword ptr [rbp-40]
  push rax
  mov rax, 38
  pop rcx
  cmp rcx, rax
  sete al
  movzx rax, al
  cmp rax, 0
  je .Lfalse46
  movsxd rax, dword ptr [rbp-48]
  push rax
  mov rax, 38
  pop rcx
  cmp rcx, rax
  sete al
  movzx rax, al
  cmp rax, 0
  je .Lfalse46
  mov rax, 1
  jmp .Lend46
.Lfalse46:
  xor rax, rax
.Lend46:
  cmp rax, 0
  je .Lfalse47
  mov rax, 5
  push rax
  movsxd rax, dword ptr [rbp-24]
  push rax
  mov rax, 2
  push rax
  mov rax, 104
  push rax
  movsxd rax, dword ptr [rbp-16]
  push rax
  pop r8
  pop rcx
  pop rdx
  pop rsi
  pop rdi
  call _add_tok
  movsxd rax, dword ptr [rbp-24]
  push rax
  mov rax, 2
  pop rcx
  add rax, rcx
  mov dword ptr [rbp-24], eax
  jmp .Lend47
.Lfalse47:
  movsxd rax, dword ptr [rbp-40]
  push rax
  mov rax, 124
  pop rcx
  cmp rcx, rax
  sete al
  movzx rax, al
  cmp rax, 0
  je .Lfalse48
  movsxd rax, dword ptr [rbp-48]
  push rax
  mov rax, 124
  pop rcx
  cmp rcx, rax
  sete al
  movzx rax, al
  cmp rax, 0
  je .Lfalse48
  mov rax, 1
  jmp .Lend48
.Lfalse48:
  xor rax, rax
.Lend48:
  cmp rax, 0
  je .Lfalse49
  mov rax, 5
  push rax
  movsxd rax, dword ptr [rbp-24]
  push rax
  mov rax, 2
  push rax
  mov rax, 105
  push rax
  movsxd rax, dword ptr [rbp-16]
  push rax
  pop r8
  pop rcx
  pop rdx
  pop rsi
  pop rdi
  call _add_tok
  movsxd rax, dword ptr [rbp-24]
  push rax
  mov rax, 2
  pop rcx
  add rax, rcx
  mov dword ptr [rbp-24], eax
  jmp .Lend49
.Lfalse49:
  mov rax, 5
  push rax
  movsxd rax, dword ptr [rbp-24]
  push rax
  mov rax, 1
  push rax
  movsxd rax, dword ptr [rbp-40]
  push rax
  movsxd rax, dword ptr [rbp-16]
  push rax
  pop r8
  pop rcx
  pop rdx
  pop rsi
  pop rdi
  call _add_tok
  movsxd rax, dword ptr [rbp-24]
  push rax
  mov rax, 1
  pop rcx
  add rax, rcx
  mov dword ptr [rbp-24], eax
.Lend49:
.Lend47:
.Lend45:
.Lend43:
.Lend41:
.Lend39:
.Lend30:
.Lend27:
.Lend22:
.Lend21:
  jmp .Lstart20
.Lend20:
  movsxd rax, dword ptr [rbp-16]
  push rax
  mov rax, 1
  pop rcx
  add rax, rcx
  mov dword ptr [rbp-16], eax
  jmp .Lstart19
.Lend19:
  mov rax, 0
  push rax
  mov rax, 0
  push rax
  mov rax, 0
  push rax
  mov rax, 0
  push rax
  lea rax, [rip+.Larr2]
  push rax
  mov rax, 0
  pop rcx
  lea rax, [rcx + rax*8]
  mov rax, qword ptr [rax]
  push rax
  pop r8
  pop rcx
  pop rdx
  pop rsi
  pop rdi
  call _add_tok
  lea rax, [rip+.Larr3]
  push rax
  mov rax, 0
  pop rcx
  lea rax, [rcx + rax*8]
  mov rax, qword ptr [rax]
  leave
  ret
  leave
  ret
.globl _tok_eq
_tok_eq:
  push rbp
  mov rbp, rsp
  sub rsp,      256  
  mov qword ptr [rbp-8], rdi
  mov qword ptr [rbp-16], rsi
  mov qword ptr [rbp-24], rdx
  movsxd rax, dword ptr [rbp-16]
  imul rax, 40
  lea rcx, [rip+.Larr1+655352]
  sub rcx, rax
  mov rax, qword ptr [rcx-16]
  push rax
  mov rax, qword ptr [rbp-24]
  push rax
  pop rdi
  sub rsp, 8
  call _bud
  add rsp, 8
  pop rcx
  cmp rcx, rax
  setne al
  movzx rax, al
  cmp rax, 0
  je .Lfalse50
  mov rax, 0
  leave
  ret
  jmp .Lend50
.Lfalse50:
.Lend50:
  mov rax, 0
  mov dword ptr [rbp-32], eax
.Lstart51:
  movsxd rax, dword ptr [rbp-32]
  push rax
  movsxd rax, dword ptr [rbp-16]
  imul rax, 40
  lea rcx, [rip+.Larr1+655352]
  sub rcx, rax
  mov rax, qword ptr [rcx-16]
  pop rcx
  cmp rcx, rax
  setl al
  movzx rax, al
  cmp rax, 0
  je .Lend51
  mov rax, qword ptr [rbp-8]
  push rax
  movsxd rax, dword ptr [rbp-16]
  imul rax, 40
  lea rcx, [rip+.Larr1+655352]
  sub rcx, rax
  mov rax, qword ptr [rcx-8]
  push rax
  movsxd rax, dword ptr [rbp-32]
  pop rcx
  add rax, rcx
  push rax
  pop rsi
  pop rdi
  call _khi
  mov dword ptr [rbp-40], eax
  movsxd rax, dword ptr [rbp-40]
  push rax
  mov rax, qword ptr [rbp-24]
  push rax
  movsxd rax, dword ptr [rbp-32]
  push rax
  pop rsi
  pop rdi
  sub rsp, 8
  call _khi
  add rsp, 8
  pop rcx
  cmp rcx, rax
  setne al
  movzx rax, al
  cmp rax, 0
  je .Lfalse52
  mov rax, 0
  leave
  ret
  jmp .Lend52
.Lfalse52:
.Lend52:
  movsxd rax, dword ptr [rbp-32]
  push rax
  mov rax, 1
  pop rcx
  add rax, rcx
  mov dword ptr [rbp-32], eax
  jmp .Lstart51
.Lend51:
  mov rax, 1
  leave
  ret
  leave
  ret
.globl _main
_main:
  push rbp
  mov rbp, rsp
  sub rsp,     1104  
  mov qword ptr [rip+_ael_ina], rdi
  mov qword ptr [rip+_ael_tho], rsi
  call _ina
  push rax
  mov rax, 2
  pop rcx
  cmp rcx, rax
  setl al
  movzx rax, al
  cmp rax, 0
  je .Lfalse53
  lea rax, [rip+.Lstr0]
  push rax
  pop rdi
  call _bha
  mov rax, 1
  leave
  ret
  jmp .Lend53
.Lfalse53:
.Lend53:
  lea rax, [rbp-1000]
  push rax
  mov rax, 800000
  push rax
  mov rax, 1
  push rax
  pop rdi
  call _tho
  push rax
  pop rdx
  pop rsi
  pop rdi
  call _read_all
  mov dword ptr [rbp-1008], eax
  movsxd rax, dword ptr [rbp-1008]
  push rax
  mov rax, 0
  pop rcx
  cmp rcx, rax
  setl al
  movzx rax, al
  cmp rax, 0
  je .Lfalse54
  lea rax, [rip+.Lstr1]
  push rax
  pop rdi
  call _bha
  mov rax, 1
  leave
  ret
  jmp .Lend54
.Lfalse54:
.Lend54:
  lea rax, [rbp-1000]
  push rax
  movsxd rax, dword ptr [rbp-1008]
  push rax
  pop rsi
  pop rdi
  call _load_lines
  mov dword ptr [rbp-1016], eax
  lea rax, [rip+.Lstr2]
  push rax
  pop rdi
  call _bha
  movsxd rax, dword ptr [rbp-1008]
  push rax
  pop rdi
  call _bal
  lea rax, [rip+.Lstr3]
  push rax
  pop rdi
  call _bha
  movsxd rax, dword ptr [rbp-1016]
  push rax
  pop rdi
  call _bal
  lea rax, [rbp-1000]
  push rax
  pop rdi
  call _tokenize
  lea rax, [rip+.Lstr4]
  push rax
  pop rdi
  call _bha
  lea rax, [rip+.Larr3]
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
  push rax
  pop rdi
  call _bal
  mov rax, 0
  mov dword ptr [rbp-1024], eax
.Lstart55:
  movsxd rax, dword ptr [rbp-1024]
  push rax
  lea rax, [rip+.Larr3]
  push rax
  mov rax, 0
  pop rcx
  lea rax, [rcx + rax*8]
  mov rax, qword ptr [rax]
  pop rcx
  cmp rcx, rax
  setl al
  movzx rax, al
  cmp rax, 0
  je .Lend55
  movsxd rax, dword ptr [rbp-1024]
  imul rax, 40
  lea rcx, [rip+.Larr1+655352]
  sub rcx, rax
  mov rax, qword ptr [rcx-0]
  mov dword ptr [rbp-1032], eax
  movsxd rax, dword ptr [rbp-1024]
  push rax
  pop rdi
  call _bal
  lea rax, [rip+.Lstr5]
  push rax
  pop rdi
  call _bha
  movsxd rax, dword ptr [rbp-1024]
  imul rax, 40
  lea rcx, [rip+.Larr1+655352]
  sub rcx, rax
  mov rax, qword ptr [rcx-32]
  push rax
  pop rdi
  call _bal
  lea rax, [rip+.Lstr6]
  push rax
  pop rdi
  call _bha
  movsxd rax, dword ptr [rbp-1032]
  push rax
  pop rdi
  call _bal
  lea rax, [rip+.Lstr7]
  push rax
  pop rdi
  call _bha
  movsxd rax, dword ptr [rbp-1024]
  imul rax, 40
  lea rcx, [rip+.Larr1+655352]
  sub rcx, rax
  mov rax, qword ptr [rcx-16]
  push rax
  pop rdi
  call _bal
  movsxd rax, dword ptr [rbp-1032]
  push rax
  mov rax, 5
  pop rcx
  cmp rcx, rax
  sete al
  movzx rax, al
  cmp rax, 0
  je .Lfalse56
  lea rax, [rip+.Lstr8]
  push rax
  pop rdi
  call _bha
  movsxd rax, dword ptr [rbp-1024]
  imul rax, 40
  lea rcx, [rip+.Larr1+655352]
  sub rcx, rax
  mov rax, qword ptr [rcx-24]
  push rax
  pop rdi
  call _bal
  jmp .Lend56
.Lfalse56:
.Lend56:
  movsxd rax, dword ptr [rbp-1024]
  push rax
  mov rax, 1
  pop rcx
  add rax, rcx
  mov dword ptr [rbp-1024], eax
  jmp .Lstart55
.Lend55:
  mov rax, 0
  leave
  ret
  leave
  ret
.section __TEXT,__cstring
.Lstr0: .asciz "usage: s1_lex_test FILE\n"
.Lstr1: .asciz "cannot open\n"
.Lstr2: .asciz "bytes="
.Lstr3: .asciz "lines="
.Lstr4: .asciz "tokens="
.Lstr5: .asciz ":"
.Lstr6: .asciz " kind="
.Lstr7: .asciz " len="
.Lstr8: .asciz " val="
.section __DATA,__bss
.Larr0:
  .zero 196608
.Larr1:
  .zero 655360
.Larr2:
  .zero 8
.Larr3:
  .zero 8
