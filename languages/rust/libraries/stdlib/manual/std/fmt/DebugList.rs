use std::fmt::DebugList;

/// A struct to help with fmt::Debug implementations.
impl DebugList {

  /// Use `std::fmt::DebugList::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::fmt::DebugList::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Adds the contents of an iterator of entries to the list output.
  pub fn entries(&mut self, entries: I) -> &mut DebugList<'a, 'b>where D: Debug, I: IntoIterator<Item = D>, { unimplemented!() }

  /// Adds a new entry to the list output.
  pub fn entry(&mut self, entry: &dyn Debug) -> &mut DebugList<'a, 'b> { unimplemented!() }

  /// Adds a new entry to the list output.
  pub fn entry_with(&mut self, entry_fmt: F) -> &mut DebugList<'a, 'b>where F: FnOnce(&mut Formatter<'_>) -> Result<(), Error>, { unimplemented!() }

  /// Finishes output and returns any error encountered.
  pub fn finish(&mut self) -> Result<(), Error> { unimplemented!() }

  /// Marks the list as non-exhaustive, indicating to the reader that there are some other elements that are not shown in the debug representation.
  pub fn finish_non_exhaustive(&mut self) -> Result<(), Error> { unimplemented!() }

  /// Returns the argument unchanged.
  pub fn from(t: T) -> T { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Use `std::fmt::DebugList::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::fmt::DebugList::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::fmt::DebugList::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
