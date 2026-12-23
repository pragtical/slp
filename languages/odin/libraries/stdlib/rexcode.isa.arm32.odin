import "core:rexcode/isa/arm32"

// Use `import "core:rexcode/isa/arm32"` for arm32 support. The module provides `decode_neon_modimm`, `decode_reserve`, `decode_t32_modimm` and `decode_vfp_imm8_f16`.
package rexcode_arm32

  // Decode the 8-bit abcdefgh + cmode + op back into a 32-bit constant.
  decode_neon_modimm :: proc(abcdefgh: u32, cmode: u32, op: u32) -> u32

  // Pre-size the caller's decode output arrays for `data` (reserves on top of any existing elements; nil to skip; exact=true for the ceiling, else the estimate).
  decode_reserve :: proc(instructions: ^[dynamic]Instruction, inst_info: ^[dynamic]Instruction_Info, label_defs: ^[dynamic]Label_Definition, data: []u8, exact: bool = false)

  // Decode a 12-bit i:imm3:imm8 field to its 32-bit constant value.
  decode_t32_modimm :: proc(field12: u32) -> u32
  // Decode vfp imm8 f16 for `rexcode.isa.arm32`. Usage: `rexcode_arm32.decode_vfp_imm8_f16(abcdefgh)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/rexcode/isa/arm32/immediates.odin#L472)
  decode_vfp_imm8_f16 :: proc(abcdefgh: u32) -> u16
  // Decode vfp imm8 f32 for `rexcode.isa.arm32`. Usage: `rexcode_arm32.decode_vfp_imm8_f32(abcdefgh)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/rexcode/isa/arm32/immediates.odin#L403)
  decode_vfp_imm8_f32 :: proc(abcdefgh: u32) -> u32
  // Decode vfp imm8 f64 for `rexcode.isa.arm32`. Usage: `rexcode_arm32.decode_vfp_imm8_f64(abcdefgh)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/rexcode/isa/arm32/immediates.odin#L426)
  decode_vfp_imm8_f64 :: proc(abcdefgh: u32) -> u64

  // Encode an arbitrary 32-bit constant as an A32 modified-immediate. Returns the 12-bit field on success.
  encode_a32_modimm :: proc(value: u32) -> (u32, bool)

  // Encode a (32-bit) constant for NEON immediate operations. On success, returns (cmode, op, abcdefgh) packed in the low bits as a single u32: bits 12:8 = cmode, bit 7 = op, bits 7:0 = abcdefgh... actually returns a struct.
  encode_neon_modimm :: proc(value: u32) -> (form: NEON_Imm_Form, ok: bool)

  // Pre-size the caller's encode outputs (code grown by length so code[:] is a valid emit target; relocs reserved by capacity) so the encode hot path never reallocates. Allocates no new buffers; pass nil to skip either array.
  encode_reserve :: proc(code: ^[dynamic]u8, relocs: ^[dynamic]Relocation, instructions: []Instruction)

  // Encode an arbitrary 32-bit constant as a T32 modified-immediate. Returns 12 bits packed as i:imm3:imm8 on success.
  encode_t32_modimm :: proc(value: u32) -> (u32, bool)
  // Encode vfp imm8 f16 for `rexcode.isa.arm32`. Usage: `rexcode_arm32.encode_vfp_imm8_f16(value)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/rexcode/isa/arm32/immediates.odin#L435)
  encode_vfp_imm8_f16 :: proc(value: u16) -> (u8, bool)
  // Encode vfp imm8 f32 for `rexcode.isa.arm32`. Usage: `rexcode_arm32.encode_vfp_imm8_f32(value)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/rexcode/isa/arm32/immediates.odin#L380)
  encode_vfp_imm8_f32 :: proc(value: u32) -> (u8, bool)
  // Encode vfp imm8 f64 for `rexcode.isa.arm32`. Usage: `rexcode_arm32.encode_vfp_imm8_f64(value)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/rexcode/isa/arm32/immediates.odin#L412)
  encode_vfp_imm8_f64 :: proc(value: u64) -> (u8, bool)
  // Convert mnemonic to string. The allocator determines the lifetime of the returned storage.
  mnemonic_to_string :: proc(m: Mnemonic, lowercase: bool = true, allocator := context.temp_allocator) -> string
  // Register name for `rexcode.isa.arm32`. The allocator determines the lifetime of the returned storage. [Source](https://github.com/odin-lang/Odin/blob/master/core/rexcode/isa/arm32/printer.odin#L56)
  register_name :: proc(r: Register, lowercase: bool = true, allocator := context.temp_allocator) -> string
