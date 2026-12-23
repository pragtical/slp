use math::checked;

// Import `math::checked` to use these exported functions.
export namespace checked {

  // Adds 'a' and 'b', returning the result and whether overflow occurred.
  export fn addi8(a: i8, b: i8) (i8, bool);

  // Adds 'a' and 'b', returning the result and whether overflow occurred.
  export fn addi16(a: i16, b: i16) (i16, bool);

  // Adds 'a' and 'b', returning the result and whether overflow occurred.
  export fn addi32(a: i32, b: i32) (i32, bool);

  // Adds 'a' and 'b', returning the result and whether overflow occurred.
  export fn addi64(a: i64, b: i64) (i64, bool);

  // Adds 'a' and 'b', returning the result and whether overflow occurred.
  export fn addi(a: int, b: int) (int, bool);

  // Adds 'a' and 'b', returning the result and whether overflow occurred.
  export fn addu8(a: u8, b: u8) (u8, bool);

  // Adds 'a' and 'b', returning the result and whether overflow occurred.
  export fn addu16(a: u16, b: u16) (u16, bool);

  // Adds 'a' and 'b', returning the result and whether overflow occurred.
  export fn addu32(a: u32, b: u32) (u32, bool);

  // Adds 'a' and 'b', returning the result and whether overflow occurred.
  export fn addu64(a: u64, b: u64) (u64, bool);

  // Adds 'a' and 'b', returning the result and whether overflow occurred.
  export fn addu(a: uint, b: uint) (uint, bool);

  // Adds 'a' and 'b', returning the result and whether overflow occurred.
  export fn addz(a: size, b: size) (size, bool);

  // Subtracts 'b' from 'a', returning the result and whether overflow occurred.
  export fn subi8(a: i8, b: i8) (i8, bool);

  // Subtracts 'b' from 'a', returning the result and whether overflow occurred.
  export fn subi16(a: i16, b: i16) (i16, bool);

  // Subtracts 'b' from 'a', returning the result and whether overflow occurred.
  export fn subi32(a: i32, b: i32) (i32, bool);

  // Subtracts 'b' from 'a', returning the result and whether overflow occurred.
  export fn subi64(a: i64, b: i64) (i64, bool);

  // Subtracts 'b' from 'a', returning the result and whether overflow occurred.
  export fn subi(a: int, b: int) (int, bool);

  // Subtracts 'b' from 'a', returning the result and whether overflow occurred.
  export fn subu8(a: u8, b: u8) (u8, bool);

  // Subtracts 'b' from 'a', returning the result and whether overflow occurred.
  export fn subu16(a: u16, b: u16) (u16, bool);

  // Subtracts 'b' from 'a', returning the result and whether overflow occurred.
  export fn subu32(a: u32, b: u32) (u32, bool);

  // Subtracts 'b' from 'a', returning the result and whether overflow occurred.
  export fn subu64(a: u64, b: u64) (u64, bool);

  // Subtracts 'b' from 'a', returning the result and whether overflow occurred.
  export fn subu(a: uint, b: uint) (uint, bool);

  // Subtracts 'b' from 'a', returning the result and whether overflow occurred.
  export fn subz(a: size, b: size) (size, bool);

  // Multiplies 'a' and 'b' returning the result and whether overflow occurred.
  export fn muli8(a: i8, b: i8) (i8, bool);

  // Multiplies 'a' and 'b' returning the result and whether overflow occurred.
  export fn muli16(a: i16, b: i16) (i16, bool);

  // Multiplies 'a' and 'b' returning the result and whether overflow occurred.
  export fn muli32(a: i32, b: i32) (i32, bool);

  // Multiplies 'a' and 'b' returning the result and whether overflow occurred.
  export fn muli64(a: i64, b: i64) (i64, bool);

  // Multiplies 'a' and 'b' returning the result and whether overflow occurred.
  export fn muli(a: int, b: int) (int, bool);

  // Multiplies 'a' and 'b' returning the result and whether overflow occurred.
  export fn mulu8(a: u8, b: u8) (u8, bool);

  // Multiplies 'a' and 'b' returning the result and whether overflow occurred.
  export fn mulu16(a: u16, b: u16) (u16, bool);

  // Multiplies 'a' and 'b' returning the result and whether overflow occurred.
  export fn mulu32(a: u32, b: u32) (u32, bool);

  // Multiplies 'a' and 'b' returning the result and whether overflow occurred.
  export fn mulu64(a: u64, b: u64) (u64, bool);

