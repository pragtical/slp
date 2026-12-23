use std::mem::type_info::FieldId;

/// Field representing type ID. Representing a field of a struct, tuple or enum variant.
impl FieldId {

  /// Use `std::mem::type_info::FieldId::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::mem::type_info::FieldId::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::mem::type_info::FieldId::clamp(self, min: Self, max: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn clamp(self, min: Self, max: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::mem::type_info::FieldId::clamp_to(self, range: R)` to obtain `Selfwhere Self: Sized, R: ClampBounds<Self>,`.
  pub fn clamp_to(self, range: R) -> Selfwhere Self: Sized, R: ClampBounds<Self>, { unimplemented!() }

  /// Use `std::mem::type_info::FieldId::clone(&self)` to obtain `FieldId`.
  pub fn clone(&self) -> FieldId { unimplemented!() }

  /// Use `std::mem::type_info::FieldId::clone_from(&mut self, source: &Self)` to obtain `()`.
  pub fn clone_from(&mut self, source: &Self) -> () { unimplemented!() }

  /// Use `std::mem::type_info::FieldId::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `std::mem::type_info::FieldId::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Use `std::mem::type_info::FieldId::cmp(&self, other: &FieldId)` to obtain `Ordering`.
  pub fn cmp(&self, other: &FieldId) -> Ordering { unimplemented!() }

  /// Use `std::mem::type_info::FieldId::eq(&self, other: &FieldId)` to obtain `bool`.
  pub fn eq(&self, other: &FieldId) -> bool { unimplemented!() }

  /// Use `std::mem::type_info::FieldId::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Returns the argument unchanged.
  pub fn from(t: T) -> T { unimplemented!() }

  /// Use `std::mem::type_info::FieldId::ge(&self, other: &Rhs)` to obtain `bool`.
  pub fn ge(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::mem::type_info::FieldId::gt(&self, other: &Rhs)` to obtain `bool`.
  pub fn gt(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::mem::type_info::FieldId::hash(&self, state: &mut __H)` to obtain `()`.
  pub fn hash(&self, state: &mut __H) -> () { unimplemented!() }

  /// Use `std::mem::type_info::FieldId::hash_slice(data: &[Self], state: &mut H)` to obtain `()`.
  pub fn hash_slice(data: &[Self], state: &mut H) -> () { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Use `std::mem::type_info::FieldId::le(&self, other: &Rhs)` to obtain `bool`.
  pub fn le(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::mem::type_info::FieldId::lt(&self, other: &Rhs)` to obtain `bool`.
  pub fn lt(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::mem::type_info::FieldId::max(self, other: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn max(self, other: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::mem::type_info::FieldId::min(self, other: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn min(self, other: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Returns the name of the field.
  pub fn name(self) -> &'static str { unimplemented!() }

  /// Use `std::mem::type_info::FieldId::ne(&self, other: &Rhs)` to obtain `bool`.
  pub fn ne(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Returns the offset of the field wrt to its containing type.
  pub fn offset(self) -> usize { unimplemented!() }

  /// Use `std::mem::type_info::FieldId::partial_cmp(&self, other: &FieldId)` to obtain `Option<Ordering>`.
  pub fn partial_cmp(&self, other: &FieldId) -> Option<Ordering> { unimplemented!() }

  /// Use `std::mem::type_info::FieldId::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Use `std::mem::type_info::FieldId::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::mem::type_info::FieldId::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Returns the TypeId of the actual field type.
  pub fn type_id(self) -> TypeId { unimplemented!() }

}
