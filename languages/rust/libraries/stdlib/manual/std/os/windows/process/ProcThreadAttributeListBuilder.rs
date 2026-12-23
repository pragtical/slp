use std::os::windows::process::ProcThreadAttributeListBuilder;

/// Builder for constructing a ProcThreadAttributeList.
impl ProcThreadAttributeListBuilder {

  /// Sets an attribute on the attribute list.
  pub fn attribute(self, attribute: usize, value: &'a T) -> Self { unimplemented!() }

  /// Use `std::os::windows::process::ProcThreadAttributeListBuilder::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::os::windows::process::ProcThreadAttributeListBuilder::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::os::windows::process::ProcThreadAttributeListBuilder::clone(&self)` to obtain `Self`.
  pub fn clone(&self) -> Self { unimplemented!() }

  /// Use `std::os::windows::process::ProcThreadAttributeListBuilder::clone_from(&mut self, source: &Self)` to obtain `()`.
  pub fn clone_from(&mut self, source: &Self) -> () { unimplemented!() }

  /// Use `std::os::windows::process::ProcThreadAttributeListBuilder::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `std::os::windows::process::ProcThreadAttributeListBuilder::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Finalizes the construction of the ProcThreadAttributeList.
  pub fn finish(&self) -> Result<ProcThreadAttributeList<'a>> { unimplemented!() }

  /// Use `std::os::windows::process::ProcThreadAttributeListBuilder::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result { unimplemented!() }

  /// Returns the argument unchanged.
  pub fn from(t: T) -> T { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Sets a raw attribute on the attribute list.
  pub fn raw_attribute( self, attribute: usize, value_ptr: *const T, value_size: usize, ) -> Self { unimplemented!() }

  /// Use `std::os::windows::process::ProcThreadAttributeListBuilder::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Use `std::os::windows::process::ProcThreadAttributeListBuilder::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::os::windows::process::ProcThreadAttributeListBuilder::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::os::windows::process::ProcThreadAttributeListBuilder::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
