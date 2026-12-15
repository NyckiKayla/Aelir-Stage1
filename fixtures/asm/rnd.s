.intel_syntax noprefix
.text
.globl _aelir_frame
_aelir_frame:
  push rbp
  mov rbp, rsp
  sub rsp, 256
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
  mov rax, 24
  push rax
  mov rax, 40
  push rax
  mov rax, 40
  push rax
  mov rax, 200
  push rax
  mov rax, 120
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
  mov rax, 24
  push rax
  mov rax, 280
  push rax
  mov rax, 40
  push rax
  mov rax, 200
  push rax
  mov rax, 120
  push rax
  mov rax, 167772160
  push rax
  mov rax, 12600619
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
  mov rax, 17
  push rax
  mov rax, 40
  push rax
  mov rax, 200
  push rax
  lea rax, [rip+.Lstr0]
  push rax
  mov rax, 24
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
  mov rax, 240
  push rax
  lea rax, [rip+.Lstr1]
  push rax
  mov rax, 20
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
  mov rax, 17
  push rax
  mov rax, 40
  push rax
  mov rax, 280
  push rax
  lea rax, [rip+.Lstr2]
  push rax
  mov rax, 20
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
.globl _aelir_render
_aelir_render:
  push rbp
  mov rbp, rsp
  sub rsp, 256
  mov qword ptr [rbp-8], rdi
  lea rax, [rip+.Larr0]
  push rax
  mov rax, 21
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
  je .Lfalse0
  call _ael_mtldev
  mov qword ptr [rbp-16], rax
  lea rax, [rip+.Lstr3]
  push rax
  pop rdi
  call _ael_cls
  mov qword ptr [rbp-24], rax
  mov rax, qword ptr [rbp-24]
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
  mov rax, qword ptr [rbp-16]
  push rax
  lea rax, [rip+.Lstr6]
  push rax
  pop rdi
  sub rsp, 8
  call _ael_sel
  add rsp, 8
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
  mov qword ptr [rbp-40], rax
  lea rax, [rip+.Lstr7]
  push rax
  pop rdi
  call _ael_cls
  mov qword ptr [rbp-48], rax
  mov rax, qword ptr [rbp-48]
  push rax
  lea rax, [rip+.Lstr8]
  push rax
  pop rdi
  sub rsp, 8
  call _ael_sel
  add rsp, 8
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
  push rax
  lea rax, [rip+.Lstr9]
  push rax
  pop rdi
  sub rsp, 8
  call _ael_sel
  add rsp, 8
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
  mov qword ptr [rbp-56], rax
  mov rax, qword ptr [rbp-40]
  push rax
  lea rax, [rip+.Lstr10]
  push rax
  pop rdi
  sub rsp, 8
  call _ael_sel
  add rsp, 8
  push rax
  mov rax, qword ptr [rbp-24]
  push rax
  lea rax, [rip+.Lstr11]
  push rax
  pop rdi
  sub rsp, 8
  call _ael_sel
  add rsp, 8
  push rax
  lea rax, [rip+.Lstr12]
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
  mov qword ptr [rbp-64], rax
  mov rax, qword ptr [rbp-56]
  push rax
  lea rax, [rip+.Lstr13]
  push rax
  pop rdi
  sub rsp, 8
  call _ael_sel
  add rsp, 8
  push rax
  mov rax, qword ptr [rbp-64]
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
  mov rax, qword ptr [rbp-40]
  push rax
  lea rax, [rip+.Lstr14]
  push rax
  pop rdi
  sub rsp, 8
  call _ael_sel
  add rsp, 8
  push rax
  mov rax, qword ptr [rbp-24]
  push rax
  lea rax, [rip+.Lstr15]
  push rax
  pop rdi
  sub rsp, 8
  call _ael_sel
  add rsp, 8
  push rax
  lea rax, [rip+.Lstr16]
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
  mov qword ptr [rbp-72], rax
  mov rax, qword ptr [rbp-56]
  push rax
  lea rax, [rip+.Lstr17]
  push rax
  pop rdi
  sub rsp, 8
  call _ael_sel
  add rsp, 8
  push rax
  mov rax, qword ptr [rbp-72]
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
  mov rax, qword ptr [rbp-56]
  push rax
  lea rax, [rip+.Lstr18]
  push rax
  pop rdi
  sub rsp, 8
  call _ael_sel
  add rsp, 8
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
  push rax
  lea rax, [rip+.Lstr19]
  push rax
  pop rdi
  sub rsp, 8
  call _ael_sel
  add rsp, 8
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
  mov qword ptr [rbp-80], rax
  mov rax, qword ptr [rbp-80]
  push rax
  lea rax, [rip+.Lstr20]
  push rax
  pop rdi
  sub rsp, 8
  call _ael_sel
  add rsp, 8
  push rax
  mov rax, 80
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
  mov rax, qword ptr [rbp-80]
  push rax
  lea rax, [rip+.Lstr21]
  push rax
  pop rdi
  sub rsp, 8
  call _ael_sel
  add rsp, 8
  push rax
  mov rax, 1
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
  mov rax, qword ptr [rbp-80]
  push rax
  lea rax, [rip+.Lstr22]
  push rax
  pop rdi
  sub rsp, 8
  call _ael_sel
  add rsp, 8
  push rax
  mov rax, 4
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
  mov rax, qword ptr [rbp-80]
  push rax
  lea rax, [rip+.Lstr23]
  push rax
  pop rdi
  sub rsp, 8
  call _ael_sel
  add rsp, 8
  push rax
  mov rax, 5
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
  lea rax, [rip+.Larr0]
  push rax
  mov rax, 15
  pop rcx
  lea rax, [rcx + rax*8]
  push rax
  mov rax, qword ptr [rbp-16]
  push rax
  lea rax, [rip+.Lstr24]
  push rax
  pop rdi
  call _ael_sel
  push rax
  mov rax, qword ptr [rbp-56]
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
  sub rsp, 8
  call _ael_msg
  add rsp, 8
  pop rcx
  mov qword ptr [rcx], rax
  mov rax, qword ptr [rbp-24]
  push rax
  lea rax, [rip+.Lstr25]
  push rax
  pop rdi
  sub rsp, 8
  call _ael_sel
  add rsp, 8
  push rax
  lea rax, [rip+.Lstr26]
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
  mov qword ptr [rbp-88], rax
  mov rax, qword ptr [rbp-16]
  push rax
  lea rax, [rip+.Lstr27]
  push rax
  pop rdi
  sub rsp, 8
  call _ael_sel
  add rsp, 8
  push rax
  mov rax, qword ptr [rbp-88]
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
  mov qword ptr [rbp-96], rax
  mov rax, qword ptr [rbp-48]
  push rax
  lea rax, [rip+.Lstr28]
  push rax
  pop rdi
  sub rsp, 8
  call _ael_sel
  add rsp, 8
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
  push rax
  lea rax, [rip+.Lstr29]
  push rax
  pop rdi
  sub rsp, 8
  call _ael_sel
  add rsp, 8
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
  mov qword ptr [rbp-104], rax
  mov rax, qword ptr [rbp-96]
  push rax
  lea rax, [rip+.Lstr30]
  push rax
  pop rdi
  sub rsp, 8
  call _ael_sel
  add rsp, 8
  push rax
  mov rax, qword ptr [rbp-24]
  push rax
  lea rax, [rip+.Lstr31]
  push rax
  pop rdi
  sub rsp, 8
  call _ael_sel
  add rsp, 8
  push rax
  lea rax, [rip+.Lstr32]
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
  mov qword ptr [rbp-112], rax
  mov rax, qword ptr [rbp-104]
  push rax
  lea rax, [rip+.Lstr33]
  push rax
  pop rdi
  sub rsp, 8
  call _ael_sel
  add rsp, 8
  push rax
  mov rax, qword ptr [rbp-112]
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
  mov rax, qword ptr [rbp-96]
  push rax
  lea rax, [rip+.Lstr34]
  push rax
  pop rdi
  sub rsp, 8
  call _ael_sel
  add rsp, 8
  push rax
  mov rax, qword ptr [rbp-24]
  push rax
  lea rax, [rip+.Lstr35]
  push rax
  pop rdi
  sub rsp, 8
  call _ael_sel
  add rsp, 8
  push rax
  lea rax, [rip+.Lstr36]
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
  mov qword ptr [rbp-120], rax
  mov rax, qword ptr [rbp-104]
  push rax
  lea rax, [rip+.Lstr37]
  push rax
  pop rdi
  sub rsp, 8
  call _ael_sel
  add rsp, 8
  push rax
  mov rax, qword ptr [rbp-120]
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
  mov rax, qword ptr [rbp-104]
  push rax
  lea rax, [rip+.Lstr38]
  push rax
  pop rdi
  sub rsp, 8
  call _ael_sel
  add rsp, 8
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
  push rax
  lea rax, [rip+.Lstr39]
  push rax
  pop rdi
  sub rsp, 8
  call _ael_sel
  add rsp, 8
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
  mov qword ptr [rbp-128], rax
  mov rax, qword ptr [rbp-128]
  push rax
  lea rax, [rip+.Lstr40]
  push rax
  pop rdi
  sub rsp, 8
  call _ael_sel
  add rsp, 8
  push rax
  mov rax, 80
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
  mov rax, qword ptr [rbp-128]
  push rax
  lea rax, [rip+.Lstr41]
  push rax
  pop rdi
  sub rsp, 8
  call _ael_sel
  add rsp, 8
  push rax
  mov rax, 1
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
  mov rax, qword ptr [rbp-128]
  push rax
  lea rax, [rip+.Lstr42]
  push rax
  pop rdi
  sub rsp, 8
  call _ael_sel
  add rsp, 8
  push rax
  mov rax, 4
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
  mov rax, qword ptr [rbp-128]
  push rax
  lea rax, [rip+.Lstr43]
  push rax
  pop rdi
  sub rsp, 8
  call _ael_sel
  add rsp, 8
  push rax
  mov rax, 5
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
  lea rax, [rip+.Larr0]
  push rax
  mov rax, 16
  pop rcx
  lea rax, [rcx + rax*8]
  push rax
  mov rax, qword ptr [rbp-16]
  push rax
  lea rax, [rip+.Lstr44]
  push rax
  pop rdi
  call _ael_sel
  push rax
  mov rax, qword ptr [rbp-104]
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
  sub rsp, 8
  call _ael_msg
  add rsp, 8
  pop rcx
  mov qword ptr [rcx], rax
  lea rax, [rip+.Lstr45]
  push rax
  pop rdi
  call _ael_cls
  mov qword ptr [rbp-136], rax
  mov rax, qword ptr [rbp-136]
  push rax
  lea rax, [rip+.Lstr46]
  push rax
  pop rdi
  sub rsp, 8
  call _ael_sel
  add rsp, 8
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
  push rax
  lea rax, [rip+.Lstr47]
  push rax
  pop rdi
  sub rsp, 8
  call _ael_sel
  add rsp, 8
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
  mov qword ptr [rbp-144], rax
  mov rax, qword ptr [rbp-144]
  push rax
  lea rax, [rip+.Lstr48]
  push rax
  pop rdi
  sub rsp, 8
  call _ael_sel
  add rsp, 8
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
  mov rax, qword ptr [rbp-144]
  push rax
  lea rax, [rip+.Lstr49]
  push rax
  pop rdi
  sub rsp, 8
  call _ael_sel
  add rsp, 8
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
  lea rax, [rip+.Larr0]
  push rax
  mov rax, 18
  pop rcx
  lea rax, [rcx + rax*8]
  push rax
  mov rax, qword ptr [rbp-16]
  push rax
  lea rax, [rip+.Lstr50]
  push rax
  pop rdi
  call _ael_sel
  push rax
  mov rax, qword ptr [rbp-144]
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
  sub rsp, 8
  call _ael_msg
  add rsp, 8
  pop rcx
  mov qword ptr [rcx], rax
  lea rax, [rip+.Larr0]
  push rax
  mov rax, 17
  pop rcx
  lea rax, [rcx + rax*8]
  push rax
  mov rax, qword ptr [rbp-16]
  push rax
  pop rdi
  sub rsp, 8
  call _ael_atlas
  add rsp, 8
  pop rcx
  mov qword ptr [rcx], rax
  lea rax, [rip+.Larr0]
  push rax
  mov rax, 19
  pop rcx
  lea rax, [rcx + rax*8]
  push rax
  mov rax, qword ptr [rbp-16]
  push rax
  pop rdi
  sub rsp, 8
  call _ael_quadbuf
  add rsp, 8
  pop rcx
  mov qword ptr [rcx], rax
  lea rax, [rip+.Larr0]
  push rax
  mov rax, 20
  pop rcx
  lea rax, [rcx + rax*8]
  push rax
  mov rax, qword ptr [rbp-16]
  push rax
  lea rax, [rip+.Lstr51]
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
  mov rax, 0
  push rax
  pop r9
  pop r8
  pop rcx
  pop rdx
  pop rsi
  pop rdi
  sub rsp, 8
  call _ael_msg
  add rsp, 8
  pop rcx
  mov qword ptr [rcx], rax
  lea rax, [rip+.Larr0]
  push rax
  mov rax, 21
  pop rcx
  lea rax, [rcx + rax*8]
  push rax
  mov rax, 1
  pop rcx
  mov qword ptr [rcx], rax
  jmp .Lend0
