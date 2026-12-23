import "core:strconv"

// Use `import "core:strconv"` for strconv support. The module provides `decimal_to_float_bits`, `digit_to_int`, `encode_and_escape_rune` and `fast_float_compute_float`.
package strconv

  // Converts a decimal number to its floating-point representation with the given format and returns the resulting bits
  decimal_to_float_bits :: proc(d: ^decimal.Decimal, info: ^Float_Info) -> (b: u64, overflow: bool)

  // Accepts '0'..='9', otherwise returns ok = false
  digit_to_int :: proc(r: rune) -> (value: int, ok: bool)

  // Encodes a single rune `r` as UTF-8, escaping it if appropriate, and palces the result into `buf`.
  encode_and_escape_rune :: proc(buf: []byte, r: rune, quote_char: byte, options: Rune_Escaping_Options = nil) -> (result: string, ok: bool)

  // Computes the `T` closest to `w * 10^q`, rounding ties to even.
  fast_float_compute_float :: proc($T: typeid, q: int, w: u64) -> u64 where T == f32 || T == f64

  // Converts a decimal floating-point number into a byte buffer with the given format
  format_digits :: proc(buf: []byte, shortest: bool, neg: bool, digs: Decimal_Slice, precision: int, fmt: byte, flags: Float_Flags) -> (res: []byte, ok: bool)

  // Converts a floating-point number to a string with the specified format and precision.
  generic_ftoa :: proc(buf: []byte, val: f64, fmt: byte, precision, bit_size: int, flags: Float_Flags) -> (res: []byte, ok: bool)

  // Converts `mantissa * 2^exp` to the bits of the float type that `info` describes, rounded to nearest, ties to even. `trunc` means that the exact value is a little larger than `mantissa * 2^exp` (nonzero digits were dropped).
  hex_float_bits :: proc(mantissa: u64, exp: int, neg, trunc: bool, info: ^Float_Info) -> (float_bits: u64, ok: bool)

  // Determines whether the given unsigned 64-bit integer is a negative value by interpreting it as a signed integer with the specified bit size.
  is_integer_negative :: proc(x: u64, is_signed: bool, bit_size: int) -> (u: u64, neg: bool)

  // Determines whether the given unsigned 128-bit integer is a negative value by interpreting it as a signed integer with the specified bit size.
  is_integer_negative_128 :: proc(x: u128, is_signed: bool, bit_size: int) -> (u: u128, neg: bool)

  // Parses a boolean value from the input string
  parse_bool :: proc(s: string, n: ^int = nil) -> (result: bool = false, ok: bool)

  // Parses a 128-bit complex number from a string
  parse_complex128 :: proc(str: string, n: ^int = nil) -> (value: complex128, ok: bool)

  // Parses a 32-bit complex number from a string
  parse_complex32 :: proc(str: string, n: ^int = nil) -> (value: complex32, ok: bool)

  // Parses a 64-bit complex number from a string
  parse_complex64 :: proc(str: string, n: ^int = nil) -> (value: complex64, ok: bool)

  // Returns the new position, the mantissa and the number of digits
  parse_digits_with_separators :: proc(s: string, i: int, mantissa: u64) -> (int, u64, int)
  // Consume exponent with separators from the `strconv` input.
  parse_exponent_with_separators :: proc(s: string, i: int, x: int) -> (int, int)

  // Parses a 32-bit floating point number from a string
  parse_f32 :: proc(s: string, n: ^int = nil) -> (value: f32, ok: bool)

  // Parses a 32-bit floating point number from a string and returns the parsed number, the length of the parsed substring, and a boolean indicating whether the parsing was successful
  parse_f32_prefix :: proc(str: string) -> (value: f32, nr: int, ok: bool)

  // Parses a 64-bit floating point number from a string
  parse_f64 :: proc(str: string, n: ^int = nil) -> (value: f64, ok: bool)

  // Parses a 64-bit floating point number from a string and returns the parsed number, the length of the parsed substring, and a boolean indicating whether the parsing was successful
  parse_f64_prefix :: proc(str: string) -> (value: f64, nr: int, ok: bool)

  // Parses directly to `T`, so the result is correctly rounded for both `f32` and `f64`.
  parse_float_prefix_generic :: proc($T: typeid, str: string) -> (value: T, nr: int, ok: bool) where T == f32 || T == f64

  // Parses an integer value from a string in base 10, unless there's a prefix
  parse_i128_maybe_prefixed :: proc(str: string, n: ^int = nil) -> (value: i128, ok: bool)

  // Parses an integer value from a string in the given base, without any prefix
  parse_i128_of_base :: proc(str: string, base: int, n: ^int = nil) -> (value: i128, ok: bool)

  // Parses an integer value from the input string in base 10, unless there's a prefix
  parse_i64_maybe_prefixed :: proc(str: string, n: ^int = nil) -> (value: i64, ok: bool)

  // Parses an integer value from the input string in the given base, without a prefix
  parse_i64_of_base :: proc(str: string, base: int, n: ^int = nil) -> (value: i64, ok: bool)

  // Parses a signed integer value from the input string, using the specified base or inferring the base from a prefix
  parse_int :: proc(s: string, base := 0, n: ^int = nil) -> (value: int, ok: bool)

  // Parses a 128-bit quaternion from a string
  parse_quaternion128 :: proc(str: string, n: ^int = nil) -> (value: quaternion128, ok: bool)

  // Parses a 256-bit quaternion from a string
  parse_quaternion256 :: proc(str: string, n: ^int = nil) -> (value: quaternion256, ok: bool)

  // Parses a 64-bit quaternion from a string
  parse_quaternion64 :: proc(str: string, n: ^int = nil) -> (value: quaternion64, ok: bool)

  // Parses an unsigned integer value from a string in base 10, unless there's a prefix
  parse_u128_maybe_prefixed :: proc(str: string, n: ^int = nil) -> (value: u128, ok: bool)

  // Parses an unsigned integer value from a string in the given base, without any prefix
  parse_u128_of_base :: proc(str: string, base: int, n: ^int = nil) -> (value: u128, ok: bool)

  // Parses an unsigned 64-bit integer value from the input string, using the specified base or inferring the base from a prefix
  parse_u64_maybe_prefixed :: proc(str: string, n: ^int = nil) -> (value: u64, ok: bool)

  // Parses an unsigned 64-bit integer value from the input string without a prefix, using the specified base
  parse_u64_of_base :: proc(str: string, base: int, n: ^int = nil) -> (value: u64, ok: bool)

  // Parses an unsigned integer value from the input string, using the specified base or inferring the base from a prefix
  parse_uint :: proc(s: string, base := 0, n: ^int = nil) -> (value: uint, ok: bool)

  // Writes a quoted string representation of the input string to a given byte slice and returns the result as a string
  quote_weird :: proc(buf: []byte, str: string) -> string

  // Reads the first 19 significant digits of a decimal number again. The scanner uses it only if the number has more than 19 digits, because then the mantissa can overflow.
  read_significant_digits :: proc(s: string, i, end, int_digits, e: int) -> (mantissa: u64, exp: int, trunc: bool)

  // Rounds the given decimal number to its shortest representation, considering the provided floating-point format
  round_shortest :: proc(d: ^decimal.Decimal, mant: u64, exp: int, flt: ^Float_Info)

  // Scans a hexadecimal floating-point number at the start of `s`. `[+-] 0x hexdigits [. hexdigits] [(p|P) [+-] digits]`, or `[+-] 0` if no hex digit follows the `0x` A `_` between digits is skipped
  scan_hex_float :: proc(s: string) -> (mantissa: u64, exp: int, neg, trunc: bool, nr: int, ok: bool)

  // Unquotes a single character from the input string, considering the given quote character
  unquote_char :: proc(str: string, quote: byte) -> (r: rune, multiple_bytes: bool, tail_string: string, err: Unquote_Error)

  // Unquotes an Odin string literal (`"..."`, a raw string in backticks, or either one triple-quoted) or rune literal (`'...'`), as the compiler reads it. Unlike the compiler, which also applies its rules for source files, a raw string keeps its `\r` bytes, and a raw NUL byte or U+FEFF inside the quotes is an ordinary character.
  unquote_string :: proc(lit: string, allocator := context.allocator) -> (res: string, allocated: bool, err: Error)

  // Writes the string representation of an integer to a buffer with specified base, flags, and digit set.
  write_bits :: proc(buf: []byte, x: u64, base: int, is_signed: bool, bit_size: int, digits: string, flags: Int_Flags) -> (result: string, ok: bool)

  // Writes the string representation of a 128-bit integer to a buffer with specified base, flags, and digit set.
  write_bits_128 :: proc(buf: []byte, x: u128, base: int, is_signed: bool, bit_size: int, digits: string, flags: Int_Flags) -> (result: string, ok: bool)

  // Writes a boolean value as a string to the given buffer
  write_bool :: proc(buf: []byte, b: bool) -> (result: string, ok: bool)

  // `ftoa` C name deprecated, use `write_float` instead (same procedure)
  write_float :: proc(buf: []byte, f: f64, fmt: byte, prec, bit_size: int, flags: Float_Flags = { .Plus }) -> (result: string, ok: bool)

  // Writes a signed integer value as a string to the given buffer with the specified base
  write_int :: proc(buf: []byte, i: i64, base: int) -> (result: string, ok: bool)

  // Writes string `str` to byte buffer `buf`, and returns the written bytes as a string.
  write_string :: proc(buf: []byte, str: string) -> (result: string, ok: bool)

  // Writes UTF-16 encoded string `str`, converted to UTF-8 to byte buffer `buf`, and returns the written bytes as a string.
  write_string16_buf :: proc(buf: []byte, str: string16) -> (result: string, ok: bool)

  // Appends UTF-16 encoded string `str`, converted to UTF-8, to the end of `buf`, and returns appended bytes as a string.
  write_string16_dynamic_array :: proc(buf: ^[dynamic]byte, str: string16, loc := #caller_location) -> (result: string, err: runtime.Allocator_Error)

  // Writes an unsigned 128-bit integer to a buffer in the given base
  write_u128 :: proc(buf: []byte, u: u128, base: int) -> (result: string, ok: bool)

  // Writes an unsigned integer value as a string to the given buffer with the specified base
  write_uint :: proc(buf: []byte, u: u64, base: int) -> (result: string, ok: bool)
