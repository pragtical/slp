import "core:math/bits"

// Use `import "core:math/bits"` for bits support. The module provides `add_u32`, `add_u64`, `add_uint` and `bitfield_extract_i128`.
package math_bits

  // Add with carry
  add_u32 :: proc(x, y, carry: u32) -> (sum, carry_out: u32)

  // Add with carry
  add_u64 :: proc(x, y, carry: u64) -> (sum, carry_out: u64)

  // Add with carry
  add_uint :: proc(x, y, carry: uint) -> (sum, carry_out: uint)

  // Extracts bits from a signed integer
  bitfield_extract_i128 :: proc(value: i128, offset, bits: uint) -> i128

  // Extracts bits from a signed integer
  bitfield_extract_i16 :: proc(value: i16, offset, bits: uint) -> i16

  // Extracts bits from a signed integer
  bitfield_extract_i32 :: proc(value: i32, offset, bits: uint) -> i32

  // Extracts bits from a signed integer
  bitfield_extract_i64 :: proc(value: i64, offset, bits: uint) -> i64

  // Extracts bits from a signed integer
  bitfield_extract_i8 :: proc(value: i8, offset, bits: uint) -> i8

  // Extracts bits from a signed integer
  bitfield_extract_int :: proc(value: int, offset, bits: uint) -> int

  // Extracts bits from an unsigned integer
  bitfield_extract_u128 :: proc(value: u128, offset, bits: uint) -> (res: u128)

  // Extracts bits from an unsigned integer
  bitfield_extract_u16 :: proc(value:  u16, offset, bits: uint) -> (res: u16)

  // Extracts bits from an unsigned integer
  bitfield_extract_u32 :: proc(value:  u32, offset, bits: uint) -> (res: u32)

  // Extracts bits from an unsigned integer
  bitfield_extract_u64 :: proc(value:  u64, offset, bits: uint) -> (res: u64)

  // Extracts bits from an unsigned integer
  bitfield_extract_u8 :: proc(value:   u8, offset, bits: uint) -> (res: u8)

  // Extracts bits from an unsigned integer
  bitfield_extract_uint :: proc(value: uint, offset, bits: uint) -> (res: uint)

  // Insert a subset of bits from one integer into another integer
  bitfield_insert_i128 :: proc(base, insert: i128, offset, bits: uint) -> (res: i128)

  // Insert a subset of bits from one integer into another integer
  bitfield_insert_i16 :: proc(base, insert: i16, offset, bits: uint) -> (res: i16)

  // Insert a subset of bits from one integer into another integer
  bitfield_insert_i32 :: proc(base, insert: i32, offset, bits: uint) -> (res: i32)

  // Insert a subset of bits from one integer into another integer
  bitfield_insert_i64 :: proc(base, insert: i64, offset, bits: uint) -> (res: i64)

  // Insert a subset of bits from one integer into another integer
  bitfield_insert_i8 :: proc(base, insert: i8, offset, bits: uint) -> (res: i8)

  // Insert a subset of bits from one integer into another integer
  bitfield_insert_int :: proc(base, insert: int, offset, bits: uint) -> (res: int)

  // Insert a subset of bits from one integer into another integer
  bitfield_insert_u128 :: proc(base, insert: u128, offset, bits: uint) -> (res: u128)

  // Insert a subset of bits from one integer into another integer
  bitfield_insert_u16 :: proc(base, insert: u16, offset, bits: uint) -> (res: u16)

  // Insert a subset of bits from one integer into another integer
  bitfield_insert_u32 :: proc(base, insert: u32, offset, bits: uint) -> (res: u32)

  // Insert a subset of bits from one integer into another integer
  bitfield_insert_u64 :: proc(base, insert: u64, offset, bits: uint) -> (res: u64)

  // Insert a subset of bits from one integer into another integer
  bitfield_insert_u8 :: proc(base, insert: u8, offset, bits: uint) -> (res: u8)

  // Insert a subset of bits from one integer into another integer
  bitfield_insert_uint :: proc(base, insert: uint, offset, bits: uint) -> (res: uint)

  // Divide a 64-bit unsigned integer (in two 32-bit words) by a 32-bit divisor
  div_u32 :: proc(hi, lo, y: u32) -> (quo, rem: u32)

  // Divide a 128-bit unsigned integer (in two 64-bit words) by a 64-bit divisor
  div_u64 :: proc(hi, lo, y: u64) -> (quo, rem: u64)

  // Divide an unsigned integer (in two words) by a divisor
  div_uint :: proc(hi, lo, y: uint) -> (quo, rem: uint)

  // Returns unsigned integer `i`, byte-swapped if we're on a little endian target.
  from_be_u16 :: proc(i:  u16) -> u16

  // Returns unsigned integer `i`, byte-swapped if we're on a little endian target.
  from_be_u32 :: proc(i:  u32) -> u32

  // Returns unsigned integer `i`, byte-swapped if we're on a little endian target.
  from_be_u64 :: proc(i:  u64) -> u64

  // Returns unsigned integer `i`
  from_be_u8 :: proc(i:   u8) -> u8

  // Returns unsigned integer `i`, byte-swapped if we're on a little endian target.
  from_be_uint :: proc(i: uint) -> uint

  // Returns unsigned integer `i`, byte-swapped if we're on a big endian target.
  from_le_u16 :: proc(i:  u16) -> u16

  // Returns unsigned integer `i`, byte-swapped if we're on a big endian target.
  from_le_u32 :: proc(i:  u32) -> u32

  // Returns unsigned integer `i`, byte-swapped if we're on a big endian target.
  from_le_u64 :: proc(i:  u64) -> u64

  // Returns unsigned integer `i`
  from_le_u8 :: proc(i:   u8) -> u8

  // Returns unsigned integer `i`, byte-swapped if we're on a big endian target.
  from_le_uint :: proc(i: uint) -> uint

  // Checks whether an unsigned number is a power of two
  is_power_of_two_i16 :: proc(i:  i16) -> (is_pot: bool)

  // Checks whether an unsigned number is a power of two
  is_power_of_two_i32 :: proc(i:  i32) -> (is_pot: bool)

  // Checks whether an unsigned number is a power of two
  is_power_of_two_i64 :: proc(i:  i64) -> (is_pot: bool)

  // Checks whether an unsigned number is a power of two
  is_power_of_two_i8 :: proc(i:   i8) -> (is_pot: bool)

  // Checks whether an unsigned number is a power of two
  is_power_of_two_int :: proc(i:  int) -> (is_pot: bool)

  // Checks whether an unsigned number is a power of two
  is_power_of_two_u16 :: proc(i:  u16) -> (is_pot: bool)

  // Checks whether an unsigned number is a power of two
  is_power_of_two_u32 :: proc(i:  u32) -> (is_pot: bool)

  // Checks whether an unsigned number is a power of two
  is_power_of_two_u64 :: proc(i:  u64) -> (is_pot: bool)

  // Checks whether an unsigned number is a power of two
  is_power_of_two_u8 :: proc(i:   u8) -> (is_pot: bool)

  // Checks whether an unsigned number is a power of two
  is_power_of_two_uint :: proc(i: uint) -> (is_pot: bool)

  // returns the minimum number of bits required to represent x
  len_u16 :: proc(x: u16) -> (n: int)

  // returns the minimum number of bits required to represent x
  len_u32 :: proc(x: u32) -> (n: int)

  // returns the minimum number of bits required to represent x
  len_u64 :: proc(x: u64) -> (n: int)

  // returns the minimum number of bits required to represent x
  len_u8 :: proc(x: u8) -> int

  // returns the minimum number of bits required to represent x
  len_uint :: proc(x: uint) -> (n: int)

  // Returns the base-2 logarithm of an unsigned integer `x`
  log2 :: proc(x: $T) -> (res: T) where intrinsics.type_is_integer(T), intrinsics.type_is_unsigned(T)

  // Multiply two words and return the result in high and low word
  mul_u32 :: proc(x, y: u32) -> (hi, lo: u32)

  // Multiply two words and return the result in high and low word
  mul_u64 :: proc(x, y: u64) -> (hi, lo: u64)

  // Multiply two words and return the result in high and low word
  mul_uint :: proc(x, y: uint) -> (hi, lo: uint)

  // Returns unsigned integer `x` rotated left by `k` bits
  rotate_left :: proc(x: uint, k: int) -> uint

  // Returns unsigned integer `x` rotated left by `k` bits
  rotate_left16 :: proc(x: u16, k: int) -> u16

  // Returns unsigned integer `x` rotated left by `k` bits
  rotate_left32 :: proc(x: u32, k: int) -> u32

  // Returns unsigned integer `x` rotated left by `k` bits
  rotate_left64 :: proc(x: u64, k: int) -> u64

  // Returns unsigned integer `x` rotated left by `k` bits
  rotate_left8 :: proc(x: u8,  k: int) -> u8

  // Subtract with borrow
  sub_u32 :: proc(x, y, borrow: u32) -> (diff, borrow_out: u32)

  // Subtract with borrow
  sub_u64 :: proc(x, y, borrow: u64) -> (diff, borrow_out: u64)

  // Subtract with borrow
  sub_uint :: proc(x, y, borrow: uint) -> (diff, borrow_out: uint)

  // Returns unsigned integer `i`, byte-swapped if we're on a little endian target.
  to_be_u16 :: proc(i:  u16) -> u16

  // Returns unsigned integer `i`, byte-swapped if we're on a little endian target.
  to_be_u32 :: proc(i:  u32) -> u32

  // Returns unsigned integer `i`, byte-swapped if we're on a little endian target.
  to_be_u64 :: proc(i:  u64) -> u64

  // Returns unsigned integer `i`
  to_be_u8 :: proc(i:   u8) -> u8

  // Returns unsigned integer `i`, byte-swapped if we're on a little endian target.
  to_be_uint :: proc(i: uint) -> uint

  // Returns unsigned integer `i`, byte-swapped if we're on a big endian target.
  to_le_u16 :: proc(i:  u16) -> u16

  // Returns unsigned integer `i`, byte-swapped if we're on a big endian target.
  to_le_u32 :: proc(i:  u32) -> u32

  // Returns unsigned integer `i`, byte-swapped if we're on a big endian target.
  to_le_u64 :: proc(i:  u64) -> u64

  // Returns unsigned integer `i`
  to_le_u8 :: proc(i:   u8) -> u8

  // Returns unsigned integer `i`, byte-swapped if we're on a big endian target.
  to_le_uint :: proc(i: uint) -> uint
