.intel_syntax noprefix
.text
.globl _aelir_render
_aelir_render:
  push rbp
  mov rbp, rsp
  sub rsp, 256
  mov qword ptr [rbp-8], rdi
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
  je .Lfalse0
  lea rax, [rip+.Lstr0]
  push rax
  pop rdi
  call _ael_cls
  mov qword ptr [rbp-16], rax
  mov rax, qword ptr [rbp-16]
  push rax
  lea rax, [rip+.Lstr1]
  push rax
  pop rdi
  sub rsp, 8
  call _ael_sel
  add rsp, 8
  push rax
  lea rax, [rip+.Lstr2]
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
  mov qword ptr [rbp-24], rax
  lea rax, [rip+.Larr0]
  push rax
  mov rax, 4
  pop rcx
  lea rax, [rcx + rax*8]
  mov rax, qword ptr [rax]
  push rax
  lea rax, [rip+.Lstr3]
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
  mov qword ptr [rbp-32], rax
  lea rax, [rip+.Lstr4]
  push rax
  pop rdi
  call _ael_cls
  mov qword ptr [rbp-40], rax
  mov rax, qword ptr [rbp-40]
  push rax
  lea rax, [rip+.Lstr5]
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
  mov qword ptr [rbp-48], rax
  mov rax, qword ptr [rbp-16]
  push rax
  lea rax, [rip+.Lstr7]
  push rax
  pop rdi
  sub rsp, 8
  call _ael_sel
  add rsp, 8
  push rax
  lea rax, [rip+.Lstr8]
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
  mov rax, qword ptr [rbp-32]
  push rax
  lea rax, [rip+.Lstr9]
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
  mov qword ptr [rbp-64], rax
  mov rax, qword ptr [rbp-48]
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
  mov rax, qword ptr [rbp-16]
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
  mov qword ptr [rbp-72], rax
  mov rax, qword ptr [rbp-32]
  push rax
  lea rax, [rip+.Lstr13]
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
  mov qword ptr [rbp-80], rax
  mov rax, qword ptr [rbp-48]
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
  mov rax, qword ptr [rbp-48]
  push rax
  lea rax, [rip+.Lstr15]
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
  mov qword ptr [rbp-88], rax
  mov rax, qword ptr [rbp-88]
  push rax
  lea rax, [rip+.Lstr17]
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
  lea rax, [rip+.Larr0]
  push rax
  mov rax, 5
  pop rcx
  lea rax, [rcx + rax*8]
  push rax
  lea rax, [rip+.Larr0]
  push rax
  mov rax, 4
  pop rcx
  lea rax, [rcx + rax*8]
  mov rax, qword ptr [rax]
  push rax
  lea rax, [rip+.Lstr18]
  push rax
  pop rdi
  call _ael_sel
  push rax
  mov rax, qword ptr [rbp-48]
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
  mov rax, 0
  pop rcx
  lea rax, [rcx + rax*8]
  push rax
  mov rax, 1
  pop rcx
  mov qword ptr [rcx], rax
  jmp .Lend0
