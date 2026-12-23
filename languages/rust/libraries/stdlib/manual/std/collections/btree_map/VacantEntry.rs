use std::collections::btree_map::VacantEntry;

/// A view into a vacant entry in a BTreeMap. It is part of the Entry enum.
impl VacantEntry {

  /// Use `std::collections::btree_map::VacantEntry::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::collections::btree_map::VacantEntry::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::collections::btree_map::VacantEntry::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Returns the argument unchanged.
  pub fn from(t: T) -> T { unimplemented!() }

  /// Sets the value of the entry with the VacantEntry’s key, and returns a mutable reference to it.
  pub fn insert(self, value: V) -> &'a mut V { unimplemented!() }

  /// Sets the value of the entry with the VacantEntry’s key, and returns an OccupiedEntry.
  pub fn insert_entry(self, value: V) -> OccupiedEntry<'a, K, V, A> { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Take ownership of the key.
  pub fn into_key(self) -> K { unimplemented!() }

  /// Gets a reference to the key that would be used when inserting a value through the VacantEntry.
  pub fn key(&self) -> &K { unimplemented!() }

  /// Use `std::collections::btree_map::VacantEntry::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::collections::btree_map::VacantEntry::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::collections::btree_map::VacantEntry::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
