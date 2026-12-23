use std::collections::btree_set::CursorMut;

/// A cursor over a BTreeSet with editing operations.
impl CursorMut {

  /// Returns a read-only cursor pointing to the same location as the CursorMut.
  pub fn as_cursor(&self) -> Cursor<'_, T> { unimplemented!() }

  /// Use `std::collections::btree_set::CursorMut::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::collections::btree_set::CursorMut::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::collections::btree_set::CursorMut::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Returns the argument unchanged.
  pub fn from(t: T) -> T { unimplemented!() }

  /// Inserts a new element into the set in the gap that the cursor is currently pointing to.
  pub fn insert_after(&mut self, value: T) -> Result<(), UnorderedKeyError> { unimplemented!() }

  /// Inserts a new element into the set in the gap that the cursor is currently pointing to.
  pub fn insert_after_unchecked(&mut self, value: T) -> () { unimplemented!() }

  /// Inserts a new element into the set in the gap that the cursor is currently pointing to.
  pub fn insert_before(&mut self, value: T) -> Result<(), UnorderedKeyError> { unimplemented!() }

  /// Inserts a new element into the set in the gap that the cursor is currently pointing to.
  pub fn insert_before_unchecked(&mut self, value: T) -> () { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Advances the cursor to the next gap, returning the element that it moved over.
  pub fn next(&mut self) -> Option<&T> { unimplemented!() }

  /// Returns a reference to the next element without moving the cursor.
  pub fn peek_next(&mut self) -> Option<&T> { unimplemented!() }

  /// Returns a reference to the previous element without moving the cursor.
  pub fn peek_prev(&mut self) -> Option<&T> { unimplemented!() }

  /// Advances the cursor to the previous gap, returning the element that it moved over.
  pub fn prev(&mut self) -> Option<&T> { unimplemented!() }

  /// Removes the next element from the BTreeSet.
  pub fn remove_next(&mut self) -> Option<T> { unimplemented!() }

  /// Removes the preceding element from the BTreeSet.
  pub fn remove_prev(&mut self) -> Option<T> { unimplemented!() }

  /// Use `std::collections::btree_set::CursorMut::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::collections::btree_set::CursorMut::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::collections::btree_set::CursorMut::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

  /// Converts the cursor into a CursorMutKey, which allows mutating elements in the tree.
  pub fn with_mutable_key(self) -> CursorMutKey<'a, T, A> { unimplemented!() }

}
