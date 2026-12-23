import "core:rexcode/isa/ppc/tablegen"

// Use `import "core:rexcode/isa/ppc/tablegen"` for tablegen support. The module provides `emit_bucket_list`, `emit_decode_tables`, `emit_encode_tables` and `emit_file`.
package rexcode_ppc_tablegen
  // Emit the `bucket_list` operation into the tablegen instruction stream using the builder’s current position.
  emit_bucket_list :: proc(sb: ^strings.Builder, items: []u16)
  // Emit the `decode_tables` operation into the tablegen instruction stream using the builder’s current position.
  emit_decode_tables :: proc() -> (total: int)
  // Emit the `encode_tables` operation into the tablegen instruction stream using the builder’s current position.
  emit_encode_tables :: proc() -> (total: int)
  // Emit the `file` operation into the tablegen instruction stream using the builder’s current position.
  emit_file :: proc(path: string, sb: ^strings.Builder)
  // Emit the `form_idx` operation into the tablegen instruction stream using the builder’s current position.
  emit_form_idx :: proc(sb: ^strings.Builder, entries: []Entry)
  // Emit the `loader` operation into the tablegen instruction stream using the builder’s current position.
  emit_loader :: proc()
  // Emit the `range_table` operation into the tablegen instruction stream using the builder’s current position.
  emit_range_table :: proc(sb: ^strings.Builder, name: string, ranges: []Range)
  // Emit the `writer` operation into the tablegen instruction stream using the builder’s current position.
  emit_writer :: proc()
  // Enumerate keys for `rexcode.isa.ppc.tablegen`. Usage: `rexcode_ppc_tablegen.enumerate_keys(b, mask, key_shift, key_bits, out)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/rexcode/isa/ppc/tablegen/gen.odin#L263)
  enumerate_keys :: proc(b, mask: u32, key_shift: u32, key_bits: u32, out: ^[dynamic]u32)
  // Flags lit for `rexcode.isa.ppc.tablegen`. Usage: `rexcode_ppc_tablegen.flags_lit(f)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/rexcode/isa/ppc/tablegen/gen.odin#L331)
  flags_lit :: proc(f: lib.Encoding_Flags) -> string
  // Entry point for the `rexcode.isa.ppc.tablegen` example. Run the package directly to exercise the sample.
  main :: proc()
