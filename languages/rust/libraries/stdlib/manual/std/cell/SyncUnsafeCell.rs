use std::cell::SyncUnsafeCell;

/// UnsafeCell, but Sync.
impl SyncUnsafeCell {

  /// Use `std::cell::SyncUnsafeCell::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::cell::SyncUnsafeCell::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Creates an SyncUnsafeCell, with the Default value for T.
  pub fn default() -> SyncUnsafeCell<T> { unimplemented!() }

  /// Use `std::cell::SyncUnsafeCell::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Creates a new SyncUnsafeCell<T> containing the given value.
  pub fn from(t: T) -> SyncUnsafeCell<T> { unimplemented!() }

  /// Gets a mutable pointer to the wrapped value.
  pub fn get(&self) -> *mut T { unimplemented!() }

  /// Returns a mutable reference to the underlying data.
  pub fn get_mut(&mut self) -> &mut T { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Unwraps the value, consuming the cell.
  pub fn into_inner(self) -> T { unimplemented!() }

  /// Constructs a new instance of SyncUnsafeCell which will wrap the specified value.
  pub fn new(value: T) -> SyncUnsafeCell<T> { unimplemented!() }

  /// Gets a mutable pointer to the wrapped value.
  pub fn raw_get(this: *const SyncUnsafeCell<T>) -> *mut T { unimplemented!() }

  /// Use `std::cell::SyncUnsafeCell::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::cell::SyncUnsafeCell::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::cell::SyncUnsafeCell::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
