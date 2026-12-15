.intel_syntax noprefix
.text
.globl _prec
_prec:
  push rbp
  mov rbp, rsp
  sub rsp,      256  
  mov qword ptr [rbp-8], rdi
  movsxd rax, dword ptr [rbp-8]
  push rax
  mov rax, 4
  pop rcx
  cmp rcx, rax
  sete al
  movzx rax, al
  cmp rax, 0
  je .Lfalse0
  mov rax, 2
  leave
  ret
  jmp .Lend0
.Lfalse0:
  movsxd rax, dword ptr [rbp-8]
  push rax
  mov rax, 5
  pop rcx
  cmp rcx, rax
  sete al
  movzx rax, al
  cmp rax, 0
  je .Lfalse1
  mov rax, 2
  leave
  ret
  jmp .Lend1
.Lfalse1:
.Lend1:
.Lend0:
  mov rax, 1
  leave
  ret
  leave
  ret
.globl _apply
_apply:
  push rbp
  mov rbp, rsp
  sub rsp,      256  
  mov qword ptr [rbp-8], rdi
  mov qword ptr [rbp-16], rsi
  mov qword ptr [rbp-24], rdx
  movsxd rax, dword ptr [rbp-16]
  push rax
  mov rax, 2
  pop rcx
  cmp rcx, rax
  sete al
  movzx rax, al
  cmp rax, 0
  je .Lfalse2
  movsxd rax, dword ptr [rbp-8]
  push rax
  movsxd rax, dword ptr [rbp-24]
  pop rcx
  add rax, rcx
  leave
  ret
  jmp .Lend2
.Lfalse2:
  movsxd rax, dword ptr [rbp-16]
  push rax
  mov rax, 3
  pop rcx
  cmp rcx, rax
  sete al
  movzx rax, al
  cmp rax, 0
  je .Lfalse3
  movsxd rax, dword ptr [rbp-8]
  push rax
  movsxd rax, dword ptr [rbp-24]
  pop rcx
  sub rcx, rax
  mov rax, rcx
  leave
  ret
  jmp .Lend3
.Lfalse3:
  movsxd rax, dword ptr [rbp-16]
  push rax
  mov rax, 4
  pop rcx
  cmp rcx, rax
  sete al
  movzx rax, al
  cmp rax, 0
  je .Lfalse4
  movsxd rax, dword ptr [rbp-8]
  push rax
  movsxd rax, dword ptr [rbp-24]
  pop rcx
  imul rax, rcx
  leave
  ret
  jmp .Lend4
.Lfalse4:
.Lend4:
.Lend3:
.Lend2:
  movsxd rax, dword ptr [rbp-8]
  push rax
  movsxd rax, dword ptr [rbp-24]
  pop rcx
  mov r8, rax
  mov rax, rcx
  cqo
  idiv r8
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
  mov rax, 0
  mov dword ptr [rbp-24], eax
.Lstart5:
  mov rax, qword ptr [rbp-8]
  push rax
  movsxd rax, dword ptr [rbp-16]
  push rax
  pop rsi
  pop rdi
  call _khi
  push rax
  mov rax, 0
  pop rcx
  cmp rcx, rax
  setne al
  movzx rax, al
  cmp rax, 0
  je .Lend5
  mov rax, qword ptr [rbp-8]
  push rax
  movsxd rax, dword ptr [rbp-16]
  push rax
  pop rsi
  pop rdi
  call _khi
  mov dword ptr [rbp-32], eax
  movsxd rax, dword ptr [rbp-32]
  push rax
  mov rax, 32
  pop rcx
  cmp rcx, rax
  sete al
  movzx rax, al
  cmp rax, 0
  je .Lfalse6
  movsxd rax, dword ptr [rbp-16]
  push rax
  mov rax, 1
  pop rcx
  add rax, rcx
  mov dword ptr [rbp-16], eax
  jmp .Lend6