.Lfalse0:
.Lend0:
  mov rax, 22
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
  mov qword ptr [rbp-152], rax
  mov rax, 23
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
  mov qword ptr [rbp-160], rax
  lea rax, [rip+.Larr0]
  push rax
  mov rax, 20
  pop rcx
  lea rax, [rcx + rax*8]
  mov rax, qword ptr [rax]
  push rax
  lea rax, [rip+.Lstr52]
  push rax
  pop rdi
  sub rsp, 8
  call _ael_sel
  add rsp, 8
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
  mov qword ptr [rbp-168], rax
  mov rax, qword ptr [rbp-8]
  push rax
  lea rax, [rip+.Lstr53]
  push rax
  pop rdi
  sub rsp, 8
  call _ael_sel
  add rsp, 8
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
  mov qword ptr [rbp-176], rax
  mov rax, qword ptr [rbp-168]
  push rax
  lea rax, [rip+.Lstr54]
  push rax
  pop rdi
  sub rsp, 8
  call _ael_sel
  add rsp, 8
  push rax
  mov rax, qword ptr [rbp-176]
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
  mov qword ptr [rbp-184], rax
  mov rax, 29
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
  mov qword ptr [rbp-192], rax
  mov rax, 0
  mov qword ptr [rbp-200], rax
