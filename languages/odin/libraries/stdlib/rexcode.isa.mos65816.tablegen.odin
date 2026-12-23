import "core:rexcode/isa/mos65816/tablegen"

// Use `import "core:rexcode/isa/mos65816/tablegen"` for tablegen support. The module provides `emit_decode_tables`, `emit_encode_tables`, `emit_file` and `emit_loader`.
package rexcode_mos65816_tablegen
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
  // Flags lit for `rexcode.isa.mos65816.tablegen`. Usage: `rexcode_mos65816_tablegen.flags_lit(f)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/rexcode/isa/mos65816/tablegen/gen.odin#L186)
  flags_lit :: proc(f: lib.Encoding_Flags) -> string
  // Entry point for the `rexcode.isa.mos65816.tablegen` example. Run the package directly to exercise the sample.
  main :: proc()
  // Push for `rexcode.isa.mos65816.tablegen`. Usage: `rexcode_mos65816_tablegen.push(r, i)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/rexcode/isa/mos65816/tablegen/gen.odin#L155)
  push :: proc(r: ^Range, i: u16)
