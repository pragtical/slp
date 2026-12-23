use crypto::math;

// Import `crypto::math` to use these exported functions.
export namespace math {

  // Returns the quotient and remainder of (hi, lo) divided by y:
  // quo = (hi, lo) / y, rem = (hi, lo) % y with the dividend bits' upper
  // half in parameter hi and the lower half in parameter lo.
  // Aborts if y == 0 (division by zero) or y <= hi (quotient overflow).
  export fn divu32(hi: u32, lo: u32, y: u32) (u32, u32);

  // Rotates a 32-bit unsigned integer left by k bits. k may be negative to rotate
  // right instead, or see `rotr32`.
  export fn rotl32(x: u32, k: int) u32;

  // Rotates a 32-bit unsigned integer right by k bits. k may be negative to
  // rotate left instead, or see `rotl32`.
  export fn rotr32(x: u32, k: int) u32;

  // Rotates a 64-bit unsigned integer left by k bits. k may be negative to rotate
  // right instead, or see `rotr64`.
  export fn rotl64(x: u64, k: int) u64;

  // Rotates a 64-bit unsigned integer right by k bits. k may be negative to rotate
  // left instead, or see `rotl64`.
  export fn rotr64(x: u64, k: int) u64;

  // Stores the xor of 'a' and 'b' into 'dest'. All parameters must have the same
  // length. 'dest' may be the same slice as 'a' and/or 'b'.
  export fn xor(dest: []u8, a: []u8, b: []u8) void;

  // Compare two byte slices in constant time. The slices must have the same
  // length.
  //
  // Returns 1 if the two slices have the same contents, 0 otherwise.
  export fn eqslice(x: []u8, y: []u8) int;

  // Compare two bytes in constant time. Returns 1 if the bytes are the same
  // value, 0 otherwise.
  export fn equ8(x: u8, y: u8) int;

  // Returns x if ctl == 1 and y if ctl == 0.
  export fn muxu32(ctl: u32, x: u32, y: u32) u32;

  // Negates first bit.
  export fn notu32(x: u32) u32;

  // Compares 'x' and 'y'. Returns 1 if they are equal or 0 otherwise.
  export fn equ32(x: u32, y: u32) u32;

  // Returns 1 if 'x' is zero or 0 if not.
  export fn eq0u32(x: u32) u32;

  // Returns 1 if x != y and 0 otherwise.
  export fn nequ32(x: u32, y: u32) u32;

  // Returns 1 if x > y and 0 otherwise.
  export fn gtu32(x: u32, y: u32) u32;

  // Returns 1 if x >= y and 0 otherwise.
  export fn geu32(x: u32, y: u32) u32;

  // Returns 1 if x < y and 0 otherwise.
  export fn ltu32(x: u32, y: u32) u32;

  // Returns 1 if x <= y and 0 otherwise.
  export fn leu32(x: u32, y: u32) u32;

  // Compares 'x' with 'y'. Returns -1 if x < y, 0 if x == y and 1 if x > x.
  export fn cmpu32(x: u32, y: u32) i32;

  // Multiplies two u32 and returns result as u64.
  export fn mulu32(x: u32, y: u32) u64;

  // Multiplies two u16 and returns result as u32.
  export fn mulu16(x: u16, y: u16) u32;

  // Copies 'src' to 'dest' if 'ctl' == 1
  export fn ccopyu32(ctl: u32, dest: []u32, src: const []u32) void;

  // Copies 'src' to 'dest' if 'ctl' == 1
  export fn ccopyu8(ctl: u32, dest: []u8, src: const []u8) void;

}