.Lstart1:
  mov rax, qword ptr [rbp-200]
  push rax
  mov rax, qword ptr [rbp-192]
  pop rcx
  cmp rcx, rax
  setl al
  movzx rax, al
  cmp rax, 0
  je .Lend1
  mov rax, 30
  push rax
  mov rax, qword ptr [rbp-200]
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
  mov qword ptr [rbp-208], rax
  mov rax, qword ptr [rbp-208]
  push rax
  mov rax, 0
  pop rcx
  cmp rcx, rax
  sete al
  movzx rax, al
  cmp rax, 0
  je .Lfalse2
  lea rax, [rip+.Larr0]
  push rax
  mov rax, 0
  pop rcx
  lea rax, [rcx + rax*8]
  push rax
  mov rax, 30
  push rax
  mov rax, qword ptr [rbp-200]
  push rax
  mov rax, 1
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
  sub rsp, 8
  call _ael_abi
  add rsp, 8
  pop rcx
  mov qword ptr [rcx], rax
  lea rax, [rip+.Larr0]
  push rax
  mov rax, 1
  pop rcx
  lea rax, [rcx + rax*8]
  push rax
  mov rax, 30
  push rax
  mov rax, qword ptr [rbp-200]
  push rax
  mov rax, 2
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
  sub rsp, 8
  call _ael_abi
  add rsp, 8
  pop rcx
  mov qword ptr [rcx], rax
  lea rax, [rip+.Larr0]
  push rax
  mov rax, 2
  pop rcx
  lea rax, [rcx + rax*8]
  push rax
  mov rax, 30
  push rax
  mov rax, qword ptr [rbp-200]
  push rax
  mov rax, 3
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
  sub rsp, 8
  call _ael_abi
  add rsp, 8
  pop rcx
  mov qword ptr [rcx], rax
  lea rax, [rip+.Larr0]
  push rax
  mov rax, 3
  pop rcx
  lea rax, [rcx + rax*8]
  push rax
  mov rax, 30
  push rax
  mov rax, qword ptr [rbp-200]
  push rax
  mov rax, 4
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
  sub rsp, 8
  call _ael_abi
  add rsp, 8
  pop rcx
  mov qword ptr [rcx], rax
  lea rax, [rip+.Larr0]
  push rax
  mov rax, 4
  pop rcx
  lea rax, [rcx + rax*8]
  push rax
  mov rax, 0
  pop rcx
  mov qword ptr [rcx], rax
  lea rax, [rip+.Larr0]
  push rax
  mov rax, 5
  pop rcx
  lea rax, [rcx + rax*8]
  push rax
  mov rax, 30
  push rax
  mov rax, qword ptr [rbp-200]
  push rax
  mov rax, 5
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
  sub rsp, 8
  call _ael_abi
  add rsp, 8
  pop rcx
  mov qword ptr [rcx], rax
  lea rax, [rip+.Larr0]
  push rax
  mov rax, 6
  pop rcx
  lea rax, [rcx + rax*8]
  push rax
  mov rax, qword ptr [rbp-152]
  pop rcx
  mov qword ptr [rcx], rax
  lea rax, [rip+.Larr0]
  push rax
  mov rax, 7
  pop rcx
  lea rax, [rcx + rax*8]
  push rax
  mov rax, qword ptr [rbp-160]
  pop rcx
  mov qword ptr [rcx], rax
  mov rax, qword ptr [rbp-184]
  push rax
  lea rax, [rip+.Larr0]
  push rax
  mov rax, 15
  pop rcx
  lea rax, [rcx + rax*8]
  mov rax, qword ptr [rax]
  push rax
  lea rax, [rip+.Larr0]
  push rax
  mov rax, 19
  pop rcx
  lea rax, [rcx + rax*8]
  mov rax, qword ptr [rax]
  push rax
  lea rax, [rip+.Larr0]
  push rax
  pop rcx
  pop rdx
  pop rsi
  pop rdi
  call _ael_draw_quad
  jmp .Lend2
