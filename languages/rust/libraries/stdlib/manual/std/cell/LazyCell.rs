use std::cell::LazyCell;

/// A value which is initialized on the first access.
impl LazyCell {

  /// Use `std::cell::LazyCell::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::cell::LazyCell::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Creates a new lazy value using Default as the initializing function.
  pub fn default() -> LazyCell<T> { unimplemented!() }

  /// If the initialization closure panics (the one that is passed to the new() method), the panic is propagated to the caller, and the cell becomes poisoned. This will cause all future accesses of the cell (via force() or a dereference) to panic.
  pub fn deref(&self) -> &T { unimplemented!() }

  /// If the initialization closure panics (the one that is passed to the new() method), the panic is propagated to the caller, and the cell becomes poisoned. This will cause all future accesses of the cell (via force() or a dereference) to panic.
  pub fn deref_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::cell::LazyCell::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Forces the evaluation of this lazy value and returns a reference to the result.
  pub fn force(this: &LazyCell<T, F>) -> &T { unimplemented!() }

  /// Forces the evaluation of this lazy value and returns a mutable reference to the result.
  pub fn force_mut(this: &mut LazyCell<T, F>) -> &mut T { unimplemented!() }

  /// Constructs a LazyCell that starts already initialized with the provided value.
  pub fn from(value: T) -> LazyCell<T, F> { unimplemented!() }

  /// Returns a reference to the value if initialized. Otherwise (if uninitialized or poisoned), returns None.
  pub fn get(this: &LazyCell<T, F>) -> Option<&T> { unimplemented!() }

  /// Returns a mutable reference to the value if initialized. Otherwise (if uninitialized or poisoned), returns None.
  pub fn get_mut(this: &mut LazyCell<T, F>) -> Option<&mut T> { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Consumes this LazyCell returning the stored value.
  pub fn into_inner(this: LazyCell<T, F>) -> Result<T, F> { unimplemented!() }

  /// Creates a new lazy value with the given initializing function.
  pub fn new(f: F) -> LazyCell<T, F> { unimplemented!() }

  /// Use `std::cell::LazyCell::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::cell::LazyCell::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::cell::LazyCell::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
