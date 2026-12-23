use std::collections::btree_set::VacantEntry;

/// A view into a vacant entry in a BTreeSet. It is part of the Entry enum.
impl VacantEntry {

  /// Use `std::collections::btree_set::VacantEntry::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::collections::btree_set::VacantEntry::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::collections::btree_set::VacantEntry::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Returns the argument unchanged.
  pub fn from(t: T) -> T { unimplemented!() }

  /// Gets a reference to the value that would be used when inserting through the VacantEntry.
  pub fn get(&self) -> &T { unimplemented!() }

  /// Sets the value of the entry with the VacantEntry’s value.
  pub fn insert(self) -> () { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Take ownership of the value.
  pub fn into_value(self) -> T { unimplemented!() }

  /// Use `std::collections::btree_set::VacantEntry::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::collections::btree_set::VacantEntry::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::collections::btree_set::VacantEntry::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