.Lfalse6:
  movsxd rax, dword ptr [rbp-32]
  push rax
  mov rax, 43
  pop rcx
  cmp rcx, rax
  sete al
  movzx rax, al
  cmp rax, 0
  je .Lfalse7
  movsxd rax, dword ptr [rbp-24]
  imul rax, 16
  lea rcx, [rip+.Larr0+1016]
  sub rcx, rax
  push rcx
  mov rax, 2
  pop rcx
  mov qword ptr [rcx-0], rax
  movsxd rax, dword ptr [rbp-24]
  imul rax, 16
  lea rcx, [rip+.Larr0+1016]
  sub rcx, rax
  push rcx
  mov rax, 0
  pop rcx
  mov qword ptr [rcx-8], rax
  movsxd rax, dword ptr [rbp-24]
  push rax
  mov rax, 1
  pop rcx
  add rax, rcx
  mov dword ptr [rbp-24], eax
  movsxd rax, dword ptr [rbp-16]
  push rax
  mov rax, 1
  pop rcx
  add rax, rcx
  mov dword ptr [rbp-16], eax
  jmp .Lend7
.Lfalse7:
  movsxd rax, dword ptr [rbp-32]
  push rax
  mov rax, 45
  pop rcx
  cmp rcx, rax
  sete al
  movzx rax, al
  cmp rax, 0
  je .Lfalse8
  movsxd rax, dword ptr [rbp-24]
  imul rax, 16
  lea rcx, [rip+.Larr0+1016]
  sub rcx, rax
  push rcx
  mov rax, 3
  pop rcx
  mov qword ptr [rcx-0], rax
  movsxd rax, dword ptr [rbp-24]
  imul rax, 16
  lea rcx, [rip+.Larr0+1016]
  sub rcx, rax
  push rcx
  mov rax, 0
  pop rcx
  mov qword ptr [rcx-8], rax
  movsxd rax, dword ptr [rbp-24]
  push rax
  mov rax, 1
  pop rcx
  add rax, rcx
  mov dword ptr [rbp-24], eax
  movsxd rax, dword ptr [rbp-16]
  push rax
  mov rax, 1
  pop rcx
  add rax, rcx
  mov dword ptr [rbp-16], eax
  jmp .Lend8
.Lfalse8:
  movsxd rax, dword ptr [rbp-32]
  push rax
  mov rax, 42
  pop rcx
  cmp rcx, rax
  sete al
  movzx rax, al
  cmp rax, 0
  je .Lfalse9
  movsxd rax, dword ptr [rbp-24]
  imul rax, 16
  lea rcx, [rip+.Larr0+1016]
  sub rcx, rax
  push rcx
  mov rax, 4
  pop rcx
  mov qword ptr [rcx-0], rax
  movsxd rax, dword ptr [rbp-24]
  imul rax, 16
  lea rcx, [rip+.Larr0+1016]
  sub rcx, rax
  push rcx
  mov rax, 0
  pop rcx
  mov qword ptr [rcx-8], rax
  movsxd rax, dword ptr [rbp-24]
  push rax
  mov rax, 1
  pop rcx
  add rax, rcx
  mov dword ptr [rbp-24], eax
  movsxd rax, dword ptr [rbp-16]
  push rax
  mov rax, 1
  pop rcx
  add rax, rcx
  mov dword ptr [rbp-16], eax
  jmp .Lend9
.Lfalse9:
  movsxd rax, dword ptr [rbp-32]
  push rax
  mov rax, 47
  pop rcx
  cmp rcx, rax
  sete al
  movzx rax, al
  cmp rax, 0
  je .Lfalse10
  movsxd rax, dword ptr [rbp-24]
  imul rax, 16
  lea rcx, [rip+.Larr0+1016]
  sub rcx, rax
  push rcx
  mov rax, 5
  pop rcx
  mov qword ptr [rcx-0], rax
  movsxd rax, dword ptr [rbp-24]
  imul rax, 16
  lea rcx, [rip+.Larr0+1016]
  sub rcx, rax
  push rcx
  mov rax, 0
  pop rcx
  mov qword ptr [rcx-8], rax
  movsxd rax, dword ptr [rbp-24]
  push rax
  mov rax, 1
  pop rcx
  add rax, rcx
  mov dword ptr [rbp-24], eax
  movsxd rax, dword ptr [rbp-16]
  push rax
  mov rax, 1
  pop rcx
  add rax, rcx
  mov dword ptr [rbp-16], eax
  jmp .Lend10
