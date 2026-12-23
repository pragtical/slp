use strconv;

// Import `strconv` to use these exported functions.
export namespace strconv {

  // Converts a `types::floating` to a string in base 10 and writes the result
  // to the provided handle. Format parameters are as in `ftosf`.
  export fn fftosf(h: io::handle, n: types::floating, f: ffmt = ffmt::G, prec: (void | uint) = void, flag: fflags = fflags::NONE) (size | io::error);

  // Converts any `types::floating` to a string in base 10. The return value
  // must be freed.
  //
  // A precision of void yields the smallest number of digits that can be parsed
  // into the exact same number. Otherwise, the meaning depends on f:
  // - ffmt::F, ffmt::E: Number of digits after the decimal point.
  // - ffmt::G: Number of significant digits. 0 is equivalent to 1 precision, and
  // trailing zeros are removed.
  export fn ftosf(n: types::floating, f: ffmt = ffmt::G, prec: (void | uint) = void, flag: fflags = fflags::NONE) (str | nomem);

  // Converts a f64 to a string in base 10. The return value is statically
  // allocated and will be overwritten on subsequent calls; see `strings::dup`
  // to duplicate the result. The result is equivalent to `ftosf` with format G
  // and precision void.
  export fn f64tos(n: f64) const str;

  // Converts a f32 to a string in base 10. The return value is statically
  // allocated and will be overwritten on subsequent calls; see `strings::dup`
  // to duplicate the result. The result is equivalent to `ftosf` with format G
  // and precision void.
  export fn f32tos(n: f32) const str;

  // Converts an i64 to a string. The return value is statically allocated and
  // will be overwritten on subsequent calls; see `strings::dup` to duplicate
  // the result.
  export fn i64tos(i: i64, b: base = base::DEC) const str;

  // Converts an i32 to a string. The return value is statically allocated and
  // will be overwritten on subsequent calls; see `strings::dup` to duplicate
  // the result.
  export fn i32tos(i: i32, b: base = base::DEC) const str;

  // Converts an i16 to a string. The return value is statically allocated and
  // will be overwritten on subsequent calls; see `strings::dup` to duplicate
  // the result.
  export fn i16tos(i: i16, b: base = base::DEC) const str;

  // Converts an i8 to a string. The return value is statically allocated and will
  // be overwritten on subsequent calls; see `strings::dup` to duplicate the
  // result.
  export fn i8tos(i: i8, b: base = base::DEC) const str;

  // Converts an int to a string. The return value is statically allocated and
  // will be overwritten on subsequent calls; see `strings::dup` to duplicate
  // the result.
  export fn itos(i: int, b: base = base::DEC) const str;

  // Converts a string to a f64 in `base::DEC` or `base::HEX`. If base is not
  // provided, `base::DEC` is used. If the string is not a syntactically
  // well-formed floating-point number, `invalid` is returned. If the string
  // represents a floating-point number that is larger than the largest finite
  // f64 number, `overflow` is returned. Zero is returned if the string
  // represents a floating-point number that is smaller than the f64 number
  // nearest to zero with respective sign. Recognizes "Infinity", "+Infinity",
  // "-Infinity", and "NaN", case insensitive.
  export fn stof64(s: str, b: base = base::DEC) (f64 | invalid | overflow);

  // Converts a string to a f32 in `base::DEC` or `base::HEX`. If base is not
  // provided, `base::DEC` is used. If the string is not a syntactically
  // well-formed floating-point number, `invalid` is returned. If the string
  // represents a floating-point number that is larger than the largest finite
  // f32 number, `overflow` is returned. Zero is returned if the string
  // represents a floating-point number that is smaller than the f32 number
  // nearest to zero with respective sign. Recognizes "Infinity", "+Infinity",
  // "-Infinity", and "NaN", case insensitive.
  export fn stof32(s: str, b: base = base::DEC) (f32 | invalid | overflow);

  // Converts a string to an i64. Returns `invalid` if the string is empty or
  // contains invalid characters. Returns `overflow` if the number is too large
  // to be represented by an i64.
  export fn stoi64(s: str, base: base = base::DEC) (i64 | invalid | overflow);

