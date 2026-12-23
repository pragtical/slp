use std::collections::btree_set::Cursor;

/// A cursor over a BTreeSet.
impl Cursor {

  /// Use `std::collections::btree_set::Cursor::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::collections::btree_set::Cursor::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::collections::btree_set::Cursor::clone(&self)` to obtain `Cursor<'a, K>`.
  pub fn clone(&self) -> Cursor<'a, K> { unimplemented!() }

  /// Use `std::collections::btree_set::Cursor::clone_from(&mut self, source: &Self)` to obtain `()`.
  pub fn clone_from(&mut self, source: &Self) -> () { unimplemented!() }

  /// Use `std::collections::btree_set::Cursor::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `std::collections::btree_set::Cursor::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Use `std::collections::btree_set::Cursor::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Returns the argument unchanged.
  pub fn from(t: T) -> T { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Advances the cursor to the next gap, returning the element that it moved over.
  pub fn next(&mut self) -> Option<&'a K> { unimplemented!() }

  /// Returns a reference to next element without moving the cursor.
  pub fn peek_next(&self) -> Option<&'a K> { unimplemented!() }

  /// Returns a reference to the previous element without moving the cursor.
  pub fn peek_prev(&self) -> Option<&'a K> { unimplemented!() }

  /// Advances the cursor to the previous gap, returning the element that it moved over.
  pub fn prev(&mut self) -> Option<&'a K> { unimplemented!() }

  /// Use `std::collections::btree_set::Cursor::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Use `std::collections::btree_set::Cursor::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::collections::btree_set::Cursor::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::collections::btree_set::Cursor::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
