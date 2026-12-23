use std::collections::hash_map::OccupiedEntry;

/// A view into an occupied entry in a HashMap. It is part of the Entry enum.
impl OccupiedEntry {

  /// Use `std::collections::hash_map::OccupiedEntry::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::collections::hash_map::OccupiedEntry::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::collections::hash_map::OccupiedEntry::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result { unimplemented!() }

  /// Returns the argument unchanged.
  pub fn from(t: T) -> T { unimplemented!() }

  /// Gets a reference to the value in the entry.
  pub fn get(&self) -> &V { unimplemented!() }

  /// Gets a mutable reference to the value in the entry.
  pub fn get_mut(&mut self) -> &mut V { unimplemented!() }

  /// Sets the value of the entry, and returns the entry’s old value.
  pub fn insert(&mut self, value: V) -> V { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Converts the OccupiedEntry into a mutable reference to the value in the entry with a lifetime bound to the map itself.
  pub fn into_mut(self) -> &'a mut V { unimplemented!() }

  /// Gets a reference to the key in the entry.
  pub fn key(&self) -> &K { unimplemented!() }

  /// Takes the value out of the entry, and returns it.
  pub fn remove(self) -> V { unimplemented!() }

  /// Take the ownership of the key and value from the map.
  pub fn remove_entry(self) -> (K, V) { unimplemented!() }

  /// Use `std::collections::hash_map::OccupiedEntry::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::collections::hash_map::OccupiedEntry::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::collections::hash_map::OccupiedEntry::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
