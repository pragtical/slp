return {
  ["operators"] = {},
  ["version"] = 1,
  ["language"] = "RISC-V Assembly",
  ["files"] = { "%.riscv%.[sS]$", "%.asm$", "%.[sS]$" },
  ["words"] = {
    ["literal"] = "a0 a1 a2 a3 a4 a5 a6 a7 f0 f1 f10 f11 f12 f13 f14 f15 f16 f17 f18 f19 f2 f20 f21 f22 f23 f24 f25 f26 f27 f28 f29 f3 f30 f31 f4 f5 f6 f7 f8 f9 fa0 fa1 fa2 fa3 fa4 fa5 fa6 fa7 fcsr fflags fp frm fs0 fs1 fs10 fs11 fs2 fs3 fs4 fs5 fs6 fs7 fs8 fs9 ft0 ft1 ft10 ft11 ft2 ft3 ft4 ft5 ft6 ft7 ft8 ft9 gp pc ra s0 s1 s10 s11 s2 s3 s4 s5 s6 s7 s8 s9 sp t0 t1 t2 t3 t4 t5 t6 tp v0 v1 v10 v11 v12 v13 v14 v15 v16 v17 v18 v19 v2 v20 v21 v22 v23 v24 v25 v26 v27 v28 v29 v3 v30 v31 v4 v5 v6 v7 v8 v9 vcsr vl vlenb vstart vtype vxrm vxsat x0 x1 x10 x11 x12 x13 x14 x15 x16 x17 x18 x19 x2 x20 x21 x22 x23 x24 x25 x26 x27 x28 x29 x3 x30 x31 x4 x5 x6 x7 x8 x9 zero",
    ["type"] = ".2byte .4byte .8byte .align .asciz .balign .bss .byte .comm .common .data .dtpreldword .dtprelword .dword .endm .equ .file .globl .half .ident .incbin .local .macro .option .p2align .rodata .section .size .sleb128 .string .text .type .uleb128 .word .zero",
  },
}