.Lfalse10:
  mov rax, 0
  mov dword ptr [rbp-40], eax
.Lstart11:
  mov rax, qword ptr [rbp-8]
  push rax
  movsxd rax, dword ptr [rbp-16]
  push rax
  pop rsi
  pop rdi
  call _khi
  push rax
  mov rax, 47
  pop rcx
  cmp rcx, rax
  setg al
  movzx rax, al
  cmp rax, 0
  je .Lfalse12
  mov rax, qword ptr [rbp-8]
  push rax
  movsxd rax, dword ptr [rbp-16]
  push rax
  pop rsi
  pop rdi
  call _khi
  push rax
  mov rax, 58
  pop rcx
  cmp rcx, rax
  setl al
  movzx rax, al
  cmp rax, 0
  je .Lfalse12
  mov rax, 1
  jmp .Lend12
.Lfalse12:
  xor rax, rax
.Lend12:
  cmp rax, 0
  je .Lend11
  movsxd rax, dword ptr [rbp-40]
  push rax
  mov rax, 10
  pop rcx
  imul rax, rcx
  push rax
  mov rax, qword ptr [rbp-8]
  push rax
  movsxd rax, dword ptr [rbp-16]
  push rax
  pop rsi
  pop rdi
  sub rsp, 8
  call _khi
  add rsp, 8
  pop rcx
  add rax, rcx
  push rax
  mov rax, 48
  pop rcx
  sub rcx, rax
  mov rax, rcx
  mov dword ptr [rbp-40], eax
  movsxd rax, dword ptr [rbp-16]
  push rax
  mov rax, 1
  pop rcx
  add rax, rcx
  mov dword ptr [rbp-16], eax
  jmp .Lstart11
.Lend11:
  movsxd rax, dword ptr [rbp-24]
  imul rax, 16
  lea rcx, [rip+.Larr0+1016]
  sub rcx, rax
  push rcx
  mov rax, 1
  pop rcx
  mov qword ptr [rcx-0], rax
  movsxd rax, dword ptr [rbp-24]
  imul rax, 16
  lea rcx, [rip+.Larr0+1016]
  sub rcx, rax
  push rcx
  movsxd rax, dword ptr [rbp-40]
  pop rcx
  mov qword ptr [rcx-8], rax
  movsxd rax, dword ptr [rbp-24]
  push rax
  mov rax, 1
  pop rcx
  add rax, rcx
  mov dword ptr [rbp-24], eax
.Lend10:
.Lend9:
.Lend8:
.Lend7:
.Lend6:
  jmp .Lstart5
.Lend5:
  movsxd rax, dword ptr [rbp-24]
  imul rax, 16
  lea rcx, [rip+.Larr0+1016]
  sub rcx, rax
  push rcx
  mov rax, 0
  pop rcx
  mov qword ptr [rcx-0], rax
  lea rax, [rip+.Larr5]
  push rax
  mov rax, 0
  pop rcx
  lea rax, [rcx + rax*8]
  push rax
  movsxd rax, dword ptr [rbp-24]
  pop rcx
  mov qword ptr [rcx], rax
  movsxd rax, dword ptr [rbp-24]
  leave
  ret
  leave
  ret
.globl _eval_expr
_eval_expr:
  push rbp
  mov rbp, rsp
  sub rsp,      256  
  mov qword ptr [rbp-8], rdi
  mov rax, qword ptr [rbp-8]
  push rax
  pop rdi
  call _tokenize
  lea rax, [rip+.Larr3]
  push rax
  mov rax, 0
  pop rcx
  lea rax, [rcx + rax*8]
  push rax
  mov rax, 0
  pop rcx
  mov qword ptr [rcx], rax
  lea rax, [rip+.Larr4]
  push rax
  mov rax, 0
  pop rcx
  lea rax, [rcx + rax*8]
  push rax
  mov rax, 0
  pop rcx
  mov qword ptr [rcx], rax
  mov rax, 0
  mov dword ptr [rbp-16], eax
