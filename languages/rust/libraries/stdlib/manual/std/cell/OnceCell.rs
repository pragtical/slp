use std::cell::OnceCell;

/// A cell which can nominally be written to only once.
impl OnceCell {

  /// Use `std::cell::OnceCell::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::cell::OnceCell::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::cell::OnceCell::clone(&self)` to obtain `OnceCell<T>`.
  pub fn clone(&self) -> OnceCell<T> { unimplemented!() }

  /// Use `std::cell::OnceCell::clone_from(&mut self, source: &Self)` to obtain `()`.
  pub fn clone_from(&mut self, source: &Self) -> () { unimplemented!() }

  /// Use `std::cell::OnceCell::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `std::cell::OnceCell::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Use `std::cell::OnceCell::default()` to obtain `OnceCell<T>`.
  pub fn default() -> OnceCell<T> { unimplemented!() }

  /// Use `std::cell::OnceCell::eq(&self, other: &OnceCell<T>)` to obtain `bool`.
  pub fn eq(&self, other: &OnceCell<T>) -> bool { unimplemented!() }

  /// Use `std::cell::OnceCell::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Creates a new OnceCell<T> which already contains the given value.
  pub fn from(value: T) -> OnceCell<T> { unimplemented!() }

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

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Consumes the cell, returning the wrapped value.
  pub fn into_inner(self) -> Option<T> { unimplemented!() }

  /// Use `std::cell::OnceCell::ne(&self, other: &Rhs)` to obtain `bool`.
  pub fn ne(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Creates a new uninitialized cell.
  pub fn new() -> OnceCell<T> { unimplemented!() }

  /// Creates a new initialized cell.
  pub fn new_init(init_value: T) -> OnceCell<T> { unimplemented!() }

  /// Initializes the contents of the cell to value.
  pub fn set(&self, value: T) -> Result<(), T> { unimplemented!() }

  /// Takes the value out of this OnceCell, moving it back to an uninitialized state.
  pub fn take(&mut self) -> Option<T> { unimplemented!() }

  /// Use `std::cell::OnceCell::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Use `std::cell::OnceCell::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Initializes the contents of the cell to value if the cell was uninitialized, then returns a reference to it.
  pub fn try_insert(&self, value: T) -> Result<&T, (&T, T)> { unimplemented!() }

  /// Use `std::cell::OnceCell::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::cell::OnceCell::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