.Lfalse0:
.Lend0:
  lea rax, [rip+.Larr0]
  push rax
  mov rax, 6
  pop rcx
  lea rax, [rcx + rax*8]
  mov rax, qword ptr [rax]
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
  mov qword ptr [rbp-96], rax
  mov rax, qword ptr [rbp-8]
  push rax
  lea rax, [rip+.Lstr20]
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
  lea rax, [rip+.Lstr21]
  push rax
  pop rdi
  sub rsp, 8
  call _ael_sel
  add rsp, 8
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
  call _ael_msg
  mov qword ptr [rbp-112], rax
  mov rax, qword ptr [rbp-112]
  push rax
  lea rax, [rip+.Lstr22]
  push rax
  pop rdi
  sub rsp, 8
  call _ael_sel
  add rsp, 8
  push rax
  lea rax, [rip+.Larr0]
  push rax
  mov rax, 5
  pop rcx
  lea rax, [rcx + rax*8]
  mov rax, qword ptr [rax]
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
  mov rax, qword ptr [rbp-112]
  push rax
  lea rax, [rip+.Lstr23]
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
  mov rax, 3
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
  mov rax, qword ptr [rbp-112]
  push rax
  lea rax, [rip+.Lstr24]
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
  lea rax, [rip+.Lstr25]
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
  mov qword ptr [rbp-120], rax
  mov rax, qword ptr [rbp-96]
  push rax
  lea rax, [rip+.Lstr26]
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
  mov rax, qword ptr [rbp-96]
  push rax
  lea rax, [rip+.Lstr27]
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
  lea rax, [rip+.Larr0]
  push rax
  mov rax, 4
  pop rcx
  lea rax, [rcx + rax*8]
  push rax
  mov rax, qword ptr [rbp-8]
  pop rcx
  mov qword ptr [rcx], rax
  lea rax, [rip+.Larr0]
  push rax
  mov rax, 6
  pop rcx
  lea rax, [rcx + rax*8]
  push rax
  mov rax, qword ptr [rbp-8]
  push rax
  lea rax, [rip+.Lstr28]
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
  lea rax, [rip+.Lstr29]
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
  lea rax, [rip+.Lstr30]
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
  mov rax, qword ptr [rbp-16]
  push rax
  lea rax, [rip+.Lstr31]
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
  lea rax, [rip+.Lstr32]
  push rax
  mov rax, 640
  push rax
  mov rax, 480
  push rax
  pop rdx
  pop rsi
  pop rdi
  call _ael_win2
  mov qword ptr [rbp-32], rax
  mov rax, qword ptr [rbp-32]
  push rax
  lea rax, [rip+.Lstr33]
  push rax
  pop rdi
  sub rsp, 8
  call _ael_sel
  add rsp, 8
  push rax
  mov rax, qword ptr [rbp-16]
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
.Lstr0: .asciz "NSString"
.Lstr1: .asciz "stringWithUTF8String:"
.Lstr2: .asciz "#include <metal_stdlib>\nusing namespace metal;\nvertex float4 vmain(uint vid [[vertex_id]]) { float2 p; if (vid == 0) { p = float2(-1,-1); } else { if (vid == 1) { p = float2(3,-1); } else { p = float2(-1,3); } } return float4(p, 0, 1); }\nfragment float4 fmain() { return float4(0.2, 0.6, 0.9, 1.0); }"
.Lstr3: .asciz "newLibraryWithSource:options:error:"
.Lstr4: .asciz "MTLRenderPipelineDescriptor"
.Lstr5: .asciz "alloc"
.Lstr6: .asciz "init"
.Lstr7: .asciz "stringWithUTF8String:"
.Lstr8: .asciz "vmain"
.Lstr9: .asciz "newFunctionWithName:"
.Lstr10: .asciz "setVertexFunction:"
.Lstr11: .asciz "stringWithUTF8String:"
.Lstr12: .asciz "fmain"
.Lstr13: .asciz "newFunctionWithName:"
.Lstr14: .asciz "setFragmentFunction:"
.Lstr15: .asciz "colorAttachments"
.Lstr16: .asciz "objectAtIndexedSubscript:"
.Lstr17: .asciz "setPixelFormat:"
.Lstr18: .asciz "newRenderPipelineStateWithDescriptor:error:"
.Lstr19: .asciz "commandBuffer"
.Lstr20: .asciz "currentRenderPassDescriptor"
.Lstr21: .asciz "renderCommandEncoderWithDescriptor:"
.Lstr22: .asciz "setRenderPipelineState:"
.Lstr23: .asciz "drawPrimitives:vertexStart:vertexCount:"
.Lstr24: .asciz "endEncoding"
.Lstr25: .asciz "currentDrawable"
.Lstr26: .asciz "presentDrawable:"
.Lstr27: .asciz "commit"
.Lstr28: .asciz "newCommandQueue"
.Lstr29: .asciz "setDelegate:"
.Lstr30: .asciz "setColorPixelFormat:"
.Lstr31: .asciz "setEnableSetNeedsDisplay:"
.Lstr32: .asciz "aelir metal in aelir"
.Lstr33: .asciz "setContentView:"
.section __DATA,__bss
.Larr0:
  .zero 64
