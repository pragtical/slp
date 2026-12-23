use std::cell::RefCell;

/// A mutable memory location with dynamically checked borrow rules
impl RefCell {

  /// Returns a raw pointer to the underlying data in this cell.
  pub fn as_ptr(&self) -> *mut T { unimplemented!() }

  /// Immutably borrows the wrapped value.
  pub fn borrow(&self) -> Ref<'_, T> { unimplemented!() }

  /// Mutably borrows the wrapped value.
  pub fn borrow_mut(&self) -> RefMut<'_, T> { unimplemented!() }

  /// Use `std::cell::RefCell::clamp(self, min: Self, max: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn clamp(self, min: Self, max: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::cell::RefCell::clamp_to(self, range: R)` to obtain `Selfwhere Self: Sized, R: ClampBounds<Self>,`.
  pub fn clamp_to(self, range: R) -> Selfwhere Self: Sized, R: ClampBounds<Self>, { unimplemented!() }

  /// Panics if the value is currently mutably borrowed.
  pub fn clone(&self) -> RefCell<T> { unimplemented!() }

  /// Panics if source is currently mutably borrowed.
  pub fn clone_from(&mut self, source: &RefCell<T>) -> () { unimplemented!() }

  /// Use `std::cell::RefCell::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `std::cell::RefCell::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Panics if the value in either RefCell is currently mutably borrowed.
  pub fn cmp(&self, other: &RefCell<T>) -> Ordering { unimplemented!() }

  /// Creates a RefCell<T>, with the Default value for T.
  pub fn default() -> RefCell<T> { unimplemented!() }

  /// Panics if the value in either RefCell is currently mutably borrowed.
  pub fn eq(&self, other: &RefCell<T>) -> bool { unimplemented!() }

  /// Use `std::cell::RefCell::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Creates a new RefCell<T> containing the given value.
  pub fn from(t: T) -> RefCell<T> { unimplemented!() }

  /// Panics if the value in either RefCell is currently mutably borrowed.
  pub fn ge(&self, other: &RefCell<T>) -> bool { unimplemented!() }

  /// Returns a mutable reference to the underlying data.
  pub fn get_mut(&mut self) -> &mut T { unimplemented!() }

  /// Panics if the value in either RefCell is currently mutably borrowed.
  pub fn gt(&self, other: &RefCell<T>) -> bool { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Consumes the RefCell, returning the wrapped value.
  pub fn into_inner(self) -> T { unimplemented!() }

  /// Panics if the value in either RefCell is currently mutably borrowed.
  pub fn le(&self, other: &RefCell<T>) -> bool { unimplemented!() }

  /// Panics if the value in either RefCell is currently mutably borrowed.
  pub fn lt(&self, other: &RefCell<T>) -> bool { unimplemented!() }

  /// Use `std::cell::RefCell::max(self, other: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn max(self, other: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::cell::RefCell::min(self, other: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn min(self, other: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::cell::RefCell::ne(&self, other: &Rhs)` to obtain `bool`.
  pub fn ne(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Creates a new RefCell containing value.
  pub fn new(value: T) -> RefCell<T> { unimplemented!() }

  /// Panics if the value in either RefCell is currently mutably borrowed.
  pub fn partial_cmp(&self, other: &RefCell<T>) -> Option<Ordering> { unimplemented!() }

  /// Replaces the wrapped value with a new one, returning the old value, without deinitializing either one.
  pub fn replace(&self, t: T) -> T { unimplemented!() }

  /// Replaces the wrapped value with a new one computed from f, returning the old value, without deinitializing either one.
  pub fn replace_with(&self, f: F) -> Twhere F: FnOnce(&mut T) -> T, { unimplemented!() }

  /// Swaps the wrapped value of self with the wrapped value of other, without deinitializing either one.
  pub fn swap(&self, other: &RefCell<T>) -> () { unimplemented!() }

  /// Takes the wrapped value, leaving Default::default() in its place.
  pub fn take(&self) -> T { unimplemented!() }

  /// Use `std::cell::RefCell::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Immutably borrows the wrapped value, returning an error if the value is currently mutably borrowed.
  pub fn try_borrow(&self) -> Result<Ref<'_, T>, BorrowError> { unimplemented!() }

  /// Mutably borrows the wrapped value, returning an error if the value is currently borrowed.
  pub fn try_borrow_mut(&self) -> Result<RefMut<'_, T>, BorrowMutError> { unimplemented!() }

  /// Immutably borrows the wrapped value, returning an error if the value is currently mutably borrowed.
  pub fn try_borrow_unguarded(&self) -> Result<&T, BorrowError> { unimplemented!() }

  /// Use `std::cell::RefCell::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::cell::RefCell::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::cell::RefCell::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

  /// Undo the effect of leaked guards on the borrow state of the RefCell.
  pub fn undo_leak(&mut self) -> &mut T { unimplemented!() }

}
