use std::hash::SipHasher;

/// use std::hash::DefaultHasher instead
impl SipHasher {

  /// Use `std::hash::SipHasher::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::hash::SipHasher::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::hash::SipHasher::clone(&self)` to obtain `SipHasher`.
  pub fn clone(&self) -> SipHasher { unimplemented!() }

  /// Use `std::hash::SipHasher::clone_from(&mut self, source: &Self)` to obtain `()`.
  pub fn clone_from(&mut self, source: &Self) -> () { unimplemented!() }

  /// Use `std::hash::SipHasher::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `std::hash::SipHasher::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Use `std::hash::SipHasher::default()` to obtain `SipHasher`.
  pub fn default() -> SipHasher { unimplemented!() }

  /// Use `std::hash::SipHasher::finish(&self)` to obtain `u64`.
  pub fn finish(&self) -> u64 { unimplemented!() }

  /// Use `std::hash::SipHasher::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Returns the argument unchanged.
  pub fn from(t: T) -> T { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Creates a new SipHasher with the two initial keys set to 0.
  pub fn new() -> SipHasher { unimplemented!() }

  /// Creates a SipHasher that is keyed off the provided keys.
  pub fn new_with_keys(key0: u64, key1: u64) -> SipHasher { unimplemented!() }

  /// Use `std::hash::SipHasher::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Use `std::hash::SipHasher::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::hash::SipHasher::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::hash::SipHasher::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

  /// Use `std::hash::SipHasher::write(&mut self, msg: &[u8])` to obtain `()`.
  pub fn write(&mut self, msg: &[u8]) -> () { unimplemented!() }

  /// Use `std::hash::SipHasher::write_i128(&mut self, i: i128)` to obtain `()`.
  pub fn write_i128(&mut self, i: i128) -> () { unimplemented!() }

  /// Use `std::hash::SipHasher::write_i16(&mut self, i: i16)` to obtain `()`.
  pub fn write_i16(&mut self, i: i16) -> () { unimplemented!() }

  /// Use `std::hash::SipHasher::write_i32(&mut self, i: i32)` to obtain `()`.
  pub fn write_i32(&mut self, i: i32) -> () { unimplemented!() }

  /// Use `std::hash::SipHasher::write_i64(&mut self, i: i64)` to obtain `()`.
  pub fn write_i64(&mut self, i: i64) -> () { unimplemented!() }

  /// Use `std::hash::SipHasher::write_i8(&mut self, i: i8)` to obtain `()`.
  pub fn write_i8(&mut self, i: i8) -> () { unimplemented!() }

  /// Use `std::hash::SipHasher::write_isize(&mut self, i: isize)` to obtain `()`.
  pub fn write_isize(&mut self, i: isize) -> () { unimplemented!() }

  /// Use `std::hash::SipHasher::write_length_prefix(&mut self, len: usize)` to obtain `()`.
  pub fn write_length_prefix(&mut self, len: usize) -> () { unimplemented!() }

  /// Use `std::hash::SipHasher::write_str(&mut self, s: &str)` to obtain `()`.
  pub fn write_str(&mut self, s: &str) -> () { unimplemented!() }

  /// Use `std::hash::SipHasher::write_u128(&mut self, i: u128)` to obtain `()`.
  pub fn write_u128(&mut self, i: u128) -> () { unimplemented!() }

  /// Use `std::hash::SipHasher::write_u16(&mut self, i: u16)` to obtain `()`.
  pub fn write_u16(&mut self, i: u16) -> () { unimplemented!() }

  /// Use `std::hash::SipHasher::write_u32(&mut self, i: u32)` to obtain `()`.
  pub fn write_u32(&mut self, i: u32) -> () { unimplemented!() }

  /// Use `std::hash::SipHasher::write_u64(&mut self, i: u64)` to obtain `()`.
  pub fn write_u64(&mut self, i: u64) -> () { unimplemented!() }

  /// Use `std::hash::SipHasher::write_u8(&mut self, i: u8)` to obtain `()`.
  pub fn write_u8(&mut self, i: u8) -> () { unimplemented!() }

  /// Use `std::hash::SipHasher::write_usize(&mut self, i: usize)` to obtain `()`.
  pub fn write_usize(&mut self, i: usize) -> () { unimplemented!() }

}
