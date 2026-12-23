use std::str::Utf8Chunk;

/// An item returned by the Utf8Chunks iterator.
impl Utf8Chunk {

  /// Use `std::str::Utf8Chunk::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::str::Utf8Chunk::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::str::Utf8Chunk::clone(&self)` to obtain `Utf8Chunk<'a>`.
  pub fn clone(&self) -> Utf8Chunk<'a> { unimplemented!() }

  /// Use `std::str::Utf8Chunk::clone_from(&mut self, source: &Self)` to obtain `()`.
  pub fn clone_from(&mut self, source: &Self) -> () { unimplemented!() }

  /// Use `std::str::Utf8Chunk::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `std::str::Utf8Chunk::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Use `std::str::Utf8Chunk::eq(&self, other: &Utf8Chunk<'a>)` to obtain `bool`.
  pub fn eq(&self, other: &Utf8Chunk<'a>) -> bool { unimplemented!() }

  /// Use `std::str::Utf8Chunk::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Returns the argument unchanged.
  pub fn from(t: T) -> T { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Returns the invalid sequence that caused a failure.
  pub fn invalid(&self) -> &'a [u8] ⓘ { unimplemented!() }

  /// Use `std::str::Utf8Chunk::ne(&self, other: &Rhs)` to obtain `bool`.
  pub fn ne(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::str::Utf8Chunk::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Use `std::str::Utf8Chunk::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::str::Utf8Chunk::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::str::Utf8Chunk::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

  /// Returns the next validated UTF-8 substring.
  pub fn valid(&self) -> &'a str { unimplemented!() }

}