.Lfalse2:
.Lend2:
  mov rax, qword ptr [rbp-208]
  push rax
  mov rax, 2
  pop rcx
  cmp rcx, rax
  sete al
  movzx rax, al
  cmp rax, 0
  je .Lfalse3
  lea rax, [rip+.Larr0]
  push rax
  mov rax, 0
  pop rcx
  lea rax, [rcx + rax*8]
  push rax
  mov rax, 30
  push rax
  mov rax, qword ptr [rbp-200]
  push rax
  mov rax, 1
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
  sub rsp, 8
  call _ael_abi
  add rsp, 8
  pop rcx
  mov qword ptr [rcx], rax
  lea rax, [rip+.Larr0]
  push rax
  mov rax, 1
  pop rcx
  lea rax, [rcx + rax*8]
  push rax
  mov rax, 30
  push rax
  mov rax, qword ptr [rbp-200]
  push rax
  mov rax, 2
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
  sub rsp, 8
  call _ael_abi
  add rsp, 8
  pop rcx
  mov qword ptr [rcx], rax
  lea rax, [rip+.Larr0]
  push rax
  mov rax, 2
  pop rcx
  lea rax, [rcx + rax*8]
  push rax
  mov rax, 30
  push rax
  mov rax, qword ptr [rbp-200]
  push rax
  mov rax, 3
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
  sub rsp, 8
  call _ael_abi
  add rsp, 8
  pop rcx
  mov qword ptr [rcx], rax
  lea rax, [rip+.Larr0]
  push rax
  mov rax, 3
  pop rcx
  lea rax, [rcx + rax*8]
  push rax
  mov rax, 30
  push rax
  mov rax, qword ptr [rbp-200]
  push rax
  mov rax, 4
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
  sub rsp, 8
  call _ael_abi
  add rsp, 8
  pop rcx
  mov qword ptr [rcx], rax
  mov rax, 30
  push rax
  mov rax, qword ptr [rbp-200]
  push rax
  mov rax, 5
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
  mov qword ptr [rbp-216], rax
  lea rax, [rip+.Larr0]
  push rax
  mov rax, 4
  pop rcx
  lea rax, [rcx + rax*8]
  push rax
  mov rax, qword ptr [rbp-216]
  push rax
  mov rax, 16777216
  pop rcx
  mov r8, rax
  mov rax, rcx
  cqo
  idiv r8
  pop rcx
  mov qword ptr [rcx], rax
  lea rax, [rip+.Larr0]
  push rax
  mov rax, 5
  pop rcx
  lea rax, [rcx + rax*8]
  push rax
  mov rax, qword ptr [rbp-216]
  push rax
  mov rax, 16777216
  pop rcx
  mov r8, rax
  mov rax, rcx
  cqo
  idiv r8
  mov rax, rdx
  pop rcx
  mov qword ptr [rcx], rax
  lea rax, [rip+.Larr0]
  push rax
  mov rax, 6
  pop rcx
  lea rax, [rcx + rax*8]
  push rax
  mov rax, qword ptr [rbp-152]
  pop rcx
  mov qword ptr [rcx], rax
  lea rax, [rip+.Larr0]
  push rax
  mov rax, 7
  pop rcx
  lea rax, [rcx + rax*8]
  push rax
  mov rax, qword ptr [rbp-160]
  pop rcx
  mov qword ptr [rcx], rax
  mov rax, qword ptr [rbp-184]
  push rax
  lea rax, [rip+.Larr0]
  push rax
  mov rax, 15
  pop rcx
  lea rax, [rcx + rax*8]
  mov rax, qword ptr [rax]
  push rax
  lea rax, [rip+.Larr0]
  push rax
  mov rax, 19
  pop rcx
  lea rax, [rcx + rax*8]
  mov rax, qword ptr [rax]
  push rax
  lea rax, [rip+.Larr0]
  push rax
  pop rcx
  pop rdx
  pop rsi
  pop rdi
  call _ael_draw_quad
  jmp .Lend3
