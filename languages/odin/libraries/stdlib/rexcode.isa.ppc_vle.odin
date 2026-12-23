import "core:rexcode/isa/ppc_vle"

// Use `import "core:rexcode/isa/ppc_vle"` for ppc vle support. The module provides `decode_reserve`, `elf_reloc_number`, `encode_reserve` and `mnemonic_to_string`.
package rexcode_ppc_vle

  // Pre-size the caller's decode output arrays for `data` (reserves on top of any existing elements; nil to skip; exact=true for the ceiling, else the estimate).
  decode_reserve :: proc(instructions: ^[dynamic]Instruction, inst_info: ^[dynamic]Instruction_Info, label_defs: ^[dynamic]Label_Definition, data: []u8, exact: bool = false)

  // Mapping table — each VLE reloc's official ELF number.
  elf_reloc_number :: proc(t: Relocation_Type) -> u32

  // Pre-size the caller's encode outputs (code grown by length so code[:] is a valid emit target; relocs reserved by capacity) so the encode hot path never reallocates. Allocates no new buffers; pass nil to skip either array.
  encode_reserve :: proc(code: ^[dynamic]u8, relocs: ^[dynamic]Relocation, instructions: []Instruction)
  // Convert mnemonic to string. The allocator determines the lifetime of the returned storage.
  mnemonic_to_string :: proc(m: Mnemonic, lowercase: bool = true, allocator := context.temp_allocator) -> string
  // Write register to the destination.
  write_register :: proc(sb: ^strings.Builder, r: Register, uppercase: bool)
