use std::cell::CovariantUnsafeCell;

/// Covariant version of UnsafeCell.
impl CovariantUnsafeCell {

  /// Use `std::cell::CovariantUnsafeCell::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::cell::CovariantUnsafeCell::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::cell::CovariantUnsafeCell::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Returns the argument unchanged.
  pub fn from(t: T) -> T { unimplemented!() }

  /// Gets a mutable non-null pointer to the wrapped value.
  pub fn get(&self) -> NonNull<T> { unimplemented!() }

  /// Returns a mutable reference to the underlying data.
  pub fn get_mut(&mut self) -> &mut T { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Unwraps the value, consuming the cell.
  pub fn into_inner(self) -> T { unimplemented!() }

  /// Constructs a new instance of CovariantUnsafeCell which will wrap the specified value.
  pub fn new(value: T) -> CovariantUnsafeCell<T> { unimplemented!() }

  /// Gets a mutable pointer to the wrapped value. The difference from get is that this function accepts a raw pointer, which is useful to avoid the creation of temporary references.
  pub fn raw_get(this: *const CovariantUnsafeCell<T>) -> *mut T { unimplemented!() }

  /// Use `std::cell::CovariantUnsafeCell::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::cell::CovariantUnsafeCell::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::cell::CovariantUnsafeCell::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
