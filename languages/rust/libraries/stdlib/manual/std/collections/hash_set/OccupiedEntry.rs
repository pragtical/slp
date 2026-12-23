use std::collections::hash_set::OccupiedEntry;

/// A view into an occupied entry in a HashSet. It is part of the Entry enum.
impl OccupiedEntry {

  /// Use `std::collections::hash_set::OccupiedEntry::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::collections::hash_set::OccupiedEntry::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::collections::hash_set::OccupiedEntry::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result { unimplemented!() }

  /// Returns the argument unchanged.
  pub fn from(t: T) -> T { unimplemented!() }

  /// Gets a reference to the value in the entry.
  pub fn get(&self) -> &T { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Takes the value out of the entry, and returns it. Keeps the allocated memory for reuse.
  pub fn remove(self) -> T { unimplemented!() }

  /// Use `std::collections::hash_set::OccupiedEntry::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::collections::hash_set::OccupiedEntry::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::collections::hash_set::OccupiedEntry::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
