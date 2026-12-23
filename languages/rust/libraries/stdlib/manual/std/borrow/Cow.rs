use std::borrow::Cow;

/// A clone-on-write smart pointer.
impl Cow {

  /// Use `std::borrow::Cow::add(self, rhs: Cow<'a, str>)` to obtain `<Cow<'a, str> as Add>::Output`.
  pub fn add(self, rhs: Cow<'a, str>) -> <Cow<'a, str> as Add>::Output { unimplemented!() }

  /// Use `std::borrow::Cow::add_assign(&mut self, rhs: Cow<'a, str>)` to obtain `()`.
  pub fn add_assign(&mut self, rhs: Cow<'a, str>) -> () { unimplemented!() }

  /// Use `std::borrow::Cow::as_ref(&self)` to obtain `&Path`.
  pub fn as_ref(&self) -> &Path { unimplemented!() }

  /// Use `std::borrow::Cow::borrow(&self)` to obtain `&B`.
  pub fn borrow(&self) -> &B { unimplemented!() }

  /// Use `std::borrow::Cow::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::borrow::Cow::clamp(self, min: Self, max: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn clamp(self, min: Self, max: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::borrow::Cow::clamp_to(self, range: R)` to obtain `Selfwhere Self: Sized, R: ClampBounds<Self>,`.
  pub fn clamp_to(self, range: R) -> Selfwhere Self: Sized, R: ClampBounds<Self>, { unimplemented!() }

  /// Use `std::borrow::Cow::clone(&self)` to obtain `Cow<'_, B>`.
  pub fn clone(&self) -> Cow<'_, B> { unimplemented!() }

  /// Use `std::borrow::Cow::clone_from(&mut self, source: &Cow<'_, B>)` to obtain `()`.
  pub fn clone_from(&mut self, source: &Cow<'_, B>) -> () { unimplemented!() }

  /// Use `std::borrow::Cow::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `std::borrow::Cow::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Use `std::borrow::Cow::cmp(&self, other: &Cow<'_, B>)` to obtain `Ordering`.
  pub fn cmp(&self, other: &Cow<'_, B>) -> Ordering { unimplemented!() }

  /// Creates an owned Cow<’a, B> with the default value for the contained owned value.
  pub fn default() -> Cow<'_, B> { unimplemented!() }

  /// Use `std::borrow::Cow::deref(&self)` to obtain `&B`.
  pub fn deref(&self) -> &B { unimplemented!() }

  /// Use `std::borrow::Cow::eq(&self, other: &&ByteStr)` to obtain `bool`.
  pub fn eq(&self, other: &&ByteStr) -> bool { unimplemented!() }

  /// Use `std::borrow::Cow::extend(&mut self, iter: I)` to obtain `()`.
  pub fn extend(&mut self, iter: I) -> () { unimplemented!() }

  /// Use `std::borrow::Cow::extend_one(&mut self, item: T)` to obtain `()`.
  pub fn extend_one(&mut self, item: T) -> () { unimplemented!() }

  /// Use `std::borrow::Cow::extend_reserve(&mut self, additional: usize)` to obtain `()`.
  pub fn extend_reserve(&mut self, additional: usize) -> () { unimplemented!() }

  /// Use `std::borrow::Cow::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Use `std::borrow::Cow::from(s: &'a ByteStr)` to obtain `Cow<'a, ByteStr>`.
  pub fn from(s: &'a ByteStr) -> Cow<'a, ByteStr> { unimplemented!() }

  /// Use `std::borrow::Cow::from_iter(it: I)` to obtain `Cow<'a, str>where I: IntoIterator<Item = &'b str>,`.
  pub fn from_iter(it: I) -> Cow<'a, str>where I: IntoIterator<Item = &'b str>, { unimplemented!() }

  /// Use `std::borrow::Cow::ge(&self, other: &Rhs)` to obtain `bool`.
  pub fn ge(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::borrow::Cow::gt(&self, other: &Rhs)` to obtain `bool`.
  pub fn gt(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::borrow::Cow::hash(&self, state: &mut H)` to obtain `()`.
  pub fn hash(&self, state: &mut H) -> () { unimplemented!() }

  /// Use `std::borrow::Cow::hash_slice(data: &[Self], state: &mut H)` to obtain `()`.
  pub fn hash_slice(data: &[Self], state: &mut H) -> () { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Extracts the owned data.
  pub fn into_owned(self) -> <B as ToOwned>::Owned { unimplemented!() }

  /// Returns true if the data is borrowed, i.e. if to_mut would require additional work.
  pub fn is_borrowed(c: &Cow<'_, B>) -> bool { unimplemented!() }

  /// Returns true if the data is owned, i.e. if to_mut would be a no-op.
  pub fn is_owned(c: &Cow<'_, B>) -> bool { unimplemented!() }

  /// Use `std::borrow::Cow::le(&self, other: &Rhs)` to obtain `bool`.
  pub fn le(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::borrow::Cow::lt(&self, other: &Rhs)` to obtain `bool`.
  pub fn lt(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::borrow::Cow::max(self, other: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn max(self, other: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::borrow::Cow::min(self, other: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn min(self, other: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::borrow::Cow::ne(&self, other: &Rhs)` to obtain `bool`.
  pub fn ne(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::borrow::Cow::partial_cmp(&self, other: &Cow<'a, B>)` to obtain `Option<Ordering>`.
  pub fn partial_cmp(&self, other: &Cow<'a, B>) -> Option<Ordering> { unimplemented!() }

  /// Acquires a mutable reference to the owned form of the data.
  pub fn to_mut(&mut self) -> &mut <B as ToOwned>::Owned { unimplemented!() }

  /// Use `std::borrow::Cow::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Use `std::borrow::Cow::to_string(&self)` to obtain `String`.
  pub fn to_string(&self) -> String { unimplemented!() }

  /// Use `std::borrow::Cow::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::borrow::Cow::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::borrow::Cow::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