.Lfalse3:
.Lend3:
  mov rax, qword ptr [rbp-208]
  push rax
  mov rax, 1
  pop rcx
  cmp rcx, rax
  sete al
  movzx rax, al
  cmp rax, 0
  je .Lfalse4
  lea rax, [rip+.Larr0]
  push rax
  mov rax, 0
  pop rcx
  lea rax, [rcx + rax*8]
  push rax
  mov rax, 30
  push rax
  mov rax, qword ptr [rbp-200]
  push rax
  mov rax, 3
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
  sub rsp, 8
  call _ael_abi
  add rsp, 8
  pop rcx
  mov qword ptr [rcx], rax
  lea rax, [rip+.Larr0]
  push rax
  mov rax, 1
  pop rcx
  lea rax, [rcx + rax*8]
  push rax
  mov rax, 30
  push rax
  mov rax, qword ptr [rbp-200]
  push rax
  mov rax, 1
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
  sub rsp, 8
  call _ael_abi
  add rsp, 8
  pop rcx
  mov qword ptr [rcx], rax
  lea rax, [rip+.Larr0]
  push rax
  mov rax, 2
  pop rcx
  lea rax, [rcx + rax*8]
  push rax
  mov rax, 30
  push rax
  mov rax, qword ptr [rbp-200]
  push rax
  mov rax, 2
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
  sub rsp, 8
  call _ael_abi
  add rsp, 8
  pop rcx
  mov qword ptr [rcx], rax
  lea rax, [rip+.Larr0]
  push rax
  mov rax, 3
  pop rcx
  lea rax, [rcx + rax*8]
  push rax
  mov rax, 30
  push rax
  mov rax, qword ptr [rbp-200]
  push rax
  mov rax, 4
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
  sub rsp, 8
  call _ael_abi
  add rsp, 8
  pop rcx
  mov qword ptr [rcx], rax
  lea rax, [rip+.Larr0]
  push rax
  mov rax, 4
  pop rcx
  lea rax, [rcx + rax*8]
  push rax
  mov rax, 30
  push rax
  mov rax, qword ptr [rbp-200]
  push rax
  mov rax, 5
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
  sub rsp, 8
  call _ael_abi
  add rsp, 8
  pop rcx
  mov qword ptr [rcx], rax
  lea rax, [rip+.Larr0]
  push rax
  mov rax, 5
  pop rcx
  lea rax, [rcx + rax*8]
  push rax
  mov rax, qword ptr [rbp-152]
  pop rcx
  mov qword ptr [rcx], rax
  lea rax, [rip+.Larr0]
  push rax
  mov rax, 6
  pop rcx
  lea rax, [rcx + rax*8]
  push rax
  mov rax, qword ptr [rbp-160]
  pop rcx
  mov qword ptr [rcx], rax
  lea rax, [rip+.Larr0]
  push rax
  mov rax, 7
  pop rcx
  lea rax, [rcx + rax*8]
  push rax
  lea rax, [rip+.Larr0]
  push rax
  mov rax, 17
  pop rcx
  lea rax, [rcx + rax*8]
  mov rax, qword ptr [rax]
  pop rcx
  mov qword ptr [rcx], rax
  lea rax, [rip+.Larr0]
  push rax
  mov rax, 8
  pop rcx
  lea rax, [rcx + rax*8]
  push rax
  lea rax, [rip+.Larr0]
  push rax
  mov rax, 18
  pop rcx
  lea rax, [rcx + rax*8]
  mov rax, qword ptr [rax]
  pop rcx
  mov qword ptr [rcx], rax
  mov rax, qword ptr [rbp-184]
  push rax
  lea rax, [rip+.Larr0]
  push rax
  mov rax, 16
  pop rcx
  lea rax, [rcx + rax*8]
  mov rax, qword ptr [rax]
  push rax
  lea rax, [rip+.Larr0]
  push rax
  mov rax, 19
  pop rcx
  lea rax, [rcx + rax*8]
  mov rax, qword ptr [rax]
  push rax
  lea rax, [rip+.Larr0]
  push rax
  pop rcx
  pop rdx
  pop rsi
  pop rdi
  call _ael_text
  jmp .Lend4
