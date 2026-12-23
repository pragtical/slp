use std::collections::linked_list::CursorMut;

/// A cursor over a LinkedList with editing operations.
impl CursorMut {

  /// Returns a read-only cursor pointing to the current element.
  pub fn as_cursor(&self) -> Cursor<'_, T, A> { unimplemented!() }

  /// Provides a read-only reference to the cursor’s parent list.
  pub fn as_list(&self) -> &LinkedList<T, A> { unimplemented!() }

  /// Provides a reference to the back element of the cursor’s parent list, or None if the list is empty.
  pub fn back(&self) -> Option<&T> { unimplemented!() }

  /// Provides a mutable reference to back element of the cursor’s parent list, or None if the list is empty.
  pub fn back_mut(&mut self) -> Option<&mut T> { unimplemented!() }

  /// Use `std::collections::linked_list::CursorMut::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::collections::linked_list::CursorMut::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Returns a reference to the element that the cursor is currently pointing to.
  pub fn current(&mut self) -> Option<&mut T> { unimplemented!() }

  /// Use `std::collections::linked_list::CursorMut::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Returns the argument unchanged.
  pub fn from(t: T) -> T { unimplemented!() }

  /// Provides a reference to the front element of the cursor’s parent list, or None if the list is empty.
  pub fn front(&self) -> Option<&T> { unimplemented!() }

  /// Provides a mutable reference to the front element of the cursor’s parent list, or None if the list is empty.
  pub fn front_mut(&mut self) -> Option<&mut T> { unimplemented!() }

  /// Returns the cursor position index within the LinkedList.
  pub fn index(&self) -> Option<usize> { unimplemented!() }

  /// Inserts a new element into the LinkedList after the current one.
  pub fn insert_after(&mut self, item: T) -> () { unimplemented!() }

  /// Inserts a new element into the LinkedList before the current one.
  pub fn insert_before(&mut self, item: T) -> () { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Moves the cursor to the next element of the LinkedList.
  pub fn move_next(&mut self) -> () { unimplemented!() }

  /// Moves the cursor to the previous element of the LinkedList.
  pub fn move_prev(&mut self) -> () { unimplemented!() }

  /// Returns a reference to the next element.
  pub fn peek_next(&mut self) -> Option<&mut T> { unimplemented!() }

  /// Returns a reference to the previous element.
  pub fn peek_prev(&mut self) -> Option<&mut T> { unimplemented!() }

  /// Removes the last element from the cursor’s parent list and returns it, or None if the list is empty. The element the cursor points to remains unchanged, unless it was pointing to the back element. In that case, it points to the “ghost” element.
  pub fn pop_back(&mut self) -> Option<T> { unimplemented!() }

  /// Removes the first element from the cursor’s parent list and returns it, or None if the list is empty. The element the cursor points to remains unchanged, unless it was pointing to the front element. In that case, it points to the new front element.
  pub fn pop_front(&mut self) -> Option<T> { unimplemented!() }

  /// Appends an element to the back of the cursor’s parent list. The node that the cursor points to is unchanged, even if it is the “ghost” node.
  pub fn push_back(&mut self, elt: T) -> () { unimplemented!() }

  /// Appends an element to the front of the cursor’s parent list. The node that the cursor points to is unchanged, even if it is the “ghost” node.
  pub fn push_front(&mut self, elt: T) -> () { unimplemented!() }

  /// Removes the current element from the LinkedList.
  pub fn remove_current(&mut self) -> Option<T> { unimplemented!() }

  /// Removes the current element from the LinkedList without deallocating the list node.
  pub fn remove_current_as_list(&mut self) -> Option<LinkedList<T, A>>where A: AllocatorClone, { unimplemented!() }

  /// Inserts the elements from the given LinkedList after the current one.
  pub fn splice_after(&mut self, list: LinkedList<T>) -> () { unimplemented!() }

  /// Inserts the elements from the given LinkedList before the current one.
  pub fn splice_before(&mut self, list: LinkedList<T>) -> () { unimplemented!() }

  /// Splits the list into two after the current element. This will return a new list consisting of everything after the cursor, with the original list retaining everything before.
  pub fn split_after(&mut self) -> LinkedList<T, A>where A: AllocatorClone, { unimplemented!() }

  /// Splits the list into two before the current element. This will return a new list consisting of everything before the cursor, with the original list retaining everything after.
  pub fn split_before(&mut self) -> LinkedList<T, A>where A: AllocatorClone, { unimplemented!() }

  /// Use `std::collections::linked_list::CursorMut::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::collections::linked_list::CursorMut::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::collections::linked_list::CursorMut::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
