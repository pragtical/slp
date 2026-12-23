use std::sync::Once;

/// A low-level synchronization primitive for one-time global execution.
impl Once {

  /// Use `std::sync::Once::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::sync::Once::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Performs an initialization routine once and only once. The given closure will be executed if this is the first time call_once has been called, and otherwise the routine will not be invoked.
  pub fn call_once(&self, f: F) -> () { unimplemented!() }

  /// Performs the same function as call_once() except ignores poisoning.
  pub fn call_once_force(&self, f: F) -> () { unimplemented!() }

  /// Creates a new Once value, same as Once::new.
  pub fn default() -> Once { unimplemented!() }

  /// Use `std::sync::Once::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result { unimplemented!() }

  /// Returns the argument unchanged.
  pub fn from(t: T) -> T { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Returns true if some call_once() call has completed successfully. Specifically, is_completed will return false in the following situations:
  pub fn is_completed(&self) -> bool { unimplemented!() }

  /// Creates a new Once value.
  pub fn new() -> Once { unimplemented!() }

  /// Use `std::sync::Once::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::sync::Once::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::sync::Once::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

  /// Blocks the current thread until initialization has completed.
  pub fn wait(&self) -> () { unimplemented!() }

  /// Blocks the current thread until initialization has completed, ignoring poisoning.
  pub fn wait_force(&self) -> () { unimplemented!() }

}
