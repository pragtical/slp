use std::cell::UnsafeCell;

/// The core primitive for interior mutability in Rust.
impl UnsafeCell {

  /// Get an exclusive reference to the value within the UnsafeCell.
  pub fn as_mut_unchecked(&self) -> &mut T { unimplemented!() }

  /// Get a shared reference to the value within the UnsafeCell.
  pub fn as_ref_unchecked(&self) -> &T { unimplemented!() }

  /// Use `std::cell::UnsafeCell::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::cell::UnsafeCell::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Creates an UnsafeCell, with the Default value for T.
  pub fn default() -> UnsafeCell<T> { unimplemented!() }

  /// Use `std::cell::UnsafeCell::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Creates a new UnsafeCell<T> containing the given value.
  pub fn from(t: T) -> UnsafeCell<T> { unimplemented!() }

  /// Converts from &mut T to &mut UnsafeCell<T>.
  pub fn from_mut(value: &mut T) -> &mut UnsafeCell<T> { unimplemented!() }

  /// Gets a mutable pointer to the wrapped value.
  pub fn get(&self) -> *mut T { unimplemented!() }

  /// Returns a mutable reference to the underlying data.
  pub fn get_mut(&mut self) -> &mut T { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Unwraps the value, consuming the cell.
  pub fn into_inner(self) -> T { unimplemented!() }

  /// Constructs a new instance of UnsafeCell which will wrap the specified value.
  pub fn new(value: T) -> UnsafeCell<T> { unimplemented!() }

  /// Gets a mutable pointer to the wrapped value. The difference from get is that this function accepts a raw pointer, which is useful to avoid the creation of temporary references.
  pub fn raw_get(this: *const UnsafeCell<T>) -> *mut T { unimplemented!() }

  /// Replace the value in this UnsafeCell and return the old value.
  pub fn replace(&self, value: T) -> T { unimplemented!() }

  /// Use `std::cell::UnsafeCell::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::cell::UnsafeCell::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::cell::UnsafeCell::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
