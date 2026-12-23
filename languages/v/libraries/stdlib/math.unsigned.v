// Use `import math.unsigned` for unsigned support. The module provides `add_128`, `add_256`, `div_128` and `mul_128`.
module unsigned
  // Uint128 max constant used by `math.unsigned`. Refer to the named constant so the value follows the selected target.
  pub const uint128_max
  // Uint128 zero constant used by `math.unsigned`. Refer to the named constant so the value follows the selected target.
  pub const uint128_zero
  // Uint256 max constant used by `math.unsigned`. Refer to the named constant so the value follows the selected target.
  pub const uint256_max
  // Uint256 zero constant used by `math.unsigned`. Refer to the named constant so the value follows the selected target.
  pub const uint256_zero

  // add returns u + v with wraparound semantics
  pub fn (s Uint128) add(v Uint128) Uint128

  // add_64 returns u + v with wraparound semantics
  pub fn (s Uint128) add_64(v u64) Uint128

  // and returns u & v
  pub fn (s Uint128) and(v Uint128) Uint128

  // and_64 returns u & v
  pub fn (s Uint128) and_64(v u64) Uint128

  // cmp compares u and v and returns:
  //
  // - `-1` if u < v
  // - `0` if u == v
  // - `+1` if u > v
  //
  pub fn (s Uint128) cmp(v Uint128) int

  // cmp_64 compares u and v and returns:
  //
  // - `-1` if u < v
  // - `0` if u == v
  // - `+1` if u > v
  //
  pub fn (s Uint128) cmp_64(v u64) int

  // div returns u / v
  pub fn (s Uint128) div(v Uint128) Uint128

  // equals returns true if u == v.
  //
  // Uint128 values can be compared directly with ==, but use of the Equals method
  // is preferred for consistency.
  pub fn (s Uint128) equals(v Uint128) bool

  // equals_64 returns true if u == v
  pub fn (s Uint128) equals_64(v u64) bool

  // is_zero returns true if u == 0
  pub fn (s Uint128) is_zero() bool

  // leading_zeros returns the number of leading zero bits in u; the result is 128
  // for u == 0.
  pub fn (s Uint128) leading_zeros() int

  // len returns the minimum number of bits required to represent u; the result is
  // 0 for u == 0.
  pub fn (s Uint128) len() int

  // lsh returns u << n
  pub fn (s Uint128) lsh(n u32) Uint128

  // mod returns r = u % v
  pub fn (s Uint128) mod(v Uint128) Uint128

  // mod_64 returns r = u % v
  pub fn (s Uint128) mod_64(v u64) u64

  // mul returns u * v with wraparound semantics
  pub fn (s Uint128) mul(v Uint128) Uint128

  // mul_64 returns u * v with wraparound semantics
  pub fn (s Uint128) mul_64(v u64) Uint128

  // not returns a binary negation of the Uint128 value
  pub fn (s Uint128) not() Uint128

  // ones_count returns the number of one bits ("population count" in u)
  pub fn (s Uint128) ones_count() int

  // or returns u | v
  pub fn (s Uint128) or_(v Uint128) Uint128

  // or returns u | v
  pub fn (s Uint128) or_64(v u64) Uint128

  // overflowing_add_64 returns u + v even if result size > 128
  pub fn (s Uint128) overflowing_add_64(v u64) (Uint128, u64)

  // overflowing_mul_64 returns u x v even if result size > 128
  pub fn (s Uint128) overflowing_mul_64(v u64) (Uint128, bool)

  // put_bytes stores u in b in little-endian order
  pub fn (s Uint128) put_bytes(mut b []u8)

  // quo_rem returns q = u/v and r = u%v
  pub fn (s Uint128) quo_rem(b Uint128) (Uint128, Uint128)

  // quo_rem_64 returns q = u/v and r = u%v
  pub fn (s Uint128) quo_rem_64(v u64) (Uint128, u64)

  // reverse returns the value of u with its bits in reversed order.
  pub fn (s Uint128) reverse() Uint128

  // reverse_bytes returns the value of u with its bytes in reversed order.
  pub fn (s Uint128) reverse_bytes() Uint128

  // rotate_left returns the value of u rotated left by (k mod 128) bits.
  pub fn (s Uint128) rotate_left(k int) Uint128

  // rotate_right returns the value of u rotated right by (k mod 128) bits.
  pub fn (s Uint128) rotate_right(k int) Uint128

  // rsh returns u >> n
  pub fn (s Uint128) rsh(n u32) Uint128

  // string returns the base-10 representation of u as a string
  pub fn (s Uint128) str() string

  // sub returns u - v with wraparound semantics
  pub fn (s Uint128) sub(v Uint128) Uint128

  // sub_64 returns u - v with wraparound semantics
  pub fn (s Uint128) sub_64(v u64) Uint128

  // trailing_zeros returns the number of trailing zero bits in u; the result is
  // 128 for u == 0.
  pub fn (s Uint128) trailing_zeros() int

  // xor returns u ^ v
  pub fn (s Uint128) xor(v Uint128) Uint128

  // xor_64 returns u ^ v
  pub fn (s Uint128) xor_64(v u64) Uint128

  // add returns a Uint256 that is equal to u+v
  pub fn (s Uint256) add(v Uint256) Uint256

  // add_128 returns a Uint256 that is equal to u+v, v being a Uint128
  pub fn (s Uint256) add_128(v Uint128) Uint256

  // and returns a Uint256 value that is the bitwise and of u and v
  pub fn (s Uint256) and(v Uint256) Uint256

  // and_128 returns a Uint256 value that is the bitwise and of u and v, which is a Uint128
  pub fn (s Uint256) and_128(v Uint128) Uint256

  // cmp returns 1 if u is greater than v, -1 if u is less than v, or 0 if equal
  pub fn (s Uint256) cmp(v Uint256) int

  // cmp_128 returns 1 if u is greater than v (Uint128), -1 if u is less than v, or 0 if equal
  pub fn (s Uint256) cmp_128(v Uint128) int

  // div returns u / v
  pub fn (s Uint256) div(v Uint256) Uint256

  // div_128 returns u / v
  pub fn (s Uint256) div_128(v Uint128) Uint256

  // div_64 returns u / v
  pub fn (s Uint256) div_64(v u64) Uint256

  // equals checks if the two Uint256 values match one another
  pub fn (s Uint256) equals(v Uint256) bool

  // equals_128 checks if the Uint256 value matches the Uint128 value
  pub fn (s Uint256) equals_128(v Uint128) bool

  // is_zero checks if specified Uint256 is zero
  pub fn (s Uint256) is_zero() bool

  // leading_zeros returns the number of 0s at the beginning of the binary value of the Uint256 value [0, 256]
  pub fn (s Uint256) leading_zeros() int

  // len returns the length of the binary value without the leading zeros
  pub fn (s Uint256) len() int

  // lsh returns a new Uint256 that has been left bit shifted
  pub fn (s Uint256) lsh(n u32) Uint256

  // mod returns r = u % v
  pub fn (s Uint256) mod(v Uint256) Uint256

  // mod_128 returns r = u % v
  pub fn (s Uint256) mod_128(v Uint128) Uint128

  // mod_64 returns r = u % v
  pub fn (s Uint256) mod_64(v u64) u64

  // mul returns a Uint256 that is eqal to u*v
  pub fn (s Uint256) mul(v Uint256) Uint256

  // mul_128 returns a Uint256 that is eqal to u*v, v being a Uint128
  pub fn (s Uint256) mul_128(v Uint128) Uint256

  // not returns a binary negation of the Uint256 value
  pub fn (s Uint256) not() Uint256

  // ones_count returns the number of ones in the binary value of the Uint256 value
  pub fn (s Uint256) ones_count() int

  // or_ returns a Uint256 value that is the bitwise or of u and v
  pub fn (s Uint256) or_(v Uint256) Uint256

  // or_128 returns a Uint256 value that is the bitwise or of u and v, which is a Uint128
  pub fn (s Uint256) or_128(v Uint128) Uint256

  // overflowing_add returns u + v even if result size > 256
  pub fn (s Uint256) overflowing_add(v Uint256) (Uint256, u64)

  // quo_rem returns q = u/v and r = u%v
  pub fn (s Uint256) quo_rem(v Uint256) (Uint256, Uint256)

  // quo_rem_128 returns q = u/v and r = u%v
  pub fn (s Uint256) quo_rem_128(v Uint128) (Uint256, Uint128)

  // quo_rem_64 returns q = u/v and r = u%v
  pub fn (s Uint256) quo_rem_64(v u64) (Uint256, u64)

  // rotate_left returns a new Uint256 that has been left bit shifted
  pub fn (s Uint256) rotate_left(k int) Uint256

  // rotate_right returns a new Uint256 that has been right bit shifted
  pub fn (s Uint256) rotate_right(k int) Uint256

  // rsh returns a new Uint256 that has been right bit shifted
  pub fn (s Uint256) rsh(n u32) Uint256

  // str returns the decimal representation of the unsigned integer
  pub fn (s Uint256) str() string

  // sub returns a Uint256 that is equal to u-v
  pub fn (s Uint256) sub(v Uint256) Uint256

  // sub_128 returns a Uint256 that is equal to u-v, v being a Uint128
  pub fn (s Uint256) sub_128(v Uint128) Uint256

  // trailing_zeros returns the number of 0s at the end of the binary value of the Uint256 value [0,256]
  pub fn (s Uint256) trailing_zeros() int

  // xor returns a Uint256 value that is the bitwise xor of u and v
  pub fn (s Uint256) xor(v Uint256) Uint256

  // xor_128 returns a Uint256 value that is the bitwise xor of u and v, which is a Uint128
  pub fn (s Uint256) xor_128(v Uint128) Uint256

  // add_128 return u + v and the carry
  pub fn add_128(x Uint128, y Uint128, carry u64) (Uint128, u64)

  // add_256 return u + v and the carry
  pub fn add_256(x Uint256, y Uint256, carry u64) (Uint256, u64)

  // div_128 returns u / v
  pub fn div_128(a_hi Uint128, a_lo Uint128, b Uint128) (Uint128, Uint128)

  // mul_128 returns u x v
  pub fn mul_128(x Uint128, y Uint128) (Uint128, Uint128)

  // mul_256 returns u x v
  pub fn mul_256(x Uint256, y Uint256) (Uint256, Uint256)

  // sub_128 returns u - v and the borrow
  pub fn sub_128(x Uint128, y Uint128, borrow u64) (Uint128, u64)

  // sub_256 returns u - v and the borrow
  pub fn sub_256(x Uint256, y Uint256, borrow u64) (Uint256, u64)

  // uint128_from_64 converts v to a Uint128 value
  pub fn uint128_from_64(v u64) Uint128

  // unint_from_dec_str returns an error or new Uint128 from given string.
  // The `_` character is allowed as a separator.
  pub fn uint128_from_dec_str(value string) !Uint128

  // uint128_new creates new Uint128 with given `lo` and `hi`
  pub fn uint128_new(lo u64, hi u64) Uint128

  // uint256_from_128 creates a new `unsigned.Uint256` from the given Uint128 value
  pub fn uint256_from_128(v Uint128) Uint256

  // uint256_from_64 creates a new `unsigned.Uint256` from the given u64 value
  pub fn uint256_from_64(v u64) Uint256

  // uint256_from_dec_str creates a new `unsigned.Uint256` from the given string if possible
  // The `_` character is allowed as a separator.
  pub fn uint256_from_dec_str(value string) !Uint256

  // uint256_new creates new Uint256 with given `lo` and `hi`
  pub fn uint256_new(lo Uint128, hi Uint128) Uint256
  // Represents uint128 in `math.unsigned`. Pass to `unsigned.Uint256.add_128()` and `unsigned.Uint256.and_128()`.
  pub struct Uint128 {
  pub:
    // Hi of `Uint128`. Used by `equals_64()` and `cmp()`.
    hi u64
    // Lo of `Uint128`. Used by `equals_64()` and `cmp()`.
    lo u64
  }

  // Uint256 is an unsigned 256-bit number
  pub struct Uint256 {
  pub:

    // upper 128 bit half
    hi Uint128

    // lower 128 bit half
    lo Uint128
  }