  // Converts a string to an i32. Returns `invalid` if the string is empty or
  // contains invalid characters. Returns `overflow` if the number is too large
  // to be represented by an i32.
  export fn stoi32(s: str, base: base = base::DEC) (i32 | invalid | overflow);

  // Converts a string to an i16. Returns `invalid` if the string is empty or
  // contains invalid characters. Returns `overflow` if the number is too large
  // to be represented by an i16.
  export fn stoi16(s: str, base: base = base::DEC) (i16 | invalid | overflow);

  // Converts a string to an i8. Returns `invalid` if the string is empty or
  // contains invalid characters. Returns `overflow` if the number is too large
  // to be represented by an i8.
  export fn stoi8(s: str, base: base = base::DEC) (i8 | invalid | overflow);

  // Converts a string to an int. Returns `invalid` if the string is empty or
  // contains invalid characters. Returns `overflow` if the number is too large
  // to be represented by an int.
  export fn stoi(s: str, base: base = base::DEC) (int | invalid | overflow);

  // Converts a string to a u64. Returns `invalid` if the string is empty or
  // contains invalid characters. Returns `overflow` if the number is too large
  // to be represented by a u64.
  export fn stou64(s: str, base: base = base::DEC) (u64 | invalid | overflow);

  // Converts a string to a u32. Returns `invalid` if the string is empty or
  // contains invalid characters. Returns `overflow` if the number is too large
  // to be represented by a u32.
  export fn stou32(s: str, base: base = base::DEC) (u32 | invalid | overflow);

  // Converts a string to a u16. Returns `invalid` if the string is empty or
  // contains invalid characters. Returns `overflow` if the number is too large
  // to be represented by a u16.
  export fn stou16(s: str, base: base = base::DEC) (u16 | invalid | overflow);

  // Converts a string to a u8. Returns `invalid` if the string is empty or
  // contains invalid characters. Returns `overflow` if the number is too large
  // to be represented by a u8.
  export fn stou8(s: str, base: base = base::DEC) (u8 | invalid | overflow);

  // Converts a string to a uint in the given base. Returns `invalid` if the
  // string is empty or contains invalid characters. Returns `overflow` if the
  // number is too large to be represented by a uint.
  export fn stou(s: str, base: base = base::DEC) (uint | invalid | overflow);

  // Converts a string to a size. Returns `invalid` if the string is empty or
  // contains invalid characters. Returns `overflow` if the number is too large
  // to be represented by a size.
  export fn stoz(s: str, base: base = base::DEC) (size | invalid | overflow);

  // Converts an strconv `error` into a user-friendly string.
  export fn strerror(err: error) str;

  // Converts a u64 to a string. The return value is statically allocated and will
  // be overwritten on subsequent calls; see `strings::dup` to duplicate the
  // result.
  export fn u64tos(u: u64, b: base = base::DEC) const str;

  // Converts a u32 to a string. The return value is statically allocated and will
  // be overwritten on subsequent calls; see `strings::dup` to duplicate the
  // result.
  export fn u32tos(u: u32, b: base = base::DEC) const str;

  // Converts a u16 to a string. The return value is statically allocated and will
  // be overwritten on subsequent calls; see `strings::dup` to duplicate the
  // result.
  export fn u16tos(u: u16, b: base = base::DEC) const str;

  // Converts a u8 to a string. The return value is statically allocated and will
  // be overwritten on subsequent calls; see `strings::dup` to duplicate the
  // result.
  export fn u8tos(u: u8, b: base = base::DEC) const str;

  // Converts a uint to a string. The return value is statically allocated and
  // will be overwritten on subsequent calls; see `strings::dup` to duplicate
  // the result.
  export fn utos(u: uint, b: base = base::DEC) const str;

  // Converts a size to a string. The return value is statically allocated and
  // will be overwritten on subsequent calls; see `strings::dup` to duplicate
  // the result.
  export fn ztos(u: size, b: base = base::DEC) const str;

  // Converts a uintptr to a string. The return value is statically allocated and
  // will be overwritten on subsequent calls; see `strings::dup` to duplicate
  // the result.
  export fn uptrtos(uptr: uintptr, b: base = base::DEC) const str;

}