.Lstart13:
  movsxd rax, dword ptr [rbp-16]
  imul rax, 16
  lea rcx, [rip+.Larr0+1016]
  sub rcx, rax
  mov rax, qword ptr [rcx-0]
  push rax
  mov rax, 0
  pop rcx
  cmp rcx, rax
  setne al
  movzx rax, al
  cmp rax, 0
  je .Lend13
  movsxd rax, dword ptr [rbp-16]
  imul rax, 16
  lea rcx, [rip+.Larr0+1016]
  sub rcx, rax
  mov rax, qword ptr [rcx-0]
  mov dword ptr [rbp-24], eax
  movsxd rax, dword ptr [rbp-24]
  push rax
  mov rax, 1
  pop rcx
  cmp rcx, rax
  sete al
  movzx rax, al
  cmp rax, 0
  je .Lfalse14
  lea rax, [rip+.Larr1]
  push rax
  lea rax, [rip+.Larr3]
  push rax
  mov rax, 0
  pop rcx
  lea rax, [rcx + rax*8]
  mov rax, qword ptr [rax]
  pop rcx
  lea rax, [rcx + rax*8]
  push rax
  movsxd rax, dword ptr [rbp-16]
  imul rax, 16
  lea rcx, [rip+.Larr0+1016]
  sub rcx, rax
  mov rax, qword ptr [rcx-8]
  pop rcx
  mov qword ptr [rcx], rax
  lea rax, [rip+.Larr3]
  push rax
  mov rax, 0
  pop rcx
  lea rax, [rcx + rax*8]
  push rax
  lea rax, [rip+.Larr3]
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
  movsxd rax, dword ptr [rbp-16]
  push rax
  mov rax, 1
  pop rcx
  add rax, rcx
  mov dword ptr [rbp-16], eax
  jmp .Lend14
.Lfalse14:
.Lstart15:
  lea rax, [rip+.Larr4]
  push rax
  mov rax, 0
  pop rcx
  lea rax, [rcx + rax*8]
  mov rax, qword ptr [rax]
  push rax
  mov rax, 0
  pop rcx
  cmp rcx, rax
  setg al
  movzx rax, al
  cmp rax, 0
  je .Lfalse16
  lea rax, [rip+.Larr2]
  push rax
  lea rax, [rip+.Larr4]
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
  lea rax, [rcx + rax*8]
  mov rax, qword ptr [rax]
  push rax
  pop rdi
  call _prec
  push rax
  movsxd rax, dword ptr [rbp-24]
  push rax
  pop rdi
  sub rsp, 8
  call _prec
  add rsp, 8
  pop rcx
  cmp rcx, rax
  setge al
  movzx rax, al
  cmp rax, 0
  je .Lfalse16
  mov rax, 1
  jmp .Lend16
.Lfalse16:
  xor rax, rax