.Lfalse4:
.Lend4:
  mov rax, qword ptr [rbp-200]
  push rax
  mov rax, 1
  pop rcx
  add rax, rcx
  mov qword ptr [rbp-200], rax
  jmp .Lstart1
.Lend1:
  mov rax, qword ptr [rbp-184]
  push rax
  lea rax, [rip+.Lstr55]
  push rax
  pop rdi
  sub rsp, 8
  call _ael_sel
  add rsp, 8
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
  mov rax, qword ptr [rbp-8]
  push rax
  lea rax, [rip+.Lstr56]
  push rax
  pop rdi
  sub rsp, 8
  call _ael_sel
  add rsp, 8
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
  mov qword ptr [rbp-224], rax
  mov rax, qword ptr [rbp-168]
  push rax
  lea rax, [rip+.Lstr57]
  push rax
  pop rdi
  sub rsp, 8
  call _ael_sel
  add rsp, 8
  push rax
  mov rax, qword ptr [rbp-224]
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
  mov rax, qword ptr [rbp-168]
  push rax
  lea rax, [rip+.Lstr58]
  push rax
  pop rdi
  sub rsp, 8
  call _ael_sel
  add rsp, 8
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
  call _ael_mtldev
  mov qword ptr [rbp-8], rax
  mov rax, qword ptr [rbp-8]
  push rax
  pop rdi
  call _ael_setdevice
  mov rax, 640
  push rax
  mov rax, 480
  push rax
  pop rsi
  pop rdi
  call _ael_mtview
  mov qword ptr [rbp-16], rax
  call _ael_mkdelegate
  mov qword ptr [rbp-24], rax
  mov rax, qword ptr [rbp-16]
  push rax
  lea rax, [rip+.Lstr59]
  push rax
  pop rdi
  sub rsp, 8
  call _ael_sel
  add rsp, 8
  push rax
  mov rax, qword ptr [rbp-24]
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
  mov rax, qword ptr [rbp-16]
  push rax
  lea rax, [rip+.Lstr60]
  push rax
  pop rdi
  sub rsp, 8
  call _ael_sel
  add rsp, 8
  push rax
  mov rax, 80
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
  lea rax, [rip+.Lstr61]
  push rax
  mov rax, 640
  push rax
  mov rax, 480
  push rax
  mov rax, qword ptr [rbp-16]
  push rax
  pop rcx
  pop rdx
  pop rsi
  pop rdi
  call _ael_winv
  call _ael_run
  mov rax, 0
  leave
  ret
  leave
  ret
