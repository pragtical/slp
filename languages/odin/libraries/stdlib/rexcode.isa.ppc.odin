import "core:rexcode/isa/ppc"

// Use `import "core:rexcode/isa/ppc"` for ppc support. The module provides `decode_reserve`, `encode_reserve`, `mnemonic_to_string` and `register_name`.
package rexcode_ppc

  // Pre-size the caller's decode output arrays for `data` (reserves on top of any existing elements; nil to skip; exact=true for the ceiling, else the estimate).
  decode_reserve :: proc(instructions: ^[dynamic]Instruction, inst_info: ^[dynamic]Instruction_Info, label_defs: ^[dynamic]Label_Definition, data: []u8, exact: bool = false)

  // Pre-size the caller's encode outputs (code grown by length so code[:] is a valid emit target; relocs reserved by capacity) so the encode hot path never reallocates. Allocates no new buffers; pass nil to skip either array.
  encode_reserve :: proc(code: ^[dynamic]u8, relocs: ^[dynamic]Relocation, instructions: []Instruction)
  // Convert mnemonic to string. The allocator determines the lifetime of the returned storage.
  mnemonic_to_string :: proc(m: Mnemonic, lowercase: bool = true, allocator := context.temp_allocator) -> string
  // Register name for `rexcode.isa.ppc`. The allocator determines the lifetime of the returned storage. [Source](https://github.com/odin-lang/Odin/blob/master/core/rexcode/isa/ppc/printer.odin#L43)
  register_name :: proc(r: Register, lowercase: bool = true, allocator := context.temp_allocator) -> string
  // Write mnemonic to the destination.
  write_mnemonic :: proc(sb: ^strings.Builder, m: Mnemonic, uppercase: bool)
  // Write register to the destination.
  write_register :: proc(sb: ^strings.Builder, r: Register, uppercase: bool)
