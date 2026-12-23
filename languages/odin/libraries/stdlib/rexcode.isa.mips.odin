import "core:rexcode/isa/mips"

// Use `import "core:rexcode/isa/mips"` for mips support. The module provides `decode_reserve`, `encode_reserve`, `mnemonic_to_string` and `register_name`.
package rexcode_mips

  // Pre-size the caller's decode output arrays for `data` (reserves on top of any existing elements; nil to skip; exact=true for the ceiling, else the estimate).
  decode_reserve :: proc(instructions: ^[dynamic]Instruction, inst_info: ^[dynamic]Instruction_Info, label_defs: ^[dynamic]Label_Definition, data: []u8, exact: bool = false)

  // Pre-size the caller's encode outputs (code grown by length so code[:] is a valid emit target; relocs reserved by capacity) so the encode hot path never reallocates. Allocates no new buffers; pass nil to skip either array.
  encode_reserve :: proc(code: ^[dynamic]u8, relocs: ^[dynamic]Relocation, instructions: []Instruction)

  // Canonical mnemonic spelling (lowercase; `_` maps to `.`, except in MSA). Canonical mnemonic spelling (lowercase; `_` maps to `.`, except in MSA).
  mnemonic_to_string :: proc(m: Mnemonic, lowercase: bool = true, allocator := context.temp_allocator) -> string

  // Canonical register name with leading `$`.
  register_name :: proc(r: Register, lowercase: bool = true, allocator := context.temp_allocator) -> string

  // In-place 32-bit byte-swap of `code`. Length must be a multiple of 4. Useful for switching a freshly-encoded buffer from native to wire endian when the consumer wants a single endian-conversion sweep after encoding.
  swap_bytes_u32_inplace :: proc(code: []u8)
