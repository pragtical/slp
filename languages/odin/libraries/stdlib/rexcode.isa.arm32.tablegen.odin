import "core:rexcode/isa/arm32/tablegen"

// Use `import "core:rexcode/isa/arm32/tablegen"` for tablegen support. The module provides `emit_decode_tables`, `emit_encode_tables`, `emit_file` and `emit_loader`.
package rexcode_arm32_tablegen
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
  // Emit the `u16_array` operation into the tablegen instruction stream using the builder’s current position.
  emit_u16_array :: proc(sb: ^strings.Builder, name: string, items: []u16)
  // Emit the `writer` operation into the tablegen instruction stream using the builder’s current position.
  emit_writer :: proc()

  // Variable bits within the bucket-key range. For each combination of those variable bits we emit a separate bucket key, so a single entry is reachable via every word that can match its mask. fixed_key must be sanitized via `bits & mask` — entry bits often carry a default value at variable positions (e.g. U=1 in LDR's base 0x05900000), and those defaults must not pre-set bits in the key or we'd skip the zero-side bucket during enumeration.
  enumerate_keys :: proc(bits, mask: u32, key_shift: u32, key_bits: u32, out: ^[dynamic]u16)
  // Flags lit for `rexcode.isa.arm32.tablegen`. Usage: `rexcode_arm32_tablegen.flags_lit(f)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/rexcode/isa/arm32/tablegen/gen.odin#L364)
  flags_lit :: proc(f: lib.Encoding_Flags) -> string
  // Form index slice for `rexcode.isa.arm32.tablegen`. Usage: `rexcode_arm32_tablegen.form_idx_slice(entries)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/rexcode/isa/arm32/tablegen/gen.odin#L321)
  form_idx_slice :: proc(entries: []Entry) -> []u16
  // Entry point for the `rexcode.isa.arm32.tablegen` example. Run the package directly to exercise the sample.
  main :: proc()
  // Mode rank for `rexcode.isa.arm32.tablegen`. When `e.mode == .A32`, returns `0`. [Source](https://github.com/odin-lang/Odin/blob/master/core/rexcode/isa/arm32/tablegen/gen.odin#L131)
  mode_rank :: proc(e: Entry) -> int
