use std::mem::type_info::FnPtr;

/// Function pointer, e.g. fn(u8),
impl FnPtr {

  /// Returns the application binary interface. For example extern “C”.
  pub fn abi(&self) -> Abi { unimplemented!() }

  /// Use `std::mem::type_info::FnPtr::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::mem::type_info::FnPtr::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::mem::type_info::FnPtr::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Returns the argument unchanged.
  pub fn from(t: T) -> T { unimplemented!() }

  /// The types of the functions parameters
  pub fn inputs(&self) -> &'static [TypeId] { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// whether this refers to an unsafe function.
  pub fn is_unsafe(&self) -> bool { unimplemented!() }

  /// Whether this function is variadic, e.g. extern “C” fn add(n: usize, mut args: …);
  pub fn is_variadic(&self) -> bool { unimplemented!() }

  /// List of the types returned by the function. For a function with no output specified this returns TypeId::of<()>.
  pub fn output(&self) -> TypeId { unimplemented!() }

  /// Returns the splatted function argument index, or None if no argument is splatted.
  pub fn splatted(&self) -> Option<u8> { unimplemented!() }

  /// Use `std::mem::type_info::FnPtr::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::mem::type_info::FnPtr::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::mem::type_info::FnPtr::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
