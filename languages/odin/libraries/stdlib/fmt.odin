import "core:fmt"


// Formatted `I/O` with procedures similar to `C`'s printf and `Python`'s format. The format 'verbs' are derived from C's but simpler.
package fmt

  // Creates a formatted string
  aprint :: proc(args: ..any, sep := " ", allocator := context.allocator) -> string

  // Creates a formatted string using a format string and arguments
  aprintf :: proc(fmt: string, args: ..any, allocator := context.allocator, newline := false) -> string

  // Creates a formatted string using a format string and arguments, followed by a newline.
  aprintfln :: proc(fmt: string, args: ..any, allocator := context.allocator) -> string

  // Creates a formatted string with a newline character at the end
  aprintln :: proc(args: ..any, sep := " ", allocator := context.allocator) -> string

  // Runtime assertion with a formatted message
  assertf :: proc(condition: bool, fmt: string, args: ..any, loc := #caller_location)

  // Creates a formatted string using a supplied buffer as the backing array. Writes into the buffer.
  bprint :: proc(buf: []byte, args: ..any, sep := " ") -> string

  // Creates a formatted string using a supplied buffer as the backing array. Writes into the buffer.
  bprintf :: proc(buf: []byte, fmt: string, args: ..any, newline := false) -> string

  // Creates a formatted string using a supplied buffer as the backing array, followed by a newline. Writes into the buffer.
  bprintfln :: proc(buf: []byte, fmt: string, args: ..any) -> string

  // Creates a formatted string using a supplied buffer as the backing array, appends newline. Writes into the buffer.
  bprintln :: proc(buf: []byte, args: ..any, sep := " ") -> string

  // Creates a formatted C string
  caprint :: proc(args: ..any, sep := " ", allocator := context.allocator) -> cstring

  // Creates a formatted C string
  caprintf :: proc(format: string, args: ..any, allocator := context.allocator, newline := false) -> cstring

  // Creates a formatted C string, followed by a newline.
  caprintfln :: proc(format: string, args: ..any, allocator := context.allocator) -> cstring

  // Creates a formatted C string
  ctprint :: proc(args: ..any, sep := " ") -> cstring

  // Creates a formatted C string
  ctprintf :: proc(format: string, args: ..any, newline := false) -> cstring

  // Creates a formatted C string, followed by a newline.
  ctprintfln :: proc(format: string, args: ..any) -> cstring

  // Runtime ensure with a formatted message
  ensuref :: proc(condition: bool, fmt: string, args: ..any, loc := #caller_location)

  // String representation of an enum value.
  enum_value_to_string :: proc(val: any) -> (string, bool)

  // Formats using the default print settings and writes to os.stderr.
  eprint :: proc(args: ..any, sep := " ",  flush := true) -> (bytes_written: int)

  // Formats according to the specified format string and writes to os.stderr.
  eprintf :: proc(fmt: string, args: ..any, flush := true) -> (bytes_written: int)

  // Formats according to the specified format string and writes to os.stderr, followed by a newline.
  eprintfln :: proc(fmt: string, args: ..any, flush := true) -> (bytes_written: int)

  // Formats using the default print settings and writes to os.stderr.
  eprintln :: proc(args: ..any, sep := " ",  flush := true) -> (bytes_written: int)

  // Formats an argument based on its type and the given formatting verb
  fmt_arg :: proc(fi: ^Info, arg: any, verb: rune)

  // Formats an array into a string representation
  fmt_array :: proc(fi: ^Info, data: rawptr, n: int, elem_size: int, elem: ^reflect.Type_Info, verb: rune)

  // Formats a NUL-terminated array into a string representation
  fmt_array_nul_terminated :: proc(fi: ^Info, data: rawptr, max_n: int, elem_size: int, elem: ^reflect.Type_Info, verb: rune)

  // Writes a bad verb error message
  fmt_bad_verb :: proc(fi: ^Info, verb: rune)
  // Format bit field for `fmt`. Updates `fi.indent`. [Source](https://github.com/odin-lang/Odin/blob/master/core/fmt/fmt.odin#L3228)
  fmt_bit_field :: proc(fi: ^Info, v: any, verb: rune, info: runtime.Type_Info_Bit_Field, type_name: string)

  // Formats a bit set and writes it to the provided Info structure
  fmt_bit_set :: proc(fi: ^Info, v: any, name: string = "", verb: rune = 'v')

  // Formats an array-of-integers backed bit_set (e.g. `bit_set[E; [4]u64]`). The bits are stored as a little-endian sequence in memory (bit `b` is bit `b%8` of byte `b/8`), so they can be scanned directly regardless of how many array elements back the set.
  fmt_bit_set_array :: proc(fi: ^Info, v: any, type_info: ^runtime.Type_Info, name: string, verb: rune)

  // Formats a boolean value according to the specified format verb
  fmt_bool :: proc(fi: ^Info, b: bool, verb: rune)

  // Formats a complex number based on the given formatting verb
  fmt_complex :: proc(fi: ^Info, c: complex128, bits: int, verb: rune)

  // Formats a C-style string with a specific format.
  fmt_cstring :: proc(fi: ^Info, s: cstring, verb: rune)

  // Formats a C-style UTF-16 string with a specific format.
  fmt_cstring16 :: proc(fi: ^Info, s: cstring16, verb: rune)

  // Formats an enum value with a specific format.
  fmt_enum :: proc(fi: ^Info, v: any, verb: rune)
  // Format enumerated array for `fmt`. Updates `fi.indent` and `fi.record_level`. [Source](https://github.com/odin-lang/Odin/blob/master/core/fmt/fmt.odin#L3432)
  fmt_enumerated_array :: proc(fi: ^Info, v: any, info: runtime.Type_Info_Enumerated_Array, verb: rune)

  // Formats a floating-point number with a specific format.
  fmt_float :: proc(fi: ^Info, v: f64, bit_size: int, verb: rune)

  // Formats an integer value according to the specified formatting verb.
  fmt_int :: proc(fi: ^Info, u: u64, is_signed: bool, bit_size: int, verb: rune)

  // Formats an int128 value according to the specified formatting verb.
  fmt_int_128 :: proc(fi: ^Info, u: u128, is_signed: bool, bit_size: int, verb: rune)
  // Format map for `fmt`. Updates `fi.indent` and `fi.n`. [Source](https://github.com/odin-lang/Odin/blob/master/core/fmt/fmt.odin#L3485)
  fmt_map :: proc(fi: ^Info, v: any, info: runtime.Type_Info_Map, verb: rune)

  // Formats a matrix as a string
  fmt_matrix :: proc(fi: ^Info, v: any, verb: rune, info: runtime.Type_Info_Matrix)

  // Formats a named type into a string representation
  fmt_named :: proc(fi: ^Info, v: any, verb: rune, info: runtime.Type_Info_Named)

  // Formats a raw pointer with a specific format.
  fmt_pointer :: proc(fi: ^Info, p: rawptr, verb: rune)

  // Formats a quaternion number based on the given formatting verb
  fmt_quaternion :: proc(fi: ^Info, q: quaternion256, bits: int, verb: rune)

  // Hex Values: Formats a rune value according to the specified formatting verb.
  fmt_rune :: proc(fi: ^Info, r: rune, verb: rune)

  // Formats a Structure of Arrays (SoA) pointer with a specific format.
  fmt_soa_pointer :: proc(fi: ^Info, p: runtime.Raw_Soa_Pointer, verb: rune)

  // Formats a string with a specific format.
  fmt_string :: proc(fi: ^Info, s: string, verb: rune)

  // Formats a string UTF-16 with a specific format.
  fmt_string16 :: proc(fi: ^Info, s: string16, verb: rune)

  // Formats a struct for output, handling various struct types (e.g., SOA, raw unions)
  fmt_struct :: proc(fi: ^Info, v: any, the_verb: rune, info: runtime.Type_Info_Struct, type_name: string)

  // Formats a union type into a string representation
  fmt_union :: proc(fi: ^Info, v: any, verb: rune, info: runtime.Type_Info_Union, type_size: int)

  // Formats a value based on its type and formatting verb
  fmt_value :: proc(fi: ^Info, v: any, verb: rune)

  // Formats an array and writes it to the provided Info structure
  fmt_write_array :: proc(fi: ^Info, array_data: rawptr, count: int, elem_size: int, elem_id: typeid, verb: rune)

  // Writes the specified number of indents to the provided Info structure
  fmt_write_indent :: proc(fi: ^Info)

  // Writes padding characters for formatting
  fmt_write_padding :: proc(fi: ^Info, width: int)

  // Formats using the default print settings and writes to ^os.File.
  fprint :: proc(f: ^os.File, args: ..any, sep := " ", flush := true) -> (bytes_written: int)

  // Writes a ^runtime.Type_Info value to a ^os.File.
  fprint_type :: proc(f: ^os.File, info: ^runtime.Type_Info, flush := true) -> (bytes_written: int, err: io.Error)

  // Writes a typeid value to a ^os.File.
  fprint_typeid :: proc(f: ^os.File, id: typeid, flush := true) -> (bytes_written: int, err: io.Error)

  // Formats according to the specified format string and writes to ^os.File.
  fprintf :: proc(f: ^os.File, fmt: string, args: ..any, flush := true, newline := false) -> (bytes_written: int)

  // Formats according to the specified format string and writes to ^os.File, followed by a newline.
  fprintfln :: proc(f: ^os.File, fmt: string, args: ..any, flush := true) -> (bytes_written: int)

  // Formats using the default print settings and writes to ^os.File.
  fprintln :: proc(f: ^os.File, args: ..any, sep := " ", flush := true) -> (bytes_written: int)

  // Retrieves an integer from a list of any type at the specified index
  int_from_arg :: proc(args: []any, arg_index: int) -> (int, int, bool)

  // Runtime panic with a formatted message
  panicf :: proc(fmt: string, args: ..any, loc := #caller_location) -> !

  // Formats using the default print settings and writes to os.stdout.
  print :: proc(args: ..any, sep := " ",  flush := true) -> (bytes_written: int)

  // Formats according to the specified format string and writes to os.stdout.
  printf :: proc(fmt: string, args: ..any, flush := true) -> (bytes_written: int)

  // Formats according to the specified format string and writes to os.stdout, followed by a newline.
  printfln :: proc(fmt: string, args: ..any, flush := true) -> (bytes_written: int)

  // Formats using the default print settings and writes to os.stdout.
  println :: proc(args: ..any, sep := " ",  flush := true) -> (bytes_written: int)

  // Registers a user-defined formatter for a specific typeid
  register_user_formatter :: proc(id: typeid, formatter: User_Formatter) -> Register_User_Formatter_Error

  // Formats using the default print settings and writes to the given strings.Builder
  sbprint :: proc(buf: ^strings.Builder, args: ..any, sep := " ") -> string

  // Formats and writes to a strings.Builder buffer according to the specified format string
  sbprintf :: proc(buf: ^strings.Builder, fmt: string, args: ..any, newline := false) -> string

  // Formats and writes to a strings.Builder buffer according to the specified format string, followed by a newline.
  sbprintfln :: proc(buf: ^strings.Builder, format: string, args: ..any) -> string

  // Formats and writes to a strings.Builder buffer using the default print settings
  sbprintln :: proc(buf: ^strings.Builder, args: ..any, sep := " ") -> string

  // Sets user-defined formatters for custom print formatting of specific types
  set_user_formatters :: proc(m: ^map[typeid]User_Formatter)

  // Converts a stored enum value to a string representation
  stored_enum_value_to_string :: proc(enum_type: ^runtime.Type_Info, ev: runtime.Type_Info_Enum_Value, offset: int = 0) -> (string, bool)

  // Returns the enum value of a string representation.
  string_to_enum_value :: proc($T: typeid, s: string) -> (T, bool)

  // Creates a formatted string
  tprint :: proc(args: ..any, sep := " ") -> string

  // Creates a formatted string using a format string and arguments
  tprintf :: proc(fmt: string, args: ..any, newline := false) -> string

  // Creates a formatted string using a format string and arguments, followed by a newline.
  tprintfln :: proc(fmt: string, args: ..any) -> string

  // Creates a formatted string with a newline character at the end
  tprintln :: proc(args: ..any, sep := " ") -> string

  // Formats and writes to an io.Writer using the default print settings
  wprint :: proc(w: io.Writer, args: ..any, sep := " ", flush := true) -> (bytes_written: int)

  // Writes a ^runtime.Type_Info value to an io.Writer
  wprint_type :: proc(w: io.Writer, info: ^runtime.Type_Info, flush := true) -> (bytes_written: int, err: io.Error)

  // Writes a typeid value to an io.Writer
  wprint_typeid :: proc(w: io.Writer, id: typeid, flush := true) -> (bytes_written: int, err: io.Error)

  // Formats and writes to an io.Writer according to the specified format string
  wprintf :: proc(w: io.Writer, fmt: string, args: ..any, flush := true, newline := false) -> (bytes_written: int)

  // Formats and writes to an io.Writer according to the specified format string, followed by a newline.
  wprintfln :: proc(w: io.Writer, format: string, args: ..any, flush := true) -> (bytes_written: int)

  // Formats and writes to an io.Writer using the default print settings with a newline character at the end
  wprintln :: proc(w: io.Writer, args: ..any, sep := " ", flush := true) -> (bytes_written: int)
