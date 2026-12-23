use std::path::PrefixComponent;

/// A structure wrapping a Windows path prefix as well as its unparsed string representation.
impl PrefixComponent {

  /// Returns the raw OsStr slice for this prefix.
  pub fn as_os_str(&self) -> &'a OsStr { unimplemented!() }

  /// Use `std::path::PrefixComponent::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::path::PrefixComponent::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::path::PrefixComponent::clamp(self, min: Self, max: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn clamp(self, min: Self, max: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::path::PrefixComponent::clamp_to(self, range: R)` to obtain `Selfwhere Self: Sized, R: ClampBounds<Self>,`.
  pub fn clamp_to(self, range: R) -> Selfwhere Self: Sized, R: ClampBounds<Self>, { unimplemented!() }

  /// Use `std::path::PrefixComponent::clone(&self)` to obtain `Self`.
  pub fn clone(&self) -> Self { unimplemented!() }

  /// Use `std::path::PrefixComponent::clone_from(&mut self, source: &Self)` to obtain `()`.
  pub fn clone_from(&mut self, source: &Self) -> () { unimplemented!() }

  /// Use `std::path::PrefixComponent::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `std::path::PrefixComponent::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Use `std::path::PrefixComponent::cmp(&self, other: &Self)` to obtain `Ordering`.
  pub fn cmp(&self, other: &Self) -> Ordering { unimplemented!() }

  /// Use `std::path::PrefixComponent::eq(&self, other: &PrefixComponent<'a>)` to obtain `bool`.
  pub fn eq(&self, other: &PrefixComponent<'a>) -> bool { unimplemented!() }

  /// Use `std::path::PrefixComponent::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result { unimplemented!() }

  /// Returns the argument unchanged.
  pub fn from(t: T) -> T { unimplemented!() }

  /// Use `std::path::PrefixComponent::ge(&self, other: &Rhs)` to obtain `bool`.
  pub fn ge(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::path::PrefixComponent::gt(&self, other: &Rhs)` to obtain `bool`.
  pub fn gt(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::path::PrefixComponent::hash(&self, h: &mut H)` to obtain `()`.
  pub fn hash(&self, h: &mut H) -> () { unimplemented!() }

  /// Use `std::path::PrefixComponent::hash_slice(data: &[Self], state: &mut H)` to obtain `()`.
  pub fn hash_slice(data: &[Self], state: &mut H) -> () { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Returns the parsed prefix data.
  pub fn kind(&self) -> Prefix<'a> { unimplemented!() }

  /// Use `std::path::PrefixComponent::le(&self, other: &Rhs)` to obtain `bool`.
  pub fn le(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::path::PrefixComponent::lt(&self, other: &Rhs)` to obtain `bool`.
  pub fn lt(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::path::PrefixComponent::max(self, other: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn max(self, other: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::path::PrefixComponent::min(self, other: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn min(self, other: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::path::PrefixComponent::ne(&self, other: &Rhs)` to obtain `bool`.
  pub fn ne(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::path::PrefixComponent::partial_cmp(&self, other: &PrefixComponent<'a>)` to obtain `Option<Ordering>`.
  pub fn partial_cmp(&self, other: &PrefixComponent<'a>) -> Option<Ordering> { unimplemented!() }

  /// Use `std::path::PrefixComponent::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Use `std::path::PrefixComponent::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::path::PrefixComponent::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::path::PrefixComponent::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
