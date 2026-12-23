import "core:rexcode/isa/x86"

// Use `import "core:rexcode/isa/x86"` for x86 support. The module provides `canonical_mnemonic`, `decode_implicit_operand`, `decode_opcode` and `decode_operands`.
package rexcode_x86

  // The name a disassembler prints for `m`'s encoding — `m` itself unless it is a declared alias. Useful to an assembler front-end that accepts either spelling and wants to compare against decoder output.
  canonical_mnemonic :: proc(m: Mnemonic) -> Mnemonic
  // Decode implicit operand for `rexcode.isa.x86`. Usage: `rexcode_x86.decode_implicit_operand(op_type)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/rexcode/isa/x86/decoder.odin#L1215)
  decode_implicit_operand :: proc(op_type: Operand_Type) -> Operand
  // Decode opcode for `rexcode.isa.x86`. Inspect `err` before consuming the other returned values.
  decode_opcode :: proc(state: ^Decoder_State) -> (entry: ^Decode_Entry, vex_entry: ^VEX_Decode_Entry, err: Error_Code)
  // Decode operands for `rexcode.isa.x86`. Updates `inst.mnemonic`, `inst.operand_count` and `state.position`. Inspect `err` before consuming the other returned values. [Source](https://github.com/odin-lang/Odin/blob/master/core/rexcode/isa/x86/decoder.odin#L832)
  decode_operands :: proc(state: ^Decoder_State, entry: ^Decode_Entry) -> (inst: Instruction, err: Error_Code)
  // Decode operands vex for `rexcode.isa.x86`. Updates `inst.mnemonic`, `inst.operand_count` and `state.position`. [Source](https://github.com/odin-lang/Odin/blob/master/core/rexcode/isa/x86/decoder.odin#L903)
  decode_operands_vex :: proc(state: ^Decoder_State, entry: ^VEX_Decode_Entry) -> (inst: Instruction, err: Error_Code)

  // Pre-size the caller's encode output buffers so the encode hot path never reallocates. `code` is the caller's dynamic []u8 (sliced as `code[:]` when calling encode); its LENGTH is grown to hold the worst case so the slice is a valid emit target. `relocs` capacity is reserved on top of whatever it already holds. Both are optional (nil to skip). Grows only the caller's own arrays, and is a no-op for any that are already big enough.
  encode_reserve :: proc(code: ^[dynamic]u8, relocs: ^[dynamic]Relocation, instructions: []Instruction)

  // Check if instruction matches encoding (inlined for hot path). `mode` lets default_64 entries match 32-bit operands in i386 and filters out mode-restricted (mode_32_only) encodings when not in i386.
  encoding_matches_inline :: proc(inst: ^Instruction, enc: ^Encoding, mode: Mode) -> bool

  // Derive the flat recipe for one encoding form. Pure; identical whether called here at startup or (later) from the table generator.
  form_to_recipe :: proc(enc: ^Encoding) -> (r: Form_Recipe)

  // Is `m` a name the decoder never produces?
  is_mnemonic_alias :: proc(m: Mnemonic) -> bool
  // Mem base for `rexcode.isa.x86`. When `m.base_hw == MEM_BASE_NONE`, returns `NONE`. [Source](https://github.com/odin-lang/Odin/blob/master/core/rexcode/isa/x86/operands.odin#L117)
  mem_base :: proc(m: Memory) -> Register
  // Mem index for `rexcode.isa.x86`. When `m.index_hw == MEM_INDEX_NONE`, returns `NONE`. [Source](https://github.com/odin-lang/Odin/blob/master/core/rexcode/isa/x86/operands.odin#L125)
  mem_index :: proc(m: Memory) -> Register
  // Mem make for `rexcode.isa.x86`. Updates `mem.base_class`, `mem.base_ext` and `mem.base_hw`. [Source](https://github.com/odin-lang/Odin/blob/master/core/rexcode/isa/x86/operands.odin#L48)
  mem_make :: proc(base: Register, index: Register, scale: u8, disp: i32, segment: Register) -> Memory
  // Convert mnemonic to string.
  mnemonic_to_string :: proc(m: Mnemonic, lowercase: bool) -> string
  // Convert op type to size.
  op_type_to_size :: proc(op_type: Operand_Type) -> u8
  // Register name for `rexcode.isa.x86`. When `r == NONE`, returns `"???"`. [Source](https://github.com/odin-lang/Odin/blob/master/core/rexcode/isa/x86/printer.odin#L64)
  register_name :: proc(r: Register, lowercase: bool) -> string