  // Multiplies 'a' and 'b' returning the result and whether overflow occurred.
  export fn mulu(a: uint, b: uint) (uint, bool);

  // Multiplies 'a' and 'b' returning the result and whether overflow occurred.
  export fn mulz(a: size, b: size) (size, bool);

  // Return x to the power of n (a positive integer)
  export fn powi64(in: i64, n: uint) (i64, bool);

  // Computes the saturating addition of 'a' and 'b'.
  export fn sat_addi8(a: i8, b: i8) i8;

  // Computes the saturating addition of 'a' and 'b'.
  export fn sat_addi16(a: i16, b: i16) i16;

  // Computes the saturating addition of 'a' and 'b'.
  export fn sat_addi32(a: i32, b: i32) i32;

  // Computes the saturating addition of 'a' and 'b'.
  export fn sat_addi64(a: i64, b: i64) i64;

  // Computes the saturating addition of 'a' and 'b'.
  export fn sat_addi(a: int, b: int) int;

  // Computes the saturating addition of 'a' and 'b'.
  export fn sat_addu8(a: u8, b: u8) u8;

  // Computes the saturating addition of 'a' and 'b'.
  export fn sat_addu16(a: u16, b: u16) u16;

  // Computes the saturating addition of 'a' and 'b'.
  export fn sat_addu32(a: u32, b: u32) u32;

  // Computes the saturating addition of 'a' and 'b'.
  export fn sat_addu64(a: u64, b: u64) u64;

  // Computes the saturating addition of 'a' and 'b'.
  export fn sat_addu(a: uint, b: uint) uint;

  // Computes the saturating addition of 'a' and 'b'.
  export fn sat_addz(a: size, b: size) size;

  // Computes the saturating subtraction of 'b' from 'a'.
  export fn sat_subi8(a: i8, b: i8) i8;

  // Computes the saturating subtraction of 'b' from 'a'.
  export fn sat_subi16(a: i16, b: i16) i16;

  // Computes the saturating subtraction of 'b' from 'a'.
  export fn sat_subi32(a: i32, b: i32) i32;

  // Computes the saturating subtraction of 'b' from 'a'.
  export fn sat_subi64(a: i64, b: i64) i64;

  // Computes the saturating subtraction of 'b' from 'a'.
  export fn sat_subi(a: int, b: int) int;

  // Computes the saturating subtraction of 'b' from 'a'.
  export fn sat_subu8(a: u8, b: u8) u8;

  // Computes the saturating subtraction of 'b' from 'a'.
  export fn sat_subu16(a: u16, b: u16) u16;

  // Computes the saturating subtraction of 'b' from 'a'.
  export fn sat_subu32(a: u32, b: u32) u32;

  // Computes the saturating subtraction of 'b' from 'a'.
  export fn sat_subu64(a: u64, b: u64) u64;

  // Computes the saturating subtraction of 'b' from 'a'.
  export fn sat_subu(a: uint, b: uint) uint;

  // Computes the saturating subtraction of 'b' from 'a'.
  export fn sat_subz(a: size, b: size) size;

  // Computes the saturating multiplication of 'a' and 'b'.
  export fn sat_muli8(a: i8, b: i8) i8;

  // Computes the saturating multiplication of 'a' and 'b'.
  export fn sat_muli16(a: i16, b: i16) i16;

  // Computes the saturating multiplication of 'a' and 'b'.
  export fn sat_muli32(a: i32, b: i32) i32;

  // Computes the saturating multiplication of 'a' and 'b'.
  export fn sat_muli64(a: i64, b: i64) i64;

  // Computes the saturating multiplication of 'a' and 'b'.
  export fn sat_muli(a: int, b: int) int;

  // Computes the saturating multiplication of 'a' and 'b'.
  export fn sat_mulu8(a: u8, b: u8) u8;

  // Computes the saturating multiplication of 'a' and 'b'.
  export fn sat_mulu16(a: u16, b: u16) u16;

  // Computes the saturating multiplication of 'a' and 'b'.
  export fn sat_mulu32(a: u32, b: u32) u32;

  // Computes the saturating multiplication of 'a' and 'b'.
  export fn sat_mulu64(a: u64, b: u64) u64;

  // Computes the saturating multiplication of 'a' and 'b'.
  export fn sat_mulu(a: uint, b: uint) uint;

  // Computes the saturating multiplication of 'a' and 'b'.
  export fn sat_mulz(a: size, b: size) size;

}
