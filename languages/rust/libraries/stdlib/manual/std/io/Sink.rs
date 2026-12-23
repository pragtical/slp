use std::io::Sink;

/// A writer which will move data into the void.
impl Sink {

  /// Use `std::io::Sink::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::io::Sink::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::io::Sink::by_ref(&mut self)` to obtain `&mut Selfwhere Self: Sized,`.
  pub fn by_ref(&mut self) -> &mut Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::io::Sink::clone(&self)` to obtain `Sink ⓘ`.
  pub fn clone(&self) -> Sink ⓘ { unimplemented!() }

  /// Use `std::io::Sink::clone_from(&mut self, source: &Self)` to obtain `()`.
  pub fn clone_from(&mut self, source: &Self) -> () { unimplemented!() }

  /// Use `std::io::Sink::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `std::io::Sink::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Use `std::io::Sink::default()` to obtain `Sink ⓘ`.
  pub fn default() -> Sink ⓘ { unimplemented!() }

  /// Use `std::io::Sink::flush(&mut self)` to obtain `Result<(), Error>`.
  pub fn flush(&mut self) -> Result<(), Error> { unimplemented!() }

  /// Use `std::io::Sink::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Returns the argument unchanged.
  pub fn from(t: T) -> T { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Use `std::io::Sink::is_write_vectored(&self)` to obtain `bool`.
  pub fn is_write_vectored(&self) -> bool { unimplemented!() }

  /// Use `std::io::Sink::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Use `std::io::Sink::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::io::Sink::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::io::Sink::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

  /// Use `std::io::Sink::write(&mut self, buf: &[u8])` to obtain `Result<usize, Error>`.
  pub fn write(&mut self, buf: &[u8]) -> Result<usize, Error> { unimplemented!() }

  /// Use `std::io::Sink::write_all(&mut self, _buf: &[u8])` to obtain `Result<(), Error>`.
  pub fn write_all(&mut self, _buf: &[u8]) -> Result<(), Error> { unimplemented!() }

  /// Use `std::io::Sink::write_all_vectored(&mut self, _bufs: &mut [IoSlice<'_>])` to obtain `Result<(), Error>`.
  pub fn write_all_vectored(&mut self, _bufs: &mut [IoSlice<'_>]) -> Result<(), Error> { unimplemented!() }

  /// Use `std::io::Sink::write_fmt(&mut self, _args: Arguments<'_>)` to obtain `Result<(), Error>`.
  pub fn write_fmt(&mut self, _args: Arguments<'_>) -> Result<(), Error> { unimplemented!() }

  /// Use `std::io::Sink::write_vectored(&mut self, bufs: &[IoSlice<'_>])` to obtain `Result<usize, Error>`.
  pub fn write_vectored(&mut self, bufs: &[IoSlice<'_>]) -> Result<usize, Error> { unimplemented!() }

}
