use std::collections::hash_map::Entry;

/// A view into a single entry in a map, which may either be vacant or occupied.
impl Entry {

  /// Provides in-place mutable access to an occupied entry before any potential inserts into the map.
  pub fn and_modify(self, f: F) -> Selfwhere F: FnOnce(&mut V), { unimplemented!() }

  /// Use `std::collections::hash_map::Entry::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::collections::hash_map::Entry::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::collections::hash_map::Entry::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result { unimplemented!() }

  /// Returns the argument unchanged.
  pub fn from(t: T) -> T { unimplemented!() }

  /// Sets the value of the entry, and returns an OccupiedEntry.
  pub fn insert_entry(self, value: V) -> OccupiedEntry<'a, K, V, A> { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Returns a reference to this entry’s key.
  pub fn key(&self) -> &K { unimplemented!() }

  /// Ensures a value is in the entry by inserting the default value if empty, and returns a mutable reference to the value in the entry.
  pub fn or_default(self) -> &'a mut V { unimplemented!() }

  /// Ensures a value is in the entry by inserting the default if empty, and returns a mutable reference to the value in the entry.
  pub fn or_insert(self, default: V) -> &'a mut V { unimplemented!() }

  /// Use `std::collections::hash_map::Entry::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::collections::hash_map::Entry::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::collections::hash_map::Entry::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
