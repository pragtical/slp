import "core:rexcode/isa/arm64"

// Use `import "core:rexcode/isa/arm64"` for arm64 support. The module provides `decode_bitmask_imm`, `decode_reserve`, `encode_bitmask_imm` and `encode_reserve`.
package rexcode_arm64

  // decode_bitmask_imm reconstructs the logical bitmask value from N:immr:imms, at the given width (32 or 64). Returns ok=false if the encoding is invalid.
  decode_bitmask_imm :: proc(n, immr, imms: u8, is_64: bool) -> (value: u64, ok: bool)

  // Pre-size the caller's decode output arrays for `data` (reserves on top of any existing elements; nil to skip; exact=true for the ceiling, else the estimate).
  decode_reserve :: proc(instructions: ^[dynamic]Instruction, inst_info: ^[dynamic]Instruction_Info, label_defs: ^[dynamic]Label_Definition, data: []u8, exact: bool = false)

  // encode_bitmask_imm runs the bitmask-immediate algorithm and returns the three component fields (N, immr, imms) along with a success flag.
  encode_bitmask_imm :: proc(value: u64, is_64: bool) -> (n: u8, immr: u8, imms: u8, ok: bool)

  // Pre-size the caller's encode outputs (code grown by length so code[:] is a valid emit target; relocs reserved by capacity) so the encode hot path never reallocates. Allocates no new buffers; pass nil to skip either array.
  encode_reserve :: proc(code: ^[dynamic]u8, relocs: ^[dynamic]Relocation, instructions: []Instruction)

  // is_valid_bitmask_imm returns true if `value` is a valid AArch64 logical- immediate when interpreted at the given width.
  is_valid_bitmask_imm :: proc(value: u64, is_64: bool) -> bool
  // Convert mnemonic to string. The allocator determines the lifetime of the returned storage.
  mnemonic_to_string :: proc(m: Mnemonic, lowercase: bool = true, allocator := context.temp_allocator) -> string
  // Register name for `rexcode.isa.arm64`. The allocator determines the lifetime of the returned storage. [Source](https://github.com/odin-lang/Odin/blob/master/core/rexcode/isa/arm64/printer.odin#L65)
  register_name :: proc(r: Register, lowercase: bool = true, allocator := context.temp_allocator) -> string

  // Name for a system register, or ok=false when it is not one we know -- callers should fall back to printing the raw field.
  sysreg_name :: proc(sr: Register) -> (name: string, ok: bool)
