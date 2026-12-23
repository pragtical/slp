// `strconv` provides functions for converting strings to numbers and numbers to strings.
module strconv

  // char constants
  pub const c_dpoint
  // C minus constant used by `strconv`. Refer to the named constant so the value follows the selected target.
  pub const c_minus
  // C nine constant used by `strconv`. Refer to the named constant so the value follows the selected target.
  pub const c_nine
  // C plus constant used by `strconv`. Refer to the named constant so the value follows the selected target.
  pub const c_plus
  // C ten in `strconv`, defined as `u32(10)`.
  pub const c_ten
  // C zero constant used by `strconv`. Refer to the named constant so the value follows the selected target.
  pub const c_zero

  // f64 constants
  pub const digits
  // Double minus infinity in `strconv`, defined as `u64(0xFFF0000000000000)`.
  pub const double_minus_infinity
  // Double minus zero in `strconv`, defined as `u64(0x8000000000000000)`.
  pub const double_minus_zero
  // Double plus infinity in `strconv`, defined as `u64(0x7FF0000000000000)`.
  pub const double_plus_infinity
  // Double plus zero in `strconv`, defined as `u64(0x0000000000000000)`.
  pub const double_plus_zero
  // Single minus infinity in `strconv`, defined as `u32(0xFF80_0000)`.
  pub const single_minus_infinity
  // Single minus zero in `strconv`, defined as `u32(0x8000_0000)`.
  pub const single_minus_zero
  // Single plus infinity in `strconv`, defined as `u32(0x7F80_0000)`.
  pub const single_plus_infinity

  // f32 constants
  pub const single_plus_zero

  // Align_text is used to describe the different ways to align a text - left, right and center
  pub enum Align_text

  // get_string_32 formats d in scientific notation.
  // max 46 char
  // -3.40282346638528859811704183484516925440e+38
  pub fn (s Dec32) get_string_32(neg bool, i_n_digit int, i_pad_digit int) string

  // add_thousands_sep inserts `sep` as a thousands separator into the
  // integer part of the numeric string `s`. An optional leading sign (`-` or `+`)
  // is preserved, and fractional digits are kept unchanged except that their
  // decimal separator is replaced by `sep.decimal` when `sep` is a `Separator`.
  // A string `sep` uses that string for the integer separator and keeps `.` as
  // the decimal separator.
  //
  // Because it operates on an already-formatted string, it composes with any
  // number-to-string conversion: `int`/`i64`/`u64.str()`, `f64.str()`,
  // `strconv.ftoa_*`, `math.big.Integer.str()`, etc.
  //
  // This function does not do full locale-aware formatting: it groups only the
  // digits before the input decimal point and does not parse or round the value.
  //
  // Example:
  // ```v
  // assert strconv.add_thousands_sep('1234567', strconv.Separator{}) == '1 234 567'
  // assert strconv.add_thousands_sep('-1234567.89', strconv.Separator{
  // 	integer: ','
  // 	decimal: ','
  // }) == '-1,234,567,89'
  // ```
  pub fn add_thousands_sep(s string, sep SeparatorOptions) string

  // append_quote appends the result of quote(s) to dst.
  pub fn append_quote(mut dst []u8, s string)

  // append_quote_rune appends the result of quote_rune(r) to dst.
  pub fn append_quote_rune(mut dst []u8, r rune)

  // append_quote_rune_to_ascii appends the result of quote_rune_to_ascii(r) to dst.
  pub fn append_quote_rune_to_ascii(mut dst []u8, r rune)

  // append_quote_rune_to_graphic appends the result of quote_rune_to_graphic(r)
  // to dst.
  pub fn append_quote_rune_to_graphic(mut dst []u8, r rune)

  // append_quote_to_ascii appends the result of quote_to_ascii(s) to dst.
  pub fn append_quote_to_ascii(mut dst []u8, s string)

  // append_quote_to_graphic appends the result of quote_to_graphic(s) to dst.
  pub fn append_quote_to_graphic(mut dst []u8, s string)

  // atof64 parses a decimal string into an f64, including case-insensitive NaN
  // and signed Inf or Infinity. Underscores may separate digits. Whitespace,
  // missing mantissa or exponent digits, and other invalid syntax return errors.
  // A number whose magnitude is too large for an f64 returns a `value out of range`
  // error. Set allow_overflow to get +inf or -inf for such a number instead.
  // A number too small for an f64 is not an error: it rounds to a subnormal value
  // or to a signed zero.
  // Conversion retains up to 18 significant decimal digits and rounds binary ties to even.
  // Set allow_extra_chars to accept trailing characters after a decimal number.
  pub fn atof64(s string, param AtoF64Param) !f64

  // atof_quick return a f64 number from a string in a quick way
  pub fn atof_quick(s string) f64

  // atoi parses a decimal string into an int, rejecting values outside the i32 range.
  // It follows V scanner as much as observed.
  pub fn atoi(s string) !int

  // atoi16 is equivalent to atoi(s), converted to type i16.
  // returns an i16 [-32678 .. 32767] or an error.
  pub fn atoi16(s string) !i16

  // atoi32 is equivalent to atoi(s), converted to type i32.
  // returns an i32 [-2147483648 .. 2147483647] or an error.
  pub fn atoi32(s string) !i32

  // atoi64 converts radix 10 string to i64 type.
  // returns an i64 [-9223372036854775808 .. 9223372036854775807] or an error.
  pub fn atoi64(s string) !i64

  // atoi8 is equivalent to atoi(s), converted to type i8.
  // returns an i8 [-128 .. 127] or an error.
  pub fn atoi8(s string) !i8

  // atou is equivalent to parse_uint(s, 10, 0), converted to type u32.
  pub fn atou(s string) !u32

  // atou16 is equivalent to parse_uint(s, 10, 0), converted to type u16.
  // It returns u16 in range [0..65535] or an Error.
  pub fn atou16(s string) !u16

  // atou32 is identical to atou. Here to provide a symmetrical API with atoi/atoi32
  // It returns u32 in range [0..4294967295] or an Error.
  pub fn atou32(s string) !u32

  // atou64 is equivalent to parse_uint(s, 10, 0), converted to type u64.
  // It returns u64 in range [0..18446744073709551615] or an Error.
  pub fn atou64(s string) !u64

  // atou8 is equivalent to parse_uint(s, 10, 0), converted to type u8.
  // It returns u8 in range [0..255] or an Error.
  pub fn atou8(s string) !u8
  // Byte to lower using the `strconv` API. Import `strconv` and call `strconv.byte_to_lower`.
  pub fn byte_to_lower(c u8) u8

  // can_backquote reports whether s can be written unchanged as a Go raw string
  // literal, between backquotes: it holds no control character other than tab,
  // no backquote, no DEL, no invalid UTF-8 and no byte order mark.
  pub fn can_backquote(s string) bool

  // common_parse_int parses a signed integer, optionally stopping at invalid digits.
  // It borrows the input string and reports syntax or range errors when requested.
  pub fn common_parse_int(_s string, base int, _bit_size int, error_on_non_digit bool, error_on_high_digit bool) !i64

  // common_parse_uint is called by parse_uint and allows the parsing
  // to stop on non or invalid digit characters and return with an error
  pub fn common_parse_uint(s string, _base int, _bit_size int, error_on_non_digit bool, error_on_high_digit bool) !u64

  // common_parse_uint2 returns the parsed value as its first result.
  // Its second result is 0 on success, positive for syntax errors (including a
  // non-parseable character's index + 1), -2 for a wrong bit size, or -3 for overflow.
  pub fn common_parse_uint2(s string, _base int, _bit_size int) (u64, int)

  // dec_digits return the number of decimal digit of an u64
  pub fn dec_digits(n u64) int

  // f32_to_str returns a `string` in scientific notation with max `n_digit` after the dot.
  // The digits are the ones of the shortest decimal number that converts back to `f`, rounded half
  // up when there are more than `n_digit` of them after the dot. A subnormal `f` is rounded from its
  // exact value instead, because its shortest digits are too few to be rounded again.
  pub fn f32_to_str(f f32, n_digit int) string
  // f32_to_str_l returns `f` as a `string` in decimal notation with a maximum of 8 digits after the dot.
  // Example: assert strconv.f32_to_str_l(0.1234567891) == '0.12345679'
  // Example: assert strconv.f32_to_str_l(34.1234567891) == '34.123455'
  pub fn f32_to_str_l(f f32) string

  // f32_to_str_l_with_dot returns `f` as a `string` in decimal notation with a maximum of 8 digits after the dot.
  // If the decimal digits after the dot are zero, a '.0' is appended for clarity.
  //
  // Example: assert strconv.f32_to_str_l_with_dot(34.2) == '34.2'
  pub fn f32_to_str_l_with_dot(f f32) string

  // f32_to_str_pad returns `f` as a `string` in scientific notation with `n_digit` digits after the dot.
  // The digits are the ones of the shortest decimal number that converts back to `f`: they are
  // rounded half up when there are more than `n_digit` of them after the dot, and zeros are appended
  // when there are fewer. The result is thus not always the correctly rounded exact value of `f`,
  // that C's `printf("%.*e")` prints: `f32_to_str_pad(0.1, 10)` is `1.0000000000e-01`
  // (and not `1.0000000149e-01`), and `f32_to_str_pad(9.95, 1)` is `1.0e+01` (and not `9.9e+00`).
  // A subnormal `f` is the exception: its shortest digits are too few even for a small `n_digit`
  // (`1e-45` for the smallest one, `1.401298464...e-45`), so its exact value is rounded instead.
  // Example: assert strconv.f32_to_str_pad(1234.5, 2) == '1.23e+03'
  // Example: assert strconv.f32_to_str_pad(1.5, 4) == '1.5000e+00'
  pub fn f32_to_str_pad(f f32, n_digit int) string

  // f64_to_str returns `f` as a `string` in scientific notation with max `n_digit` digits after the dot.
  // The digits are the ones of the shortest decimal number that converts back to `f`, rounded half
  // up when there are more than `n_digit` of them after the dot. A subnormal `f` is rounded from its
  // exact value instead, because its shortest digits are too few to be rounded again.
  pub fn f64_to_str(f f64, n_digit int) string

  // f64_to_str_l returns `f` as a `string` in decimal notation with a maximum of 18 digits after the dot.
  //
  // Example: assert strconv.f64_to_str_l(123.1234567891011121) == '123.12345678910111'
  pub fn f64_to_str_l(f f64) string

  // f64_to_str_l_with_dot returns `f` as a `string` in decimal notation with a maximum of 18 digits after the dot.
  // If the decimal digits after the dot are zero, a '.0' is appended for clarity.
  //
  // Example: assert strconv.f64_to_str_l_with_dot(34.7) == '34.7'
  pub fn f64_to_str_l_with_dot(f f64) string

  // f64_to_str_lnd1 formats the exact f64 value with dec_digit fractional digits, rounding half up.
  pub fn f64_to_str_lnd1(f f64, dec_digit int) string

  // f64_to_str_pad returns `f` as a `string` in scientific notation with `n_digit` digits after the dot.
  // The digits are the ones of the shortest decimal number that converts back to `f`: they are
  // rounded half up when there are more than `n_digit` of them after the dot, and zeros are appended
  // when there are fewer. The result is thus not always the correctly rounded exact value of `f`,
  // that C's `printf("%.*e")` prints: `f64_to_str_pad(0.1, 20)` is `1.00000000000000000000e-01`
  // (and not `1.00000000000000005551e-01`), and `f64_to_str_pad(9.95, 1)` is `1.0e+01`
  // (and not `9.9e+00`).
  // A subnormal `f` is the exception: its shortest digits are too few even for a small `n_digit`
  // (`5e-324` for the smallest one, `4.940656458...e-324`), so its exact value is rounded instead.
  // Example: assert strconv.f64_to_str_pad(1234.5678, 2) == '1.23e+03'
  // Example: assert strconv.f64_to_str_pad(1.5, 4) == '1.5000e+00'
  pub fn f64_to_str_pad(f f64, n_digit int) string

  // max int64 9223372036854775807
  pub fn format_dec_old(d u64, p BF_param) string

  // format_dec_sb formats an u64 using a `strings.Builder`.
  pub fn format_dec_sb(d u64, p BF_param, mut res strings.Builder)

  // format_es formats the exact f64 value in scientific notation according to p, rounding half up.
  pub fn format_es(f f64, p BF_param) string

  // format_fl formats the exact f64 value in fixed notation according to p, rounding half up.
  pub fn format_fl(f f64, p BF_param) string

  // strings.Builder version of format_fl
  pub fn format_fl_old(f f64, p BF_param) string

  // format_fl_sb appends the same fixed notation as format_fl to sb.
  // Finite values use stack storage for their exact digits, without temporary heap allocations.
  // BF_param.positive supplies the output sign.
  pub fn format_fl_sb(f f64, p BF_param, mut sb strings.Builder)

  // format_int returns the string representation of the number n in base `radix`
  // Digits with values >= 10 use the lowercase Latin letters a-z.
  pub fn format_int(n i64, radix int) string

  // format_str returns the `s` formatted, according to the options set in `p`.
  pub fn format_str(s string, p BF_param) string

  // format_str_sb is a `strings.Builder` version of `format_str`.
  pub fn format_str_sb(s string, p BF_param, mut sb strings.Builder)

  // format_thousands returns the base-10 representation of `number`, inserting
  // a thousands separator every three digits. With a `Separator`, its `integer`
  // and `decimal` fields configure the output; a string uses that string for
  // grouping and `.` as the decimal separator. `T` must be one of the types in
  // `Numeric`; the compiler rejects any other type at the call site, including
  // aliases such as `type MyInt = int`, which must be cast to their base type.
  //
  // Example:
  // ```v
  // assert strconv.format_thousands(1234567, strconv.Separator{}) == '1 234 567'
  // assert strconv.format_thousands(-1234567, strconv.Separator{ integer: ',' }) == '-1,234,567'
  // assert strconv.format_thousands(1234567.89, strconv.Separator{
  // 	integer: '.'
  // 	decimal: ','
  // }) == '1.234.567,89'
  // ```
  pub fn format_thousands(number T, sep SeparatorOptions) string

  // format_uint returns the string representation of the number n in base `radix`
  // for digit values > 10, this function uses the small latin leters a-z.
  pub fn format_uint(n u64, radix int) string

  // ftoa_32 returns a `string` in scientific notation with max 8 digits after the dot.
  // Example: assert strconv.ftoa_32(34.1234567) == '3.4123455e+01'
  pub fn ftoa_32(f f32) string

  // ftoa_64 returns a string in scientific notation with max 17 digits after the dot.
  // Example: assert strconv.ftoa_64(123.1234567891011121) == '1.2312345678910111e+02'
  pub fn ftoa_64(f f64) string

  // ftoa_long_32 returns `f` as a `string` in decimal notation with a maximum of 8 digits after the dot.
  // Example: assert strconv.ftoa_long_32(0.1234567901) == '0.12345679'
  pub fn ftoa_long_32(f f32) string

  // ftoa_long_64 returns `f` as a `string` in decimal notation with a maximum of 17 digits after the dot.
  // Example: assert strconv.f64_to_str_l(123.1234567891011121) == '123.12345678910111'
  pub fn ftoa_long_64(f f64) string

  // fxx_to_str_l_parse returns a `string` in decimal notation converted from a
  // floating-point `string` in scientific notation.
  // The special values `inf`, `+inf`, `-inf`, and `nan` are returned unchanged.
  //
  // Example: assert strconv.fxx_to_str_l_parse('34.22e+00') == '34.22'
  pub fn fxx_to_str_l_parse(s string) string

  // fxx_to_str_l_parse_with_dot returns a `string` in decimal notation converted from a
  // floating-point `string` in scientific notation.
  // The special values `inf`, `+inf`, `-inf`, and `nan` are returned unchanged.
  // If the decimal digits after the dot are zero, a '.0' is appended for clarity.
  //
  // Example: assert strconv.fxx_to_str_l_parse_with_dot ('34.e+01') == '340.0'
  pub fn fxx_to_str_l_parse_with_dot(s string) string

  // is_graphic reports whether r is defined as graphic by Unicode: letters,
  // marks, numbers, punctuation, symbols and spaces, from categories L, M, N, P,
  // S and Zs. It differs from is_print only in also accepting the Zs spaces
  // other than U+0020, such as U+00A0 and U+3000.
  pub fn is_graphic(r rune) bool

  // is_print reports whether r is defined as printable by Go, meaning it is in
  // category L, M, N, P, S or the ASCII space.
  pub fn is_print(r rune) bool

  // parse_bool converts these boolean literals:
  // "1", "t", "T", "TRUE", "true", "True" -> true and
  // "0", "f", "F", "FALSE", "false", "False" -> false.
  // Anything else is an error (unlike string.bool(), which defaults to false).
  // It is the V-idiomatic equivalent of Go's strconv.ParseBool.
  pub fn parse_bool(s string) !bool

  // parse_int interprets a string s in the given base (0, 2 to 36) and
  // bit size (0 to 64) and returns the corresponding value i.
  //
  // If the base argument is 0, the true base is implied by the string's
  // prefix: 2 for "0b", 8 for "0" or "0o", 16 for "0x", and 10 otherwise.
  // Also, for argument base 0 only, underscore characters are permitted
  // as defined by the Go syntax for integer literals.
  //
  // The bitSize argument specifies the integer type
  // that the result must fit into. Bit sizes 0, 8, 16, 32, and 64
  // correspond to int, int8, int16, int32, and int64.
  // If bitSize is below 0 or above 64, an error is returned.
  pub fn parse_int(_s string, base int, _bit_size int) !i64

  // parse_uint is like parse_int but for unsigned numbers.
  pub fn parse_uint(s string, _base int, _bit_size int) !u64

  // quote returns a double-quoted Go string literal representing s, using Go
  // escape sequences for control characters and the runes is_print rejects.
  // Note that `$` is not escaped, so the result is not always a valid V literal.
  pub fn quote(s string) string

  // quote_rune returns a single-quoted Go rune literal representing r. An
  // invalid code point is quoted as U+FFFD.
  pub fn quote_rune(r rune) string

  // quote_rune_to_ascii returns a single-quoted Go rune literal representing r,
  // escaping it if it is not ASCII.
  pub fn quote_rune_to_ascii(r rune) string

  // quote_rune_to_graphic returns a single-quoted Go rune literal representing
  // r, escaping it if is_graphic rejects it.
  pub fn quote_rune_to_graphic(r rune) string

  // quote_to_ascii returns a double-quoted Go string literal representing s,
  // with every non-ASCII character escaped.
  pub fn quote_to_ascii(s string) string

  // quote_to_graphic returns a double-quoted Go string literal representing s,
  // escaping only the characters is_graphic rejects.
  pub fn quote_to_graphic(s string) string

  // quoted_prefix returns the quoted literal at the start of s, verbatim and
  // including its quotes. It fails when s does not begin with a valid literal.
  pub fn quoted_prefix(s string) !string

  // remove_tail_zeros strips trailing zeros from `s` and return the resulting `string`.
  pub fn remove_tail_zeros(s string) string

  // unquote returns the string value that s quotes. s may be a Go-syntax
  // single-quoted, double-quoted or backquoted literal; a single-quoted literal
  // yields the one character it holds.
  pub fn unquote(s string) !string

  // unquote_char decodes the leading character of s, which must be a valid
  // literal body for the given quote byte, and returns the rest of s unchanged.
  // It fails when s does not begin with a decodable character.
  //
  // quote is the quote byte of the literal s comes from. With `'` it accepts the
  // escape `\'` and rejects an unescaped `'`, with `"` likewise for `"`, and with
  // any other byte, such as 0, it accepts neither escape and both quotes as is.
  pub fn unquote_char(s string, quote u8) !UnquoteCharResult

  // v_printf prints a sprintf-like formatted `string` to the terminal.
  // The format string `str` can be constructed at runtime.
  // Note, that this function is unsafe.
  // In most cases, you are better off using V's string interpolation,
  // when your format string is known at compile time.
  pub fn v_printf(str string, pt ...voidptr)

  // v_sprintf returns a sprintf-like formatted `string`.
  // The format string `str` can be constructed at runtime.
  // Note, that this function is unsafe.
  // In most cases, you are better off using V's string interpolation,
  // when your format string is known at compile time.
  // Small integer and `f32` arguments follow C-style default promotions.
  // Example:
  // ```v
  // x := 3.141516
  // assert unsafe{strconv.v_sprintf('aaa %G', x)} == 'aaa 3.141516'
  // ```
  pub fn v_sprintf(str string, pt ...voidptr) string

  // write_dec writes the decimal representation of `n` into `buf`.
  // It returns the number of bytes written, or `-1` if `buf` is too small.
  pub fn write_dec(n i64, mut buf []u8) int

  // write_dec_u writes the decimal representation of `n` into `buf`.
  // It returns the number of bytes written, or `-1` if `buf` is too small.
  pub fn write_dec_u(n u64, mut buf []u8) int
  // Represents ato f64 param in `strconv`. Pass to `strconv.atof64()`.
  pub struct AtoF64Param {
  pub:

    // allow extra characters after number
    allow_extra_chars bool

    // allow numbers too large for an f64, returning +inf or -inf for them
    allow_overflow bool
  }

  // BF_param is used for describing the formatting options for a single interpolated value
  pub struct BF_param {
  pub:

    // alignment of the string
    align Align_text

    // default len for whole the number or string
    len0 int

    // number of decimal digits, if needed
    len1 int

    // padding char
    pad_ch u8

    // mandatory: the sign of the number passed
    positive bool

    // remove the tail zeros from floats
    rm_tail_zero bool

    // flag for print sign as prefix in padding
    sign_flag bool
  }

  // The structure is filled by parser, then given to converter.
  pub struct PrepNumber {
  pub:

    // power of 10 exponent
    exponent int

    // integer mantissa
    mantissa u64

    // 0 if positive number, 1 if negative
    negative bool
  }

  // Separator configures the separators used by numeric formatting functions.
  // `integer` is inserted every three digits in the integer part, while `decimal`
  // replaces the decimal point before the fractional part. An empty `decimal`
  // keeps the default `.` decimal point.
  pub struct Separator {
  pub:

    // decimal separates the integer and fractional parts.
    decimal string

    // integer is inserted every three digits in the integer part.
    integer string
  }

  // UnquoteCharResult is the result of unquote_char: the rune that was decoded,
  // whether it was written as a multi-byte sequence, and whatever followed it.
  pub struct UnquoteCharResult {
  pub:
    // Flag indicating multibyte for `UnquoteCharResult`. Returned by `strconv.unquote_char()`.
    multibyte bool
    // Tail of `UnquoteCharResult`. Returned by `strconv.unquote_char()`.
    tail string
    // Value stored in this `UnquoteCharResult` entry, represented by `rune`. Returned by `strconv.unquote_char()`.
    value rune
  }
  // Options for separator in `strconv`. Pass to `strconv.add_thousands_sep()` and `strconv.format_thousands()`.
  pub type SeparatorOptions
