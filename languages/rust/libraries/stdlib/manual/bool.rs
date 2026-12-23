/// The boolean type.
impl bool {

  /// Use `bool::bitand(self, rhs: bool)` to obtain `bool`.
  pub fn bitand(self, rhs: bool) -> bool { unimplemented!() }

  /// Use `bool::bitand_assign(&mut self, other: bool)` to obtain `()`.
  pub fn bitand_assign(&mut self, other: bool) -> () { unimplemented!() }

  /// Use `bool::bitor(self, rhs: bool)` to obtain `bool`.
  pub fn bitor(self, rhs: bool) -> bool { unimplemented!() }

  /// Use `bool::bitor_assign(&mut self, other: bool)` to obtain `()`.
  pub fn bitor_assign(&mut self, other: bool) -> () { unimplemented!() }

  /// Use `bool::bitxor(self, other: bool)` to obtain `bool`.
  pub fn bitxor(self, other: bool) -> bool { unimplemented!() }

  /// Use `bool::bitxor_assign(&mut self, other: bool)` to obtain `()`.
  pub fn bitxor_assign(&mut self, other: bool) -> () { unimplemented!() }

  /// Use `bool::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `bool::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `bool::clamp(self, min: bool, max: bool)` to obtain `bool`.
  pub fn clamp(self, min: bool, max: bool) -> bool { unimplemented!() }

  /// Use `bool::clamp_to(self, range: R)` to obtain `Selfwhere Self: Sized, R: ClampBounds<Self>,`.
  pub fn clamp_to(self, range: R) -> Selfwhere Self: Sized, R: ClampBounds<Self>, { unimplemented!() }

  /// Use `bool::clone(&self)` to obtain `bool`.
  pub fn clone(&self) -> bool { unimplemented!() }

  /// Use `bool::clone_from(&mut self, source: &Self)` to obtain `()`.
  pub fn clone_from(&mut self, source: &Self) -> () { unimplemented!() }

  /// Use `bool::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `bool::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Use `bool::cmp(&self, other: &bool)` to obtain `Ordering`.
  pub fn cmp(&self, other: &bool) -> Ordering { unimplemented!() }

  /// Returns the default value of false
  pub fn default() -> bool { unimplemented!() }

  /// Use `bool::disjoint_bitor(self, other: bool)` to obtain `bool`.
  pub fn disjoint_bitor(self, other: bool) -> bool { unimplemented!() }

  /// Use `bool::eq(&self, other: &bool)` to obtain `bool`.
  pub fn eq(&self, other: &bool) -> bool { unimplemented!() }

  /// Use `bool::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Converts from bool to u8 , by turning false into 0 and true into 1.
  pub fn from(b: bool) -> u8 { unimplemented!() }

  /// Parse a bool from a string.
  pub fn from_str(s: &str) -> Result<bool, ParseBoolError> { unimplemented!() }

  /// Use `bool::ge(&self, other: &bool)` to obtain `bool`.
  pub fn ge(&self, other: &bool) -> bool { unimplemented!() }

  /// Use `bool::gt(&self, other: &bool)` to obtain `bool`.
  pub fn gt(&self, other: &bool) -> bool { unimplemented!() }

  /// Use `bool::hash(&self, state: &mut H)` to obtain `()`.
  pub fn hash(&self, state: &mut H) -> () { unimplemented!() }

  /// Use `bool::hash_slice(data: &[Self], state: &mut H)` to obtain `()`.
  pub fn hash_slice(data: &[Self], state: &mut H) -> () { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Use `bool::le(&self, other: &bool)` to obtain `bool`.
  pub fn le(&self, other: &bool) -> bool { unimplemented!() }

  /// Use `bool::lt(&self, other: &bool)` to obtain `bool`.
  pub fn lt(&self, other: &bool) -> bool { unimplemented!() }

  /// Use `bool::max(self, other: bool)` to obtain `bool`.
  pub fn max(self, other: bool) -> bool { unimplemented!() }

  /// Use `bool::min(self, other: bool)` to obtain `bool`.
  pub fn min(self, other: bool) -> bool { unimplemented!() }

  /// Use `bool::ne(&self, other: &bool)` to obtain `bool`.
  pub fn ne(&self, other: &bool) -> bool { unimplemented!() }

  /// Use `bool::not(self)` to obtain `bool`.
  pub fn not(self) -> bool { unimplemented!() }

  /// Returns Ok(()) if the bool is true, or Err(err) otherwise.
  pub fn ok_or(self, err: E) -> Result<(), E> { unimplemented!() }

  /// Returns Ok(()) if the bool is true, or Err(f()) otherwise.
  pub fn ok_or_else(self, f: F) -> Result<(), E>where F: FnOnce() -> E, { unimplemented!() }

  /// Use `bool::partial_cmp(&self, other: &bool)` to obtain `Option<Ordering>`.
  pub fn partial_cmp(&self, other: &bool) -> Option<Ordering> { unimplemented!() }

  /// Use `bool::sample(&self, source: &mut (impl Rng + ?Sized))` to obtain `bool`.
  pub fn sample(&self, source: &mut (impl Rng + ?Sized)) -> bool { unimplemented!() }

  /// Returns Some(f()) if the bool is true, or None otherwise.
  pub fn then(self, f: F) -> Option<T>where F: FnOnce() -> T, { unimplemented!() }

  /// Returns Some(t) if the bool is true, or None otherwise.
  pub fn then_some(self, t: T) -> Option<T> { unimplemented!() }

  /// Use `bool::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Use `bool::to_string(&self)` to obtain `String`.
  pub fn to_string(&self) -> String { unimplemented!() }

  /// Toggles self in-place.
  pub fn toggle(&mut self) -> () { unimplemented!() }

  /// Tries to create a bool from an integer type. Returns an error if the integer is not 0 or 1.
  pub fn try_from(i: i8) -> Result<bool, <bool as TryFrom<i8>>::Error> { unimplemented!() }

  /// Use `bool::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `bool::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
