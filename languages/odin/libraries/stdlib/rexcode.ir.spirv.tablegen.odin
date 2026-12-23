import "core:rexcode/ir/spirv/tablegen"

// Use `import "core:rexcode/ir/spirv/tablegen"` for tablegen support. The module provides `bit_pos`, `gen_bit_enum`, `gen_builders` and `gen_encoding_table`.
package rexcode_spirv_tablegen
  // Bit position for `rexcode.ir.spirv.tablegen`. Usage: `rexcode_spirv_tablegen.bit_pos(mask)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/rexcode/ir/spirv/tablegen/gen.odin#L522)
  bit_pos :: proc(mask: i64) -> int
  // Gen bit enum for `rexcode.ir.spirv.tablegen`. Usage: `rexcode_spirv_tablegen.gen_bit_enum(sb, name, k)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/rexcode/ir/spirv/tablegen/gen.odin#L146)
  gen_bit_enum :: proc(sb: ^strings.Builder, name: string, k: json.Object)
  // Gen builders for `rexcode.ir.spirv.tablegen`. Usage: `rexcode_spirv_tablegen.gen_builders(insts, kinds)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/rexcode/ir/spirv/tablegen/gen.odin#L275)
  gen_builders :: proc(insts: json.Array, kinds: json.Array) -> int

  // --- encoding_table.odin : the operand-layout table that drives the codec. INSTRUCTION_INDEX[opcode] -> a run of INSTRUCTION_SPECS (the opcode's operands). When an enum operand's value/bit is in ENUM_PARAMS, its PARAM_SPECS run follows as trailing operands. ---
  gen_encoding_table :: proc(insts: json.Array, kinds: json.Array) -> int

  // --- opcodes.odin : the Opcode enum (deduped by opcode; the grammar lists aliased opnames sharing an opcode, e.g. *GOOGLE == *KHR -- first wins). ---
  gen_opcodes :: proc(insts: json.Array) -> int

  // --- operand_kinds.odin : the Spec_Kind dispatch enum + every ValueEnum (Odin enum) and BitEnum (bit_set + _Bit enum). ---
  gen_operand_kinds :: proc(kinds: json.Array) -> int
  // Gen value enum for `rexcode.ir.spirv.tablegen`. Usage: `rexcode_spirv_tablegen.gen_value_enum(sb, name, k)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/rexcode/ir/spirv/tablegen/gen.odin#L121)
  gen_value_enum :: proc(sb: ^strings.Builder, name: string, k: json.Object)

  // A valid Odin enumerant identifier (SPIR-V enumerants are already valid; guard the rare leading digit / stray punctuation anyway).
  ident :: proc(name: string) -> string
  // Test whether the input is alnum under the rules of `rexcode.ir.spirv.tablegen`.
  is_alnum :: proc(c: u8) -> bool
  // Test whether the input is digit under the rules of `rexcode.ir.spirv.tablegen`.
  is_digit :: proc(c: u8) -> bool
  // Test whether the input is lower under the rules of `rexcode.ir.spirv.tablegen`.
  is_lower :: proc(c: u8) -> bool
  // Test whether the input is upper under the rules of `rexcode.ir.spirv.tablegen`.
  is_upper :: proc(c: u8) -> bool
  // Entry point for the `rexcode.ir.spirv.tablegen` example. Run the package directly to exercise the sample.
  main :: proc()

  // An enumerant value is either a JSON integer or a hex string ("0x0001").
  parse_value :: proc(v: json.Value) -> i64

  // CamelCase grammar kind -> Snake_Case Odin type name (AddressingModel -> Addressing_Model, FPRoundingMode -> FP_Rounding_Mode), preserving acronym runs.
  snake :: proc(name: string) -> string
  // Write file to the destination.
  write_file :: proc(path: string, sb: ^strings.Builder)
