use std::cell::Cell;

/// A mutable memory location.
impl Cell {

  /// Returns a &[Cell<T>; N] from a &Cell<[T; N]>
  pub fn as_array_of_cells(&self) -> &[Cell<T> { unimplemented!() }

  /// Returns a raw pointer to the underlying data in this cell.
  pub fn as_ptr(&self) -> *mut T { unimplemented!() }

  /// Use `std::cell::Cell::as_ref(&self)` to obtain `&[Cell<T>`.
  pub fn as_ref(&self) -> &[Cell<T> { unimplemented!() }

  /// Returns a &[Cell<T>] from a &Cell<[T]>
  pub fn as_slice_of_cells(&self) -> &[Cell<T>] { unimplemented!() }

  /// Use `std::cell::Cell::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::cell::Cell::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::cell::Cell::clamp(self, min: Self, max: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn clamp(self, min: Self, max: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::cell::Cell::clamp_to(self, range: R)` to obtain `Selfwhere Self: Sized, R: ClampBounds<Self>,`.
  pub fn clamp_to(self, range: R) -> Selfwhere Self: Sized, R: ClampBounds<Self>, { unimplemented!() }

  /// Use `std::cell::Cell::clone(&self)` to obtain `Cell<T>`.
  pub fn clone(&self) -> Cell<T> { unimplemented!() }

  /// Use `std::cell::Cell::clone_from(&mut self, source: &Self)` to obtain `()`.
  pub fn clone_from(&mut self, source: &Self) -> () { unimplemented!() }

  /// Use `std::cell::Cell::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `std::cell::Cell::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Use `std::cell::Cell::cmp(&self, other: &Cell<T>)` to obtain `Ordering`.
  pub fn cmp(&self, other: &Cell<T>) -> Ordering { unimplemented!() }

  /// Creates a Cell<T>, with the Default value for T.
  pub fn default() -> Cell<T> { unimplemented!() }

  /// Use `std::cell::Cell::eq(&self, other: &Cell<T>)` to obtain `bool`.
  pub fn eq(&self, other: &Cell<T>) -> bool { unimplemented!() }

  /// Use `std::cell::Cell::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Creates a new Cell<T> containing the given value.
  pub fn from(t: T) -> Cell<T> { unimplemented!() }

  /// Returns a &Cell<T> from a &mut T
  pub fn from_mut(t: &mut T) -> &Cell<T> { unimplemented!() }

  /// Use `std::cell::Cell::ge(&self, other: &Cell<T>)` to obtain `bool`.
  pub fn ge(&self, other: &Cell<T>) -> bool { unimplemented!() }

  /// Returns a copy of the contained value.
  pub fn get(&self) -> T { unimplemented!() }

  /// Get a clone of the Cell that contains a copy of the original value.
  pub fn get_cloned(&self) -> Cell<T> { unimplemented!() }

  /// Returns a mutable reference to the underlying data.
  pub fn get_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::cell::Cell::gt(&self, other: &Cell<T>)` to obtain `bool`.
  pub fn gt(&self, other: &Cell<T>) -> bool { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Unwraps the value, consuming the cell.
  pub fn into_inner(self) -> T { unimplemented!() }

  /// Use `std::cell::Cell::le(&self, other: &Cell<T>)` to obtain `bool`.
  pub fn le(&self, other: &Cell<T>) -> bool { unimplemented!() }

  /// Use `std::cell::Cell::lt(&self, other: &Cell<T>)` to obtain `bool`.
  pub fn lt(&self, other: &Cell<T>) -> bool { unimplemented!() }

  /// Use `std::cell::Cell::max(self, other: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn max(self, other: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::cell::Cell::min(self, other: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn min(self, other: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::cell::Cell::ne(&self, other: &Rhs)` to obtain `bool`.
  pub fn ne(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Creates a new Cell containing the given value.
  pub fn new(value: T) -> Cell<T> { unimplemented!() }

  /// Use `std::cell::Cell::partial_cmp(&self, other: &Cell<T>)` to obtain `Option<Ordering>`.
  pub fn partial_cmp(&self, other: &Cell<T>) -> Option<Ordering> { unimplemented!() }

  /// Replaces the contained value with val, and returns the old contained value.
  pub fn replace(&self, val: T) -> T { unimplemented!() }

  /// Sets the contained value.
  pub fn set(&self, val: T) -> () { unimplemented!() }

  /// Swaps the values of two Cells.
  pub fn swap(&self, other: &Cell<T>) -> () { unimplemented!() }

  /// Takes the value of the cell, leaving Default::default() in its place.
  pub fn take(&self) -> Twhere T: Default, { unimplemented!() }

  /// Use `std::cell::Cell::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Use `std::cell::Cell::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::cell::Cell::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::cell::Cell::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

  /// Updates the contained value using a function.
  pub fn update(&self, f: impl FnOnce(T) -> T) -> () { unimplemented!() }

}
