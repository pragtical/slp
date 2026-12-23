use std::collections::btree_map::CursorMut;

/// A cursor over a BTreeMap with editing operations.
impl CursorMut {

  /// Returns a read-only cursor pointing to the same location as the CursorMut.
  pub fn as_cursor(&self) -> Cursor<'_, K, V> { unimplemented!() }

  /// Use `std::collections::btree_map::CursorMut::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::collections::btree_map::CursorMut::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::collections::btree_map::CursorMut::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Returns the argument unchanged.
  pub fn from(t: T) -> T { unimplemented!() }

  /// Inserts a new key-value pair into the map in the gap that the cursor is currently pointing to.
  pub fn insert_after( &mut self, key: K, value: V, ) -> Result<(), UnorderedKeyError> { unimplemented!() }

  /// Inserts a new key-value pair into the map in the gap that the cursor is currently pointing to.
  pub fn insert_after_unchecked(&mut self, key: K, value: V) -> () { unimplemented!() }

  /// Inserts a new key-value pair into the map in the gap that the cursor is currently pointing to.
  pub fn insert_before( &mut self, key: K, value: V, ) -> Result<(), UnorderedKeyError> { unimplemented!() }

  /// Inserts a new key-value pair into the map in the gap that the cursor is currently pointing to.
  pub fn insert_before_unchecked(&mut self, key: K, value: V) -> () { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Advances the cursor to the next gap, returning the key and value of the element that it moved over.
  pub fn next(&mut self) -> Option<(&K, &mut V)> { unimplemented!() }

  /// Returns a reference to the key and value of the next element without moving the cursor.
  pub fn peek_next(&mut self) -> Option<(&K, &mut V)> { unimplemented!() }

  /// Returns a reference to the key and value of the previous element without moving the cursor.
  pub fn peek_prev(&mut self) -> Option<(&K, &mut V)> { unimplemented!() }

  /// Advances the cursor to the previous gap, returning the key and value of the element that it moved over.
  pub fn prev(&mut self) -> Option<(&K, &mut V)> { unimplemented!() }

  /// Removes the next element from the BTreeMap.
  pub fn remove_next(&mut self) -> Option<(K, V)> { unimplemented!() }

  /// Removes the preceding element from the BTreeMap.
  pub fn remove_prev(&mut self) -> Option<(K, V)> { unimplemented!() }

  /// Use `std::collections::btree_map::CursorMut::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::collections::btree_map::CursorMut::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::collections::btree_map::CursorMut::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

  /// Converts the cursor into a CursorMutKey, which allows mutating the key of elements in the tree.
  pub fn with_mutable_key(self) -> CursorMutKey<'a, K, V, A> { unimplemented!() }

}
