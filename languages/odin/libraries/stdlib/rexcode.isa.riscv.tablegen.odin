import "core:rexcode/isa/riscv/tablegen"

// Use `import "core:rexcode/isa/riscv/tablegen"` for tablegen support. The module provides `emit_decode_tables`, `emit_encode_tables`, `emit_file` and `emit_loader`.
package rexcode_riscv_tablegen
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
  // Flags lit for `rexcode.isa.riscv.tablegen`. Usage: `rexcode_riscv_tablegen.flags_lit(f)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/rexcode/isa/riscv/tablegen/gen.odin#L327)
  flags_lit :: proc(f: lib.Encoding_Flags) -> string
  // Entry point for the `rexcode.isa.riscv.tablegen` example. Run the package directly to exercise the sample.
  main :: proc()
  // Push for `rexcode.isa.riscv.tablegen`. Usage: `rexcode_riscv_tablegen.push(r, i)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/rexcode/isa/riscv/tablegen/gen.odin#L246)
  push :: proc(r: ^Range, i: u16)
  // Write clobber row to the destination.
  write_clobber_row :: proc(sb: ^strings.Builder, c: lib.Clobber)
