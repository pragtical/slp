use std::fmt::DebugMap;

/// A struct to help with fmt::Debug implementations.
impl DebugMap {

  /// Use `std::fmt::DebugMap::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::fmt::DebugMap::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Adds the contents of an iterator of entries to the map output.
  pub fn entries(&mut self, entries: I) -> &mut DebugMap<'a, 'b>where K: Debug, V: Debug, I: IntoIterator<Item = (K, V)>, { unimplemented!() }

  /// Adds a new entry to the map output.
  pub fn entry( &mut self, key: &dyn Debug, value: &dyn Debug, ) -> &mut DebugMap<'a, 'b> { unimplemented!() }

  /// Finishes output and returns any error encountered.
  pub fn finish(&mut self) -> Result<(), Error> { unimplemented!() }

  /// Marks the map as non-exhaustive, indicating to the reader that there are some other entries that are not shown in the debug representation.
  pub fn finish_non_exhaustive(&mut self) -> Result<(), Error> { unimplemented!() }

  /// Returns the argument unchanged.
  pub fn from(t: T) -> T { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Adds the key part of a new entry to the map output.
  pub fn key(&mut self, key: &dyn Debug) -> &mut DebugMap<'a, 'b> { unimplemented!() }

  /// Adds the key part of a new entry to the map output.
  pub fn key_with(&mut self, key_fmt: F) -> &mut DebugMap<'a, 'b>where F: FnOnce(&mut Formatter<'_>) -> Result<(), Error>, { unimplemented!() }

  /// Use `std::fmt::DebugMap::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::fmt::DebugMap::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::fmt::DebugMap::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

  /// Adds the value part of a new entry to the map output.
  pub fn value(&mut self, value: &dyn Debug) -> &mut DebugMap<'a, 'b> { unimplemented!() }

  /// Adds the value part of a new entry to the map output.
  pub fn value_with(&mut self, value_fmt: F) -> &mut DebugMap<'a, 'b>where F: FnOnce(&mut Formatter<'_>) -> Result<(), Error>, { unimplemented!() }

}
