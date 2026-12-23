use std::hash::Hasher;

/// A trait for hashing an arbitrary stream of bytes.
impl Hasher {

  /// Returns the hash value for the values written so far.
  pub fn finish(&self) -> u64 { unimplemented!() }

  /// Writes some data into this Hasher.
  pub fn write(&mut self, bytes: &[u8]) -> () { unimplemented!() }

  /// Writes a single i128 into this hasher.
  pub fn write_i128(&mut self, i: i128) -> () { unimplemented!() }

  /// Writes a single i16 into this hasher.
  pub fn write_i16(&mut self, i: i16) -> () { unimplemented!() }

  /// Writes a single i32 into this hasher.
  pub fn write_i32(&mut self, i: i32) -> () { unimplemented!() }

  /// Writes a single i64 into this hasher.
  pub fn write_i64(&mut self, i: i64) -> () { unimplemented!() }

  /// Writes a single i8 into this hasher.
  pub fn write_i8(&mut self, i: i8) -> () { unimplemented!() }

  /// Writes a single isize into this hasher.
  pub fn write_isize(&mut self, i: isize) -> () { unimplemented!() }

  /// Writes a length prefix into this hasher, as part of being prefix-free.
  pub fn write_length_prefix(&mut self, len: usize) -> () { unimplemented!() }

  /// Writes a single str into this hasher.
  pub fn write_str(&mut self, s: &str) -> () { unimplemented!() }

  /// Writes a single u128 into this hasher.
  pub fn write_u128(&mut self, i: u128) -> () { unimplemented!() }

  /// Writes a single u16 into this hasher.
  pub fn write_u16(&mut self, i: u16) -> () { unimplemented!() }

  /// Writes a single u32 into this hasher.
  pub fn write_u32(&mut self, i: u32) -> () { unimplemented!() }

  /// Writes a single u64 into this hasher.
  pub fn write_u64(&mut self, i: u64) -> () { unimplemented!() }

  /// Writes a single u8 into this hasher.
  pub fn write_u8(&mut self, i: u8) -> () { unimplemented!() }

  /// Writes a single usize into this hasher.
  pub fn write_usize(&mut self, i: usize) -> () { unimplemented!() }

}