.section __TEXT,__cstring
.Lstr0: .asciz "aelir renders text"
.Lstr1: .asciz "no coretext, no objc source"
.Lstr2: .asciz "bitmap atlas from asm"
.Lstr3: .asciz "NSString"
.Lstr4: .asciz "stringWithUTF8String:"
.Lstr5: .asciz "#include <metal_stdlib>\nusing namespace metal;\nstruct VOut { float4 pos [[position]]; float2 local; float2 hs; float radius; float4 col; };\nstruct RP { float ox, oy, sx, sy, radius, r, g, b, a; };\nvertex VOut vr(const device float2 *corner [[buffer(0)]], constant RP &rp [[buffer(1)]], constant float2 &sz [[buffer(2)]], uint vid [[vertex_id]]) {\n  VOut o; float2 c = corner[vid];\n  float2 p = float2(rp.ox, rp.oy) + c * float2(rp.sx, rp.sy);\n  o.pos = float4(2.0f*p.x/sz.x - 1.0f, 1.0f - 2.0f*p.y/sz.y, 0.0f, 1.0f);\n  o.local = c * float2(rp.sx, rp.sy) - float2(rp.sx, rp.sy)*0.5f;\n  o.hs = float2(rp.sx, rp.sy)*0.5f; o.radius = rp.radius;\n  o.col = float4(rp.r, rp.g, rp.b, rp.a);\n  return o;\n}\nfloat sd(float2 p, float2 b, float r) { float2 q = abs(p) - b + r; return length(max(q, float2(0.0f))) + min(max(q.x, q.y), 0.0f) - r; }\nfragment float4 fr(VOut in [[stage_in]]) { float d = sd(in.local, in.hs, in.radius); float a = 1.0f - smoothstep(-0.8f, 0.8f, d); return float4(in.col.rgb * a, a); }"
.Lstr6: .asciz "newLibraryWithSource:options:error:"
.Lstr7: .asciz "MTLRenderPipelineDescriptor"
.Lstr8: .asciz "alloc"
.Lstr9: .asciz "init"
.Lstr10: .asciz "newFunctionWithName:"
.Lstr11: .asciz "stringWithUTF8String:"
.Lstr12: .asciz "vr"
.Lstr13: .asciz "setVertexFunction:"
.Lstr14: .asciz "newFunctionWithName:"
.Lstr15: .asciz "stringWithUTF8String:"
.Lstr16: .asciz "fr"
.Lstr17: .asciz "setFragmentFunction:"
.Lstr18: .asciz "colorAttachments"
.Lstr19: .asciz "objectAtIndexedSubscript:"
.Lstr20: .asciz "setPixelFormat:"
.Lstr21: .asciz "setBlendingEnabled:"
.Lstr22: .asciz "setSourceRGBBlendFactor:"
.Lstr23: .asciz "setDestinationRGBBlendFactor:"
.Lstr24: .asciz "newRenderPipelineStateWithDescriptor:error:"
.Lstr25: .asciz "stringWithUTF8String:"
.Lstr26: .asciz "#include <metal_stdlib>\nusing namespace metal;\nstruct VOut { float4 pos [[position]]; float2 uv; float4 col; };\nstruct TP { float ox, oy, sx, sy, u0, v0, u1, v1, r, g, b, a; };\nvertex VOut vt(const device float2 *corner [[buffer(0)]], constant TP &tp [[buffer(1)]], constant float2 &sz [[buffer(2)]], uint vid [[vertex_id]]) {\n  VOut o; float2 c = corner[vid];\n  float2 p = float2(tp.ox, tp.oy) + c * float2(tp.sx, tp.sy);\n  o.pos = float4(2.0f*p.x/sz.x - 1.0f, 1.0f - 2.0f*p.y/sz.y, 0.0f, 1.0f);\n  o.uv = float2(tp.u0 + c.x*(tp.u1-tp.u0), tp.v0 + c.y*(tp.v1-tp.v0));\n  o.col = float4(tp.r, tp.g, tp.b, tp.a);\n  return o;\n}\nfragment float4 ft(VOut in [[stage_in]], texture2d<float> tex [[texture(0)]], sampler s [[sampler(0)]]) { float lum = tex.sample(s, in.uv).r; float a = 1.0f - lum; return float4(in.col.rgb * a, a); }"
.Lstr27: .asciz "newLibraryWithSource:options:error:"
.Lstr28: .asciz "alloc"
.Lstr29: .asciz "init"
.Lstr30: .asciz "newFunctionWithName:"
.Lstr31: .asciz "stringWithUTF8String:"
.Lstr32: .asciz "vt"
.Lstr33: .asciz "setVertexFunction:"
.Lstr34: .asciz "newFunctionWithName:"
.Lstr35: .asciz "stringWithUTF8String:"
.Lstr36: .asciz "ft"
.Lstr37: .asciz "setFragmentFunction:"
.Lstr38: .asciz "colorAttachments"
.Lstr39: .asciz "objectAtIndexedSubscript:"
.Lstr40: .asciz "setPixelFormat:"
.Lstr41: .asciz "setBlendingEnabled:"
.Lstr42: .asciz "setSourceRGBBlendFactor:"
.Lstr43: .asciz "setDestinationRGBBlendFactor:"
.Lstr44: .asciz "newRenderPipelineStateWithDescriptor:error:"
.Lstr45: .asciz "MTLSamplerDescriptor"
.Lstr46: .asciz "alloc"
.Lstr47: .asciz "init"
.Lstr48: .asciz "setMinFilter:"
.Lstr49: .asciz "setMagFilter:"
.Lstr50: .asciz "newSamplerStateWithDescriptor:"
.Lstr51: .asciz "newCommandQueue"
.Lstr52: .asciz "commandBuffer"
.Lstr53: .asciz "currentRenderPassDescriptor"
.Lstr54: .asciz "renderCommandEncoderWithDescriptor:"
.Lstr55: .asciz "endEncoding"
.Lstr56: .asciz "currentDrawable"
.Lstr57: .asciz "presentDrawable:"
.Lstr58: .asciz "commit"
.Lstr59: .asciz "setDelegate:"
.Lstr60: .asciz "setColorPixelFormat:"
.Lstr61: .asciz "aelir render"
.section __DATA,__bss
.Larr0:
  .zero 192
