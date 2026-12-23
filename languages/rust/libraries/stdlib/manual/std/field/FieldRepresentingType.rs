use std::field::FieldRepresentingType;

/// Field Representing Type
impl FieldRepresentingType {

  /// Use `std::field::FieldRepresentingType::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::field::FieldRepresentingType::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::field::FieldRepresentingType::clamp(self, min: Self, max: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn clamp(self, min: Self, max: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::field::FieldRepresentingType::clamp_to(self, range: R)` to obtain `Selfwhere Self: Sized, R: ClampBounds<Self>,`.
  pub fn clamp_to(self, range: R) -> Selfwhere Self: Sized, R: ClampBounds<Self>, { unimplemented!() }

  /// Use `std::field::FieldRepresentingType::clone(&self)` to obtain `FieldRepresentingType<T, VARIANT, FIELD>`.
  pub fn clone(&self) -> FieldRepresentingType<T, VARIANT, FIELD> { unimplemented!() }

  /// Use `std::field::FieldRepresentingType::clone_from(&mut self, source: &Self)` to obtain `()`.
  pub fn clone_from(&mut self, source: &Self) -> () { unimplemented!() }

  /// Use `std::field::FieldRepresentingType::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `std::field::FieldRepresentingType::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Use `std::field::FieldRepresentingType::cmp(&self, other: &FieldRepresentingType<T, VARIANT, FIELD>)` to obtain `Ordering`.
  pub fn cmp(&self, other: &FieldRepresentingType<T, VARIANT, FIELD>) -> Ordering { unimplemented!() }

  /// Use `std::field::FieldRepresentingType::default()` to obtain `FieldRepresentingType<T, VARIANT, FIELD>`.
  pub fn default() -> FieldRepresentingType<T, VARIANT, FIELD> { unimplemented!() }

  /// Use `std::field::FieldRepresentingType::eq(&self, other: &FieldRepresentingType<T, VARIANT, FIELD>)` to obtain `bool`.
  pub fn eq(&self, other: &FieldRepresentingType<T, VARIANT, FIELD>) -> bool { unimplemented!() }

  /// Use `std::field::FieldRepresentingType::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Returns the argument unchanged.
  pub fn from(t: T) -> T { unimplemented!() }

  /// Use `std::field::FieldRepresentingType::ge(&self, other: &Rhs)` to obtain `bool`.
  pub fn ge(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::field::FieldRepresentingType::gt(&self, other: &Rhs)` to obtain `bool`.
  pub fn gt(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::field::FieldRepresentingType::hash(&self, state: &mut H)` to obtain `()`.
  pub fn hash(&self, state: &mut H) -> () { unimplemented!() }

  /// Use `std::field::FieldRepresentingType::hash_slice(data: &[Self], state: &mut H)` to obtain `()`.
  pub fn hash_slice(data: &[Self], state: &mut H) -> () { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Use `std::field::FieldRepresentingType::le(&self, other: &Rhs)` to obtain `bool`.
  pub fn le(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::field::FieldRepresentingType::lt(&self, other: &Rhs)` to obtain `bool`.
  pub fn lt(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::field::FieldRepresentingType::max(self, other: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn max(self, other: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::field::FieldRepresentingType::min(self, other: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn min(self, other: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::field::FieldRepresentingType::ne(&self, other: &Rhs)` to obtain `bool`.
  pub fn ne(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::field::FieldRepresentingType::partial_cmp( &self, other: &FieldRepresentingType<T, VARIANT, FIELD>, )` to obtain `Option<Ordering>`.
  pub fn partial_cmp( &self, other: &FieldRepresentingType<T, VARIANT, FIELD>, ) -> Option<Ordering> { unimplemented!() }

  /// Use `std::field::FieldRepresentingType::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Use `std::field::FieldRepresentingType::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::field::FieldRepresentingType::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::field::FieldRepresentingType::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
