use sort::cmp;

// Import `sort::cmp` to use these exported functions.
export namespace cmp {

  // `sort::cmpfunc` for use with int.
  export fn ints(a: const *opaque, b: const *opaque) int;

  // `sort::cmpfunc` for use with uint.
  export fn uints(a: const *opaque, b: const *opaque) int;

  // `sort::cmpfunc` for use with i8.
  export fn i8s(a: const *opaque, b: const *opaque) int;

  // `sort::cmpfunc` for use with u8.
  export fn u8s(a: const *opaque, b: const *opaque) int;

  // `sort::cmpfunc` for use with i16.
  export fn i16s(a: const *opaque, b: const *opaque) int;

  // `sort::cmpfunc` for use with u16.
  export fn u16s(a: const *opaque, b: const *opaque) int;

  // `sort::cmpfunc` for use with i32.
  export fn i32s(a: const *opaque, b: const *opaque) int;

  // `sort::cmpfunc` for use with u32.
  export fn u32s(a: const *opaque, b: const *opaque) int;

  // `sort::cmpfunc` for use with i64.
  export fn i64s(a: const *opaque, b: const *opaque) int;

  // `sort::cmpfunc` for use with u64.
  export fn u64s(a: const *opaque, b: const *opaque) int;

  // `sort::cmpfunc` for use with size.
  export fn sizes(a: const *opaque, b: const *opaque) int;

  // `sort::cmpfunc` for use with str. Sorting is done with respect to Unicode
  // codepoints; see `strings::compare`.
  export fn strs(a: const *opaque, b: const *opaque) int;

  // `sort::cmpfunc` for use with NUL-terminated C strings
  // (*const `types::c::char`). Sorting is done in the same manner as in
  // `types::c::strcmp`.
  export fn cstrs(a: const *opaque, b: const *opaque) int;

}
