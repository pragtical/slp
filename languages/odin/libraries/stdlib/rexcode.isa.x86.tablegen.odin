import "core:rexcode/isa/x86/tablegen"

// Use `import "core:rexcode/isa/x86/tablegen"` for tablegen support. The module provides `drop_aliased`, `emit_decode_tables`, `emit_encode_tables` and `emit_file`.
package rexcode_x86_tablegen

  // Several mnemonics can name ONE encoding (SHL and SAL are both /4 in the shift group; JE and JZ are both 0x74). The decoder reads bytes, so it cannot tell them apart and must simply print one name -- which means the choice has to be declared, or it falls out of wherever the entry lands in the sort below.
  drop_aliased :: proc(entries: ^[dynamic]Collected_Entry)
  // Emit the `decode_tables` operation into the tablegen instruction stream using the builder’s current position.
  emit_decode_tables :: proc() -> (n_legacy, n_vex, n_evex: int)
  // Emit the `encode_tables` operation into the tablegen instruction stream using the builder’s current position.
  emit_encode_tables :: proc()
  // Emit the `file` operation into the tablegen instruction stream using the builder’s current position.
  emit_file :: proc(path: string, sb: ^strings.Builder)
  // Emit the `loader` operation into the tablegen instruction stream using the builder’s current position.
  emit_loader :: proc()
  // Emit the `writer` operation into the tablegen instruction stream using the builder’s current position.
  emit_writer :: proc()
  // Entry less for `rexcode.isa.x86.tablegen`. When `a.esc != b.esc`, returns `int(a.esc) < int(b.esc)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/rexcode/isa/x86/tablegen/gen.odin#L363)
  entry_less :: proc(a, b: Collected_Entry) -> bool
  // Find run for `rexcode.isa.x86.tablegen`. Usage: `rexcode_x86_tablegen.find_run(entries, esc, prefix, opcode)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/rexcode/isa/x86/tablegen/gen.odin#L395)
  find_run :: proc(entries: []Collected_Entry, esc: lib.Escape, prefix, opcode: u8) -> (start, count: int)
  // Gen entries for `rexcode.isa.x86.tablegen`. Usage: `rexcode_x86_tablegen.gen_entries(sb, name, typ, entries, is_vex)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/rexcode/isa/x86/tablegen/gen.odin#L370)
  gen_entries :: proc(sb: ^strings.Builder, name, typ: string, entries: []Collected_Entry, is_vex: bool)
  // Gen legacy index for `rexcode.isa.x86.tablegen`. Usage: `rexcode_x86_tablegen.gen_legacy_index(sb, entries)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/rexcode/isa/x86/tablegen/gen.odin#L418)
  gen_legacy_index :: proc(sb: ^strings.Builder, entries: []Collected_Entry)
  // Gen modrm for `rexcode.isa.x86.tablegen`. Usage: `rexcode_x86_tablegen.gen_modrm(sb)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/rexcode/isa/x86/tablegen/gen.odin#L478)
  gen_modrm :: proc(sb: ^strings.Builder)
  // Gen sib for `rexcode.isa.x86.tablegen`. Usage: `rexcode_x86_tablegen.gen_sib(sb)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/rexcode/isa/x86/tablegen/gen.odin#L498)
  gen_sib :: proc(sb: ^strings.Builder)
  // Gen vex index for `rexcode.isa.x86.tablegen`. Usage: `rexcode_x86_tablegen.gen_vex_index(sb, entries, kind)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/rexcode/isa/x86/tablegen/gen.odin#L443)
  gen_vex_index :: proc(sb: ^strings.Builder, entries: []Collected_Entry, kind: string)
  // Entry point for the `rexcode.isa.x86.tablegen` example. Run the package directly to exercise the sample.
  main :: proc()
  // Prefix name for `rexcode.isa.x86.tablegen`. Usage: `rexcode_x86_tablegen.prefix_name(p)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/rexcode/isa/x86/tablegen/gen.odin#L408)
  prefix_name :: proc(p: int) -> string
  // Print enum buffered for `rexcode.isa.x86.tablegen`. Usage: `rexcode_x86_tablegen.print_enum_buffered(sb, x, max_name, comma)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/rexcode/isa/x86/tablegen/gen.odin#L517)
  print_enum_buffered :: proc(sb: ^strings.Builder, x: $T, max_name: int, comma: bool)
  // Total forms for `rexcode.isa.x86.tablegen`. [Source](https://github.com/odin-lang/Odin/blob/master/core/rexcode/isa/x86/tablegen/gen.odin#L86)
  total_forms :: proc() -> (n: int)
  // Write clobber to the destination.
  write_clobber :: proc(sb: ^strings.Builder, c: lib.Clobber, max_name: int)
  // Write encoding to the destination.
  write_encoding :: proc(sb: ^strings.Builder, e: lib.Encoding, max_name: int)

  // Complete Encoding_Flags emitter -- every field, so ENCODE_FORMS round-trips the SoT exactly (mode_32_only is read by the encoder).
  write_flags :: proc(sb: ^strings.Builder, enc: union{lib.Encoding, Collected_Entry}, flags: lib.Encoding_Flags)
