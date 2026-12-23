use std::mem::DropGuard;

/// Wrap a value and run a closure when dropped.
impl DropGuard {

  /// Use `std::mem::DropGuard::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::mem::DropGuard::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::mem::DropGuard::deref(&self)` to obtain `&T`.
  pub fn deref(&self) -> &T { unimplemented!() }

  /// Use `std::mem::DropGuard::deref_mut(&mut self)` to obtain `&mut T`.
  pub fn deref_mut(&mut self) -> &mut T { unimplemented!() }

  /// Consumes the DropGuard, returning the wrapped value.
  pub fn dismiss(guard: DropGuard<T, F>) -> T { unimplemented!() }

  /// Use `std::mem::DropGuard::drop(&mut self)` to obtain `()`.
  pub fn drop(&mut self) -> () { unimplemented!() }

  /// Use `std::mem::DropGuard::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Returns the argument unchanged.
  pub fn from(t: T) -> T { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Create a new instance of DropGuard.
  pub fn new(inner: T, f: F) -> DropGuard<T, F> { unimplemented!() }

  /// Use `std::mem::DropGuard::pin_drop(self: Pin<&mut Self>)` to obtain `()`.
  pub fn pin_drop(self: Pin<&mut Self>) -> () { unimplemented!() }

  /// Use `std::mem::DropGuard::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::mem::DropGuard::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::mem::DropGuard::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
