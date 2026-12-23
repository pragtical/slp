use std::sync::OnceLock;

/// A synchronization primitive which can nominally be written to only once.
impl OnceLock {

  /// Use `std::sync::OnceLock::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::sync::OnceLock::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::sync::OnceLock::clone(&self)` to obtain `OnceLock<T>`.
  pub fn clone(&self) -> OnceLock<T> { unimplemented!() }

  /// Use `std::sync::OnceLock::clone_from(&mut self, source: &Self)` to obtain `()`.
  pub fn clone_from(&mut self, source: &Self) -> () { unimplemented!() }

  /// Use `std::sync::OnceLock::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `std::sync::OnceLock::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Creates a new uninitialized cell.
  pub fn default() -> OnceLock<T> { unimplemented!() }

  /// Use `std::sync::OnceLock::drop(&mut self)` to obtain `()`.
  pub fn drop(&mut self) -> () { unimplemented!() }

  /// Equality for two OnceLocks.
  pub fn eq(&self, other: &OnceLock<T>) -> bool { unimplemented!() }

  /// Use `std::sync::OnceLock::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result { unimplemented!() }

  /// Creates a new cell with its contents set to value.
  pub fn from(value: T) -> Self { unimplemented!() }

  /// Gets the reference to the underlying value.
  pub fn get(&self) -> Option<&T> { unimplemented!() }

  /// Gets the mutable reference to the underlying value.
  pub fn get_mut(&mut self) -> Option<&mut T> { unimplemented!() }

  /// Gets the mutable reference of the contents of the cell, initializing it to f() if the cell was uninitialized.
  pub fn get_mut_or_init(&mut self, f: F) -> &mut Twhere F: FnOnce() -> T, { unimplemented!() }

  /// Gets the mutable reference of the contents of the cell, initializing it to f() if the cell was uninitialized. If the cell was uninitialized and f() failed, an error is returned.
  pub fn get_mut_or_try_init(&mut self, f: F) -> Result<&mut T, E>where F: FnOnce() -> Result<T, E>, { unimplemented!() }

  /// Gets the contents of the cell, initializing it to f() if the cell was uninitialized.
  pub fn get_or_init(&self, f: F) -> &Twhere F: FnOnce() -> T, { unimplemented!() }

  /// Gets the contents of the cell, initializing it to f() if the cell was uninitialized. If the cell was uninitialized and f() failed, an error is returned.
  pub fn get_or_try_init(&self, f: F) -> Result<&T, E>where F: FnOnce() -> Result<T, E>, { unimplemented!() }

  /// Returns a reference to the value in the OnceLock without checking whether it has been initialized.
  pub fn get_unchecked(&self) -> &T { unimplemented!() }

  /// Returns a mutable reference to the value in the OnceLock without checking whether it has been initialized.
  pub fn get_unchecked_mut(&mut self) -> &mut T { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Consumes the OnceLock, returning the wrapped value. Returns None if the cell was uninitialized.
  pub fn into_inner(self) -> Option<T> { unimplemented!() }

  /// Use `std::sync::OnceLock::ne(&self, other: &Rhs)` to obtain `bool`.
  pub fn ne(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Creates a new uninitialized cell.
  pub fn new() -> OnceLock<T> { unimplemented!() }

  /// Creates a new initialized cell.
  pub fn new_init(init_value: T) -> OnceLock<T> { unimplemented!() }

  /// Use `std::sync::OnceLock::pin_drop(self: Pin<&mut Self>)` to obtain `()`.
  pub fn pin_drop(self: Pin<&mut Self>) -> () { unimplemented!() }

  /// Initializes the contents of the cell to value.
  pub fn set(&self, value: T) -> Result<(), T> { unimplemented!() }

  /// Takes the value out of this OnceLock, moving it back to an uninitialized state.
  pub fn take(&mut self) -> Option<T> { unimplemented!() }

  /// Use `std::sync::OnceLock::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Use `std::sync::OnceLock::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Initializes the contents of the cell to value if the cell was uninitialized, then returns a reference to it.
  pub fn try_insert(&self, value: T) -> Result<&T, (&T, T)> { unimplemented!() }

  /// Use `std::sync::OnceLock::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::sync::OnceLock::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

  /// Blocks the current thread until the cell is initialized.
  pub fn wait(&self) -> &T { unimplemented!() }

}
