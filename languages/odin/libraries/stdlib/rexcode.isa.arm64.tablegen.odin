import "core:rexcode/isa/arm64/tablegen"

// Use `import "core:rexcode/isa/arm64/tablegen"` for tablegen support. The module provides `emit_decode_tables`, `emit_encode_tables`, `emit_file` and `emit_loader`.
package rexcode_arm64_tablegen
  // Emit the `decode_tables` operation into the tablegen instruction stream using the builder’s current position.
  emit_decode_tables :: proc() -> (total: int)
  // Emit the `encode_tables` operation into the tablegen instruction stream using the builder’s current position.
  emit_encode_tables :: proc() -> (total: int)
  // Emit the `file` operation into the tablegen instruction stream using the builder’s current position.
  emit_file :: proc(path: string, sb: ^strings.Builder)
  // Emit the `loader` operation into the tablegen instruction stream using the builder’s current position.
  emit_loader :: proc()
  // Emit the `range` operation into the tablegen instruction stream using the builder’s current position.
  emit_range :: proc(sb: ^strings.Builder, name: string, ranges: []Range)
  // Emit the `writer` operation into the tablegen instruction stream using the builder’s current position.
  emit_writer :: proc()
  // Flags lit for `rexcode.isa.arm64.tablegen`. Usage: `rexcode_arm64_tablegen.flags_lit(f, ops)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/rexcode/isa/arm64/tablegen/gen.odin#L269)
  flags_lit :: proc(f: lib.Encoding_Flags, ops: [5]lib.Operand_Type) -> string
  // Entry point for the `rexcode.isa.arm64.tablegen` example. Run the package directly to exercise the sample.
  main :: proc()
  // Push for `rexcode.isa.arm64.tablegen`. Usage: `rexcode_arm64_tablegen.push(r, i)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/rexcode/isa/arm64/tablegen/gen.odin#L246)
  push :: proc(r: ^Range, i: u16)
  // Write clobber to the destination.
  write_clobber :: proc(sb: ^strings.Builder, clobber: lib.Clobber)