.Lend16:
  cmp rax, 0
  je .Lend15
  lea rax, [rip+.Larr3]
  push rax
  mov rax, 0
  pop rcx
  lea rax, [rcx + rax*8]
  push rax
  lea rax, [rip+.Larr3]
  push rax
  mov rax, 0
  pop rcx
  lea rax, [rcx + rax*8]
  mov rax, qword ptr [rax]
  push rax
  mov rax, 2
  pop rcx
  sub rcx, rax
  mov rax, rcx
  pop rcx
  mov qword ptr [rcx], rax
  lea rax, [rip+.Larr1]
  push rax
  lea rax, [rip+.Larr3]
  push rax
  mov rax, 0
  pop rcx
  lea rax, [rcx + rax*8]
  mov rax, qword ptr [rax]
  pop rcx
  lea rax, [rcx + rax*8]
  push rax
  lea rax, [rip+.Larr1]
  push rax
  lea rax, [rip+.Larr3]
  push rax
  mov rax, 0
  pop rcx
  lea rax, [rcx + rax*8]
  mov rax, qword ptr [rax]
  pop rcx
  lea rax, [rcx + rax*8]
  mov rax, qword ptr [rax]
  push rax
  lea rax, [rip+.Larr2]
  push rax
  lea rax, [rip+.Larr4]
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
  lea rax, [rcx + rax*8]
  mov rax, qword ptr [rax]
  push rax
  lea rax, [rip+.Larr1]
  push rax
  lea rax, [rip+.Larr3]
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
  lea rax, [rcx + rax*8]
  mov rax, qword ptr [rax]
  push rax
  pop rdx
  pop rsi
  pop rdi
  sub rsp, 8
  call _apply
  add rsp, 8
  pop rcx
  mov qword ptr [rcx], rax
  lea rax, [rip+.Larr3]
  push rax
  mov rax, 0
  pop rcx
  lea rax, [rcx + rax*8]
  push rax
  lea rax, [rip+.Larr3]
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
  lea rax, [rip+.Larr4]
  push rax
  mov rax, 0
  pop rcx
  lea rax, [rcx + rax*8]
  push rax
  lea rax, [rip+.Larr4]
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
  jmp .Lstart15
.Lend15:
  lea rax, [rip+.Larr2]
  push rax
  lea rax, [rip+.Larr4]
  push rax
  mov rax, 0
  pop rcx
  lea rax, [rcx + rax*8]
  mov rax, qword ptr [rax]
  pop rcx
  lea rax, [rcx + rax*8]
  push rax
  movsxd rax, dword ptr [rbp-24]
  pop rcx
  mov qword ptr [rcx], rax
  lea rax, [rip+.Larr4]
  push rax
  mov rax, 0
  pop rcx
  lea rax, [rcx + rax*8]
  push rax
  lea rax, [rip+.Larr4]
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
  movsxd rax, dword ptr [rbp-16]
  push rax
  mov rax, 1
  pop rcx
  add rax, rcx
  mov dword ptr [rbp-16], eax
.Lend14:
  jmp .Lstart13
.Lend13:
.Lstart17:
  lea rax, [rip+.Larr4]
  push rax
  mov rax, 0
  pop rcx
  lea rax, [rcx + rax*8]
  mov rax, qword ptr [rax]
  push rax
  mov rax, 0
  pop rcx
  cmp rcx, rax
  setg al
  movzx rax, al
  cmp rax, 0
  je .Lend17
  lea rax, [rip+.Larr3]
  push rax
  mov rax, 0
  pop rcx
  lea rax, [rcx + rax*8]
  push rax
  lea rax, [rip+.Larr3]
  push rax
  mov rax, 0
  pop rcx
  lea rax, [rcx + rax*8]
  mov rax, qword ptr [rax]
  push rax
  mov rax, 2
  pop rcx
  sub rcx, rax
  mov rax, rcx
  pop rcx
  mov qword ptr [rcx], rax
  lea rax, [rip+.Larr1]
  push rax
  lea rax, [rip+.Larr3]
  push rax
  mov rax, 0
  pop rcx
  lea rax, [rcx + rax*8]
  mov rax, qword ptr [rax]
  pop rcx
  lea rax, [rcx + rax*8]
  push rax
  lea rax, [rip+.Larr1]
  push rax
  lea rax, [rip+.Larr3]
  push rax
  mov rax, 0
  pop rcx
  lea rax, [rcx + rax*8]
  mov rax, qword ptr [rax]
  pop rcx
  lea rax, [rcx + rax*8]
  mov rax, qword ptr [rax]
  push rax
  lea rax, [rip+.Larr2]
  push rax
  lea rax, [rip+.Larr4]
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
  lea rax, [rcx + rax*8]
  mov rax, qword ptr [rax]
  push rax
  lea rax, [rip+.Larr1]
  push rax
  lea rax, [rip+.Larr3]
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
  lea rax, [rcx + rax*8]
  mov rax, qword ptr [rax]
  push rax
  pop rdx
  pop rsi
  pop rdi
  sub rsp, 8
  call _apply
  add rsp, 8
  pop rcx
  mov qword ptr [rcx], rax
  lea rax, [rip+.Larr3]
  push rax
  mov rax, 0
  pop rcx
  lea rax, [rcx + rax*8]
  push rax
  lea rax, [rip+.Larr3]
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
  lea rax, [rip+.Larr4]
  push rax
  mov rax, 0
  pop rcx
  lea rax, [rcx + rax*8]
  push rax
  lea rax, [rip+.Larr4]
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
  jmp .Lstart17
