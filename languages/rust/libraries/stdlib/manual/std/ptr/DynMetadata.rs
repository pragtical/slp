use std::ptr::DynMetadata;

/// The metadata for a Dyn = dyn SomeTrait trait object type.
impl DynMetadata {

  /// Returns the alignment of the type associated with this vtable.
  pub fn align_of(self) -> usize { unimplemented!() }

  /// Use `std::ptr::DynMetadata::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::ptr::DynMetadata::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::ptr::DynMetadata::clamp(self, min: Self, max: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn clamp(self, min: Self, max: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::ptr::DynMetadata::clamp_to(self, range: R)` to obtain `Selfwhere Self: Sized, R: ClampBounds<Self>,`.
  pub fn clamp_to(self, range: R) -> Selfwhere Self: Sized, R: ClampBounds<Self>, { unimplemented!() }

  /// Use `std::ptr::DynMetadata::clone(&self)` to obtain `DynMetadata<Dyn>`.
  pub fn clone(&self) -> DynMetadata<Dyn> { unimplemented!() }

  /// Use `std::ptr::DynMetadata::clone_from(&mut self, source: &Self)` to obtain `()`.
  pub fn clone_from(&mut self, source: &Self) -> () { unimplemented!() }

  /// Use `std::ptr::DynMetadata::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `std::ptr::DynMetadata::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Use `std::ptr::DynMetadata::cmp(&self, other: &DynMetadata<Dyn>)` to obtain `Ordering`.
  pub fn cmp(&self, other: &DynMetadata<Dyn>) -> Ordering { unimplemented!() }

  /// Use `std::ptr::DynMetadata::eq(&self, other: &DynMetadata<Dyn>)` to obtain `bool`.
  pub fn eq(&self, other: &DynMetadata<Dyn>) -> bool { unimplemented!() }

  /// Use `std::ptr::DynMetadata::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Returns the argument unchanged.
  pub fn from(t: T) -> T { unimplemented!() }

  /// Use `std::ptr::DynMetadata::ge(&self, other: &Rhs)` to obtain `bool`.
  pub fn ge(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::ptr::DynMetadata::gt(&self, other: &Rhs)` to obtain `bool`.
  pub fn gt(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::ptr::DynMetadata::hash(&self, hasher: &mut H)` to obtain `()`.
  pub fn hash(&self, hasher: &mut H) -> () { unimplemented!() }

  /// Use `std::ptr::DynMetadata::hash_slice(data: &[Self], state: &mut H)` to obtain `()`.
  pub fn hash_slice(data: &[Self], state: &mut H) -> () { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Returns the size and alignment together as a Layout
  pub fn layout(self) -> Layout { unimplemented!() }

  /// Use `std::ptr::DynMetadata::le(&self, other: &Rhs)` to obtain `bool`.
  pub fn le(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::ptr::DynMetadata::lt(&self, other: &Rhs)` to obtain `bool`.
  pub fn lt(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::ptr::DynMetadata::max(self, other: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn max(self, other: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::ptr::DynMetadata::min(self, other: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn min(self, other: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::ptr::DynMetadata::ne(&self, other: &Rhs)` to obtain `bool`.
  pub fn ne(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::ptr::DynMetadata::partial_cmp(&self, other: &DynMetadata<Dyn>)` to obtain `Option<Ordering>`.
  pub fn partial_cmp(&self, other: &DynMetadata<Dyn>) -> Option<Ordering> { unimplemented!() }

  /// Returns the size of the type associated with this vtable.
  pub fn size_of(self) -> usize { unimplemented!() }

  /// Use `std::ptr::DynMetadata::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Use `std::ptr::DynMetadata::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::ptr::DynMetadata::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::ptr::DynMetadata::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
