.intel_syntax noprefix
.text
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
  call _bal
  mov rax, qword ptr [rbp-8]
  push rax
  lea rax, [rip+.Lstr0]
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
  mov qword ptr [rbp-16], rax
  mov rax, qword ptr [rbp-16]
  push rax
  pop rdi
  call _bal
  lea rax, [rip+.Lstr1]
  push rax
  pop rdi
  call _ael_cls
  mov qword ptr [rbp-24], rax
  mov rax, qword ptr [rbp-24]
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
  mov rax, qword ptr [rbp-8]
  push rax
  lea rax, [rip+.Lstr4]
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
  mov rax, qword ptr [rbp-40]
  push rax
  pop rdi
  call _bal
  lea rax, [rip+.Lstr5]
  push rax
  pop rdi
  call _ael_cls
  mov qword ptr [rbp-48], rax
  mov rax, qword ptr [rbp-48]
  push rax
  lea rax, [rip+.Lstr6]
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
  lea rax, [rip+.Lstr7]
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
  mov rax, qword ptr [rbp-24]
  push rax
  lea rax, [rip+.Lstr8]
  push rax
  pop rdi
  sub rsp, 8
  call _ael_sel
  add rsp, 8
  push rax
  lea rax, [rip+.Lstr9]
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
  mov rax, qword ptr [rbp-40]
  push rax
  lea rax, [rip+.Lstr10]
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
  mov qword ptr [rbp-72], rax
  mov rax, qword ptr [rbp-56]
  push rax
  lea rax, [rip+.Lstr11]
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
  mov rax, qword ptr [rbp-24]
  push rax
  lea rax, [rip+.Lstr12]
  push rax
  pop rdi
  sub rsp, 8
  call _ael_sel
  add rsp, 8
  push rax
  lea rax, [rip+.Lstr13]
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
  mov rax, qword ptr [rbp-40]
  push rax
  lea rax, [rip+.Lstr14]
  push rax
  pop rdi
  sub rsp, 8
  call _ael_sel
  add rsp, 8
  push rax
  mov rax, qword ptr [rbp-80]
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
  mov rax, qword ptr [rbp-56]
  push rax
  lea rax, [rip+.Lstr15]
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
  mov rax, qword ptr [rbp-56]
  push rax
  lea rax, [rip+.Lstr16]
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
  mov qword ptr [rbp-96], rax
  mov rax, qword ptr [rbp-96]
  push rax
  lea rax, [rip+.Lstr17]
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
  mov rax, qword ptr [rbp-104]
  push rax
  lea rax, [rip+.Lstr18]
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
  mov rax, qword ptr [rbp-8]
  push rax
  lea rax, [rip+.Lstr19]
  push rax
  pop rdi
  sub rsp, 8
  call _ael_sel
  add rsp, 8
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
  call _ael_msg
  mov qword ptr [rbp-112], rax
  mov rax, qword ptr [rbp-112]
  push rax
  pop rdi
  call _bal
  mov rax, 0
  leave
  ret
  leave
  ret
.section __TEXT,__cstring
.Lstr0: .asciz "newCommandQueue"
.Lstr1: .asciz "NSString"
.Lstr2: .asciz "stringWithUTF8String:"
.Lstr3: .asciz "#include <metal_stdlib>\nusing namespace metal;\nvertex float4 vmain(uint i [[vertex_id]]) { return float4(0,0,0,1); }\nfragment float4 fmain() { return float4(1,0,0,1); }"
.Lstr4: .asciz "newLibraryWithSource:options:error:"
.Lstr5: .asciz "MTLRenderPipelineDescriptor"
.Lstr6: .asciz "alloc"
.Lstr7: .asciz "init"
.Lstr8: .asciz "stringWithUTF8String:"
.Lstr9: .asciz "vmain"
.Lstr10: .asciz "newFunctionWithName:"
.Lstr11: .asciz "setVertexFunction:"
.Lstr12: .asciz "stringWithUTF8String:"
.Lstr13: .asciz "fmain"
.Lstr14: .asciz "newFunctionWithName:"
.Lstr15: .asciz "setFragmentFunction:"
.Lstr16: .asciz "colorAttachments"
.Lstr17: .asciz "objectAtIndexedSubscript:"
.Lstr18: .asciz "setPixelFormat:"
.Lstr19: .asciz "newRenderPipelineStateWithDescriptor:error:"