.Lend17:
  lea rax, [rip+.Larr1]
  push rax
  mov rax, 0
  pop rcx
  lea rax, [rcx + rax*8]
  mov rax, qword ptr [rax]
  leave
  ret
  leave
  ret
.globl _main
_main:
  push rbp
  mov rbp, rsp
  sub rsp,      416  
  mov qword ptr [rip+_ael_ina], rdi
  mov qword ptr [rip+_ael_tho], rsi
  lea rax, [rbp-64]
  push rax
  lea rax, [rip+.Lstr0]
  push rax
  pop rsi
  pop rdi
  call _imi
  lea rax, [rbp-128]
  push rax
  lea rax, [rip+.Lstr1]
  push rax
  pop rsi
  pop rdi
  call _imi
  lea rax, [rbp-64]
  push rax
  mov rax, 0
  push rax
  mov rax, 0
  push rax
  pop rdx
  pop rsi
  pop rdi
  call _open
  mov dword ptr [rbp-328], eax
  movsxd rax, dword ptr [rbp-328]
  push rax
  lea rax, [rbp-256]
  push rax
  mov rax, 120
  push rax
  pop rdx
  pop rsi
  pop rdi
  call _read
  mov dword ptr [rbp-336], eax
  movsxd rax, dword ptr [rbp-328]
  push rax
  pop rdi
  call _close
  movsxd rax, dword ptr [rbp-336]
  mov rcx, rax
  sub rcx, 256
  push rcx
  mov rax, 0
  pop rcx
  mov byte ptr [rbp+rcx], al
  lea rax, [rbp-256]
  push rax
  pop rdi
  call _eval_expr
  mov dword ptr [rbp-344], eax
  mov rax, 0
  mov rcx, rax
  sub rcx, 320
  push rcx
  mov rax, 0
  pop rcx
  mov byte ptr [rbp+rcx], al
  lea rax, [rbp-320]
  push rax
  movsxd rax, dword ptr [rbp-344]
  push rax
  pop rsi
  pop rdi
  call _fak
  lea rax, [rbp-320]
  push rax
  lea rax, [rip+.Lstr2]
  push rax
  pop rsi
  pop rdi
  call _hla
  lea rax, [rbp-320]
  push rax
  pop rdi
  call _bud
  mov dword ptr [rbp-336], eax
  lea rax, [rbp-128]
  push rax
  mov rax, 1537
  push rax
  mov rax, 438
  push rax
  pop rdx
  pop rsi
  pop rdi
  call _open
  mov dword ptr [rbp-328], eax
  movsxd rax, dword ptr [rbp-328]
  push rax
  lea rax, [rbp-320]
  push rax
  movsxd rax, dword ptr [rbp-336]
  push rax
  pop rdx
  pop rsi
  pop rdi
  call _write
  movsxd rax, dword ptr [rbp-328]
  push rax
  pop rdi
  call _close
  movsxd rax, dword ptr [rbp-344]
  push rax
  pop rdi
  call _bal
  mov rax, 0
  leave
  ret
  leave
  ret
.section __TEXT,__cstring
.Lstr0: .asciz "/tmp/aelir_expr_in.txt"
.Lstr1: .asciz "/tmp/aelir_expr_out.txt"
.Lstr2: .asciz "\n"
.section __DATA,__bss
.Larr0:
  .zero 1024
.Larr1:
  .zero 512
.Larr2:
  .zero 512
.Larr3:
  .zero 8
.Larr4:
  .zero 8
.Larr5:
  .zero 8
