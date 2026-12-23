import "core:rexcode/ir/wasm"

// Use `import "core:rexcode/ir/wasm"` for wasm support. The module provides `append_uleb`, `append_uleb_name`, `append_value_type` and `aprint`.
package rexcode_wasm

  // Unsigned LEB128, appended to a [dynamic]u8
  append_uleb :: proc(b: ^[dynamic]u8, value: u64)
  // Append uleb name for `rexcode.ir.wasm`. Usage: `rexcode_wasm.append_uleb_name(b, s)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/rexcode/ir/wasm/leb.odin#L206)
  append_uleb_name :: proc(b: ^[dynamic]u8, s: string)
  // Append value type for `rexcode.ir.wasm`. Usage: `rexcode_wasm.append_value_type(b, t)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/rexcode/ir/wasm/encoding.odin#L247)
  append_value_type :: proc(b: ^[dynamic]u8, t: Value_Type)

  // aprint: caller-allocated string of an operation stream.
  aprint :: proc(ops: []Operation, options: ^Print_Options = nil, allocator := context.allocator) -> string

  // Allocates the result with `allocator` (caller owns it).
  aprint_wat :: proc(m: Module, opts := DEFAULT_WAT_OPTIONS, allocator := context.allocator) -> string
  // Builder make for `rexcode.ir.wasm`. Updates `b.alloc`. The allocator determines the lifetime of the returned storage. [Source](https://github.com/odin-lang/Odin/blob/master/core/rexcode/ir/wasm/builder.odin#L68)
  builder_make :: proc(allocator := context.allocator) -> Builder
  // Count import kind for `rexcode.ir.wasm`. Usage: `rexcode_wasm.count_import_kind(m, k)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/rexcode/ir/wasm/module.odin#L253)
  count_import_kind :: proc(m: Module, k: External_Kind) -> u32

  // Append an operation with the given operands, allocating their backing.
  emit :: proc(b: ^Builder, opcode: Opcode, operands: ..Operand)
  // Emit the `block` operation into the wasm instruction stream using the builder’s current position.
  emit_block :: proc(b: ^Builder, bt: Block_Type = nil)
  // Emit the `br` operation into the wasm instruction stream using the builder’s current position.
  emit_br :: proc(b: ^Builder, depth: u32)
  // Emit the `br_if` operation into the wasm instruction stream using the builder’s current position.
  emit_br_if :: proc(b: ^Builder, depth: u32)

  // br_table: operands are [default, case0, case1, ...], every entry a label depth.
  emit_br_table :: proc(b: ^Builder, targets: []u32, default_depth: u32)
  // Emit the `call` operation into the wasm instruction stream using the builder’s current position.
  emit_call :: proc(b: ^Builder, funcidx: u32)
  // Emit the `call_indirect` operation into the wasm instruction stream using the builder’s current position.
  emit_call_indirect :: proc(b: ^Builder, typeidx: u32, tableidx: u32 = 0)
  // Emit the `else` operation into the wasm instruction stream using the builder’s current position.
  emit_else :: proc(b: ^Builder)
  // Emit the `end` operation into the wasm instruction stream using the builder’s current position.
  emit_end :: proc(b: ^Builder)
  // Emit the `f32` operation into the wasm instruction stream using the builder’s current position.
  emit_f32 :: proc(b: ^Builder, v: f32)
  // Emit the `f64` operation into the wasm instruction stream using the builder’s current position.
  emit_f64 :: proc(b: ^Builder, v: f64)
  // Emit the `global_get` operation into the wasm instruction stream using the builder’s current position.
  emit_global_get :: proc(b: ^Builder, n: u32)
  // Emit the `global_set` operation into the wasm instruction stream using the builder’s current position.
  emit_global_set :: proc(b: ^Builder, n: u32)
  // Emit the `i32` operation into the wasm instruction stream using the builder’s current position.
  emit_i32 :: proc(b: ^Builder, v: i32)
  // Emit the `i64` operation into the wasm instruction stream using the builder’s current position.
  emit_i64 :: proc(b: ^Builder, v: i64)
  // Emit the `if` operation into the wasm instruction stream using the builder’s current position.
  emit_if :: proc(b: ^Builder, bt: Block_Type = nil)
  // Emit the `load` operation into the wasm instruction stream using the builder’s current position.
  emit_load :: proc(b: ^Builder, opcode: Opcode, ma: Memarg)
  // Emit the `local_get` operation into the wasm instruction stream using the builder’s current position.
  emit_local_get :: proc(b: ^Builder, n: u32)
  // Emit the `local_set` operation into the wasm instruction stream using the builder’s current position.
  emit_local_set :: proc(b: ^Builder, n: u32)
  // Emit the `local_tee` operation into the wasm instruction stream using the builder’s current position.
  emit_local_tee :: proc(b: ^Builder, n: u32)
  // Emit the `loop` operation into the wasm instruction stream using the builder’s current position.
  emit_loop :: proc(b: ^Builder, bt: Block_Type = nil)
  // Emit the `none` operation into the wasm instruction stream using the builder’s current position.
  emit_none :: proc(b: ^Builder, opcode: Opcode)
  // Emit the `return` operation into the wasm instruction stream using the builder’s current position.
  emit_return :: proc(b: ^Builder)
  // Emit the `shuffle` operation into the wasm instruction stream using the builder’s current position.
  emit_shuffle :: proc(b: ^Builder, lanes: [16]u8)
  // Emit the `store` operation into the wasm instruction stream using the builder’s current position.
  emit_store :: proc(b: ^Builder, opcode: Opcode, ma: Memarg)
  // Emit the `unreachable` operation into the wasm instruction stream using the builder’s current position.
  emit_unreachable :: proc(b: ^Builder)

  // v128.const / i8x16.shuffle: the 16-byte immediate as two ATTRIBUTE halves.
  emit_v128_const :: proc(b: ^Builder, value: [16]u8)

  // encode: serialize the module `m` into `code`, producing a complete `.wasm` binary. Returns the number of bytes written and whether it fully succeeded. Size `code` with `encode_size(m)` (or any larger buffer).
  encode :: proc(m: Module, code: []u8, relocs: ^[dynamic]Relocation, errors: ^[dynamic]Error) -> (byte_count: u32, ok: bool)

  // encode_ops: the reusable instruction-stream encoder (a WASM `expr`).
  encode_ops :: proc(ops: []Operation, code: []u8, relocs: ^[dynamic]Relocation, errors: ^[dynamic]Error) -> (byte_count: u32, ok: bool)

  // encode_size: the exact byte length `encode(m, ...)` will produce (a dry run, so callers can size the output buffer precisely). Uses the temp allocator.
  encode_size :: proc(m: Module) -> u32
  // Fprint wat for `rexcode.ir.wasm`. Usage: `rexcode_wasm.fprint_wat(w, m, opts)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/rexcode/ir/wasm/print_wat.odin#L70)
  fprint_wat :: proc(w: io.Writer, m: Module, opts := DEFAULT_WAT_OPTIONS)
  // Func type for `rexcode.ir.wasm`. Usage: `rexcode_wasm.func_type(m, index)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/rexcode/ir/wasm/module.odin#L244)
  func_type :: proc(m: Module, index: u32) -> (^Func_Type, bool)
  // Heap type name for `rexcode.ir.wasm`. Usage: `rexcode_wasm.heap_type_name(heap)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/rexcode/ir/wasm/print_wat.odin#L623)
  heap_type_name :: proc(heap: i32) -> string

  // A freshly-made WASM module declares STACK dataflow so the shared verbs and the printer pick the stack-machine path (no SSA results, no value refs).
  make_module :: proc() -> Module
  // Convert mnemonic to string. The allocator determines the lifetime of the returned storage.
  mnemonic_to_string :: proc(op: Opcode, uppercase := false, allocator := context.temp_allocator) -> string
  // Module name for `rexcode.ir.wasm`. When `v.module_name != ""`, returns `v.module_name, true`. [Source](https://github.com/odin-lang/Odin/blob/master/core/rexcode/ir/wasm/module.odin#L265)
  module_name :: proc(m: Module) -> (string, bool)

  // Operation flags derived from the opcode's ENCODING_TABLE form, plus the terminator bit for the ops that end a stack-IR region.
  op_flags_for :: proc(opcode: Opcode) -> Operation_Flags

  // Stable per-operation operand backing.
  opbuf :: proc(b: ^Builder, ops: ..Operand) -> []Operand
  // Consume container from the `rexcode.ir.wasm` input. Check the parse error before using the result. The allocator determines the lifetime of the returned storage.
  parse_container :: proc(data: []u8, m: ^Module, errors: ^[dynamic]Error, allocator: runtime.Allocator) -> (at: u32, err: Reader_Error)

  // print: disassemble `m` into the caller-owned builder `sb`. The canonical ir print verb; `sbprint` / `tprint` below are thin convenience sinks over it.
  print :: proc(m: Module, sb: ^strings.Builder, options: ^Print_Options = nil)
  // Print wat for `rexcode.ir.wasm`. Usage: `rexcode_wasm.print_wat(m, file, opts)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/rexcode/ir/wasm/print_wat.odin#L63)
  print_wat :: proc(m: Module, file: ^os.File, opts := DEFAULT_WAT_OPTIONS)
  // Read heap type from the input. Check `ok` before reading the other returned values.
  read_heap_type :: proc(data: []u8, offset: ^u32) -> (heap: i32, ok: bool)
  // Read value type from the input. Check `ok` before reading the other returned values.
  read_value_type :: proc(data: []u8, offset: ^u32, packed := false) -> (t: Value_Type, ok: bool)
  // Ref shorthand name for `rexcode.ir.wasm`. Usage: `rexcode_wasm.ref_shorthand_name(heap)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/rexcode/ir/wasm/print_wat.odin#L642)
  ref_shorthand_name :: proc(heap: i32) -> string

  // On-wire field width of a relocation, in bytes.
  reloc_field_size :: proc(t: Relocation_Type) -> u8

  // MEMORY_ADDR_* (3,4,5,11,14..17,21,23,25) and the *_OFFSET_* forms (8,9,22) carry a trailing signed-LEB addend; the index-type relocations do not. Types this codec skips must still be listed, so their addend is stepped over.
  reloc_has_addend :: proc(code: u8) -> bool

  // Decode a relocation type byte from a `reloc.*` custom section. `ok` is false for a type this codec does not model (the entry is then skipped).
  reloc_type_from_wire :: proc(code: u8) -> (Relocation_Type, bool)

  // The relocations (if any) that patch fields in the given section.
  relocations_for_section :: proc(groups: []Reloc_Group, id: Section_Id) -> []Relocation

  // sbprint: disassemble a bare operation stream (a WASM `expr`) -- the reusable core that `print` runs per block, and the mirror of the encoder's `encode_ops` / decoder's `decode_ops`.
  sbprint :: proc(sb: ^strings.Builder, ops: []Operation, options: ^Print_Options = nil)
  // Sbprint wat for `rexcode.ir.wasm`. Usage: `rexcode_wasm.sbprint_wat(sb, m, opts)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/rexcode/ir/wasm/print_wat.odin#L90)
  sbprint_wat :: proc(sb: ^strings.Builder, m: Module, opts := DEFAULT_WAT_OPTIONS)

  // Detach the accumulated operations as a block body (and reset for the next).
  take_block :: proc(b: ^Builder, label: Id = ID_NONE) -> Block

  // tprint: temp-allocated string of an operation stream (spot-checks / debugging).
  tprint :: proc(ops: []Operation, options: ^Print_Options = nil) -> string

  // Result lives in the temp allocator.
  tprint_wat :: proc(m: Module, opts := DEFAULT_WAT_OPTIONS) -> string
  // Value type bytes for `rexcode.ir.wasm`. Usage: `rexcode_wasm.value_type_bytes(t)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/rexcode/ir/wasm/encoding.odin#L211)
  value_type_bytes :: proc(t: Value_Type) -> (bytes: [6]u8, n: u32)
  // Value type size for `rexcode.ir.wasm`. Usage: `rexcode_wasm.value_type_size(t)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/rexcode/ir/wasm/encoding.odin#L253)
  value_type_size :: proc(t: Value_Type) -> u32

  // Decode a constant expression at `r.off` (advancing past its `end`) and print its instructions flat, on one line, with their indices as they are in the binary.
  wat_write_const_expr :: proc(sb: ^strings.Builder, r: ^Reader)
  // Wat write data for `rexcode.ir.wasm`. Updates `r.off`. [Source](https://github.com/odin-lang/Odin/blob/master/core/rexcode/ir/wasm/print_wat.odin#L477)
  wat_write_data :: proc(sb: ^strings.Builder, m: Module, unit: string) -> Parse_Error
  // Wat write elements for `rexcode.ir.wasm`. Usage: `rexcode_wasm.wat_write_elements(sb, m, unit)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/rexcode/ir/wasm/print_wat.odin#L420)
  wat_write_elements :: proc(sb: ^strings.Builder, m: Module, unit: string) -> Parse_Error
  // Wat write field type for `rexcode.ir.wasm`. Usage: `rexcode_wasm.wat_write_field_type(sb, f)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/rexcode/ir/wasm/print_wat.odin#L190)
  wat_write_field_type :: proc(sb: ^strings.Builder, f: Field_Type)
  // Wat write function for `rexcode.ir.wasm`. Requires `len(f.blocks) <= 1`. [Source](https://github.com/odin-lang/Odin/blob/master/core/rexcode/ir/wasm/print_wat.odin#L301)
  wat_write_function :: proc(sb: ^strings.Builder, m: Module, func_relocs: []Relocation, f: Function, unit: string)
  // Wat write functype for `rexcode.ir.wasm`. Usage: `rexcode_wasm.wat_write_functype(sb, t)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/rexcode/ir/wasm/print_wat.odin#L200)
  wat_write_functype :: proc(sb: ^strings.Builder, t: Func_Type)
  // Wat write globals for `rexcode.ir.wasm`. Usage: `rexcode_wasm.wat_write_globals(sb, m, unit)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/rexcode/ir/wasm/print_wat.odin#L397)
  wat_write_globals :: proc(sb: ^strings.Builder, m: Module, unit: string)
  // Wat write imports for `rexcode.ir.wasm`. When `!found`, returns `nil`. [Source](https://github.com/odin-lang/Odin/blob/master/core/rexcode/ir/wasm/print_wat.odin#L223)
  wat_write_imports :: proc(sb: ^strings.Builder, m: Module, unit: string) -> Parse_Error
  // Wat write memories for `rexcode.ir.wasm`. Usage: `rexcode_wasm.wat_write_memories(sb, m, unit)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/rexcode/ir/wasm/print_wat.odin#L379)
  wat_write_memories :: proc(sb: ^strings.Builder, m: Module, unit: string)
  // Wat write params results for `rexcode.ir.wasm`. Usage: `rexcode_wasm.wat_write_params_results(sb, t)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/rexcode/ir/wasm/print_wat.odin#L206)
  wat_write_params_results :: proc(sb: ^strings.Builder, t: Func_Type)
  // Wat write quoted string for `rexcode.ir.wasm`. Usage: `rexcode_wasm.wat_write_quoted_string(sb, bytes)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/rexcode/ir/wasm/print_wat.odin#L579)
  wat_write_quoted_string :: proc(sb: ^strings.Builder, bytes: []u8)
  // Wat write sub type for `rexcode.ir.wasm`. Usage: `rexcode_wasm.wat_write_sub_type(sb, t)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/rexcode/ir/wasm/print_wat.odin#L161)
  wat_write_sub_type :: proc(sb: ^strings.Builder, t: Sub_Type)
  // Wat write tables for `rexcode.ir.wasm`. Updates `r.off`. [Source](https://github.com/odin-lang/Odin/blob/master/core/rexcode/ir/wasm/print_wat.odin#L350)
  wat_write_tables :: proc(sb: ^strings.Builder, m: Module, unit: string)
  // Wat write value types for `rexcode.ir.wasm`. Usage: `rexcode_wasm.wat_write_value_types(sb, prefix, types)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/rexcode/ir/wasm/print_wat.odin#L211)
  wat_write_value_types :: proc(sb: ^strings.Builder, prefix: string, types: []Value_Type)
  // Write attribute to the destination.
  write_attribute :: proc(sb: ^strings.Builder, o: ^Operand, opts: ^Print_Options)

  // A blocktype annotation. Returns whether anything was printed; the empty block type (nil) prints nothing (the common `block`/`loop` case).
  write_block_type :: proc(sb: ^strings.Builder, bt: Block_Type) -> (printed: bool)
  // Send data to the destination. Check for a short write or error before discarding the source.
  write_float :: proc(sb: ^strings.Builder, o: ^Operand)
  // Write heap type text to the destination.
  write_heap_type_text :: proc(sb: ^strings.Builder, heap: i32)
  // Write ID or comment to the destination.
  write_id_or_comment :: proc(sb: ^strings.Builder, name: string, index: Id)
  // Write label to the destination.
  write_label :: proc(sb: ^strings.Builder, label_id: u32)
  // Write mnemonic to the destination.
  write_mnemonic :: proc(sb: ^strings.Builder, op: Opcode, uppercase: bool)
  // Write name or ID to the destination.
  write_name_or_id :: proc(sb: ^strings.Builder, name: string, index: Id)

  // One `ir.Operand`, dispatched on its shared kind (then, for ATTRIBUTE, on the WASM `Attr` tag in `aux`). A leading space separates it from the mnemonic / previous operand -- matching the old ISA printer's spacing.
  write_operand :: proc(sb: ^strings.Builder, o: ^Operand, opcode: Opcode, opts: ^Print_Options)
  // Write operation to the destination.
  write_operation :: proc(sb: ^strings.Builder, op: ^Operation, opts: ^Print_Options, module: Maybe(^Module))
  // Write value type to the destination.
  write_value_type :: proc(code: []u8, offset: ^u32, t: Value_Type)
  // Write value type text to the destination.
  write_value_type_text :: proc(sb: ^strings.Builder, t: Value_Type)
