use std::fmt::DebugStruct;

/// A struct to help with fmt::Debug implementations.
impl DebugStruct {

  /// Use `std::fmt::DebugStruct::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::fmt::DebugStruct::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Adds a new field to the generated struct output.
  pub fn field( &mut self, name: &str, value: &dyn Debug, ) -> &mut DebugStruct<'a, 'b> { unimplemented!() }

  /// Adds a new field to the generated struct output.
  pub fn field_with( &mut self, name: &str, value_fmt: F, ) -> &mut DebugStruct<'a, 'b>where F: FnOnce(&mut Formatter<'_>) -> Result<(), Error>, { unimplemented!() }

  /// Finishes output and returns any error encountered.
  pub fn finish(&mut self) -> Result<(), Error> { unimplemented!() }

  /// Marks the struct as non-exhaustive, indicating to the reader that there are some other fields that are not shown in the debug representation.
  pub fn finish_non_exhaustive(&mut self) -> Result<(), Error> { unimplemented!() }

  /// Returns the argument unchanged.
  pub fn from(t: T) -> T { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Use `std::fmt::DebugStruct::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::fmt::DebugStruct::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::fmt::DebugStruct::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
