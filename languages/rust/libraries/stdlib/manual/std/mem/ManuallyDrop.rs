use std::mem::ManuallyDrop;

/// A wrapper to inhibit the compiler from automatically calling T’s destructor. This wrapper is 0-cost.
impl ManuallyDrop {

  /// Use `std::mem::ManuallyDrop::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::mem::ManuallyDrop::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::mem::ManuallyDrop::clamp(self, min: Self, max: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn clamp(self, min: Self, max: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::mem::ManuallyDrop::clamp_to(self, range: R)` to obtain `Selfwhere Self: Sized, R: ClampBounds<Self>,`.
  pub fn clamp_to(self, range: R) -> Selfwhere Self: Sized, R: ClampBounds<Self>, { unimplemented!() }

  /// Use `std::mem::ManuallyDrop::clone(&self)` to obtain `ManuallyDrop<T>`.
  pub fn clone(&self) -> ManuallyDrop<T> { unimplemented!() }

  /// Use `std::mem::ManuallyDrop::clone_from(&mut self, source: &Self)` to obtain `()`.
  pub fn clone_from(&mut self, source: &Self) -> () { unimplemented!() }

  /// Use `std::mem::ManuallyDrop::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `std::mem::ManuallyDrop::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Use `std::mem::ManuallyDrop::cmp(&self, other: &ManuallyDrop<T>)` to obtain `Ordering`.
  pub fn cmp(&self, other: &ManuallyDrop<T>) -> Ordering { unimplemented!() }

  /// Use `std::mem::ManuallyDrop::default()` to obtain `ManuallyDrop<T>`.
  pub fn default() -> ManuallyDrop<T> { unimplemented!() }

  /// Use `std::mem::ManuallyDrop::deref(&self)` to obtain `&T`.
  pub fn deref(&self) -> &T { unimplemented!() }

  /// Use `std::mem::ManuallyDrop::deref_mut(&mut self)` to obtain `&mut T`.
  pub fn deref_mut(&mut self) -> &mut T { unimplemented!() }

  /// Manually drops the contained value.
  pub fn drop(slot: &mut ManuallyDrop<T>) -> () { unimplemented!() }

  /// Use `std::mem::ManuallyDrop::eq(&self, other: &ManuallyDrop<T>)` to obtain `bool`.
  pub fn eq(&self, other: &ManuallyDrop<T>) -> bool { unimplemented!() }

  /// Use `std::mem::ManuallyDrop::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Returns the argument unchanged.
  pub fn from(t: T) -> T { unimplemented!() }

  /// Use `std::mem::ManuallyDrop::ge(&self, other: &Rhs)` to obtain `bool`.
  pub fn ge(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::mem::ManuallyDrop::gt(&self, other: &Rhs)` to obtain `bool`.
  pub fn gt(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::mem::ManuallyDrop::hash(&self, state: &mut __H)` to obtain `()`.
  pub fn hash(&self, state: &mut __H) -> () { unimplemented!() }

  /// Use `std::mem::ManuallyDrop::hash_slice(data: &[Self], state: &mut H)` to obtain `()`.
  pub fn hash_slice(data: &[Self], state: &mut H) -> () { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Extracts the value from the ManuallyDrop container.
  pub fn into_inner(slot: ManuallyDrop<T>) -> T { unimplemented!() }

  /// Use `std::mem::ManuallyDrop::le(&self, other: &Rhs)` to obtain `bool`.
  pub fn le(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::mem::ManuallyDrop::lt(&self, other: &Rhs)` to obtain `bool`.
  pub fn lt(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::mem::ManuallyDrop::max(self, other: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn max(self, other: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::mem::ManuallyDrop::min(self, other: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn min(self, other: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::mem::ManuallyDrop::ne(&self, other: &Rhs)` to obtain `bool`.
  pub fn ne(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Wrap a value to be manually dropped.
  pub fn new(value: T) -> ManuallyDrop<T> { unimplemented!() }

  /// Use `std::mem::ManuallyDrop::partial_cmp(&self, other: &ManuallyDrop<T>)` to obtain `Option<Ordering>`.
  pub fn partial_cmp(&self, other: &ManuallyDrop<T>) -> Option<Ordering> { unimplemented!() }

  /// Takes the value from the ManuallyDrop<T> container out.
  pub fn take(slot: &mut ManuallyDrop<T>) -> T { unimplemented!() }

  /// Use `std::mem::ManuallyDrop::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Use `std::mem::ManuallyDrop::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::mem::ManuallyDrop::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::mem::ManuallyDrop::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
