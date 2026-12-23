import "core:rexcode/isa/ppc_vle/tablegen"

// Use `import "core:rexcode/isa/ppc_vle/tablegen"` for tablegen support. The module provides `emit_decode_tables`, `emit_encode_tables`, `emit_file` and `emit_loader`.
package rexcode_ppc_vle_tablegen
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
  // Flags lit for `rexcode.isa.ppc_vle.tablegen`. Usage: `rexcode_ppc_vle_tablegen.flags_lit(f)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/rexcode/isa/ppc_vle/tablegen/gen.odin#L269)
  flags_lit :: proc(f: lib.Encoding_Flags) -> string
  // Entry point for the `rexcode.isa.ppc_vle.tablegen` example. Run the package directly to exercise the sample.
  main :: proc()
  // Primary key for `rexcode.isa.ppc_vle.tablegen`. When `e.flags.short`, returns `u16((e.bits >> 10) & 0x3F)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/rexcode/isa/ppc_vle/tablegen/gen.odin#L239)
  primary_key :: proc(e: Entry) -> u16
