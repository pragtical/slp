use std::collections::hash_set::Entry;

/// A view into a single entry in a set, which may either be vacant or occupied.
impl Entry {

  /// Use `std::collections::hash_set::Entry::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::collections::hash_set::Entry::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::collections::hash_set::Entry::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result { unimplemented!() }

  /// Returns the argument unchanged.
  pub fn from(t: T) -> T { unimplemented!() }

  /// Returns a reference to this entry’s value.
  pub fn get(&self) -> &T { unimplemented!() }

  /// Sets the value of the entry, and returns an OccupiedEntry.
  pub fn insert(self) -> OccupiedEntry<'a, T, S, A>where T: Hash, S: BuildHasher, { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Ensures a value is in the entry by inserting if it was vacant.
  pub fn or_insert(self) -> () { unimplemented!() }

  /// Use `std::collections::hash_set::Entry::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::collections::hash_set::Entry::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::collections::hash_set::Entry::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
