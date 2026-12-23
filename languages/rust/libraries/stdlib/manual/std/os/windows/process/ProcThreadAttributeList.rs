use std::os::windows::process::ProcThreadAttributeList;

/// A wrapper around windows ProcThreadAttributeList.
impl ProcThreadAttributeList {

  /// Use `std::os::windows::process::ProcThreadAttributeList::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::os::windows::process::ProcThreadAttributeList::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Creates a new builder for constructing a ProcThreadAttributeList.
  pub fn build() -> ProcThreadAttributeListBuilder<'a> { unimplemented!() }

  /// Deletes the attribute list.
  pub fn drop(&mut self) -> () { unimplemented!() }

  /// Use `std::os::windows::process::ProcThreadAttributeList::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result { unimplemented!() }

  /// Returns the argument unchanged.
  pub fn from(t: T) -> T { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Use `std::os::windows::process::ProcThreadAttributeList::pin_drop(self: Pin<&mut Self>)` to obtain `()`.
  pub fn pin_drop(self: Pin<&mut Self>) -> () { unimplemented!() }

  /// Use `std::os::windows::process::ProcThreadAttributeList::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::os::windows::process::ProcThreadAttributeList::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::os::windows::process::ProcThreadAttributeList::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
