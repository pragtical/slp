use std::collections::linked_list::Cursor;

/// A cursor over a LinkedList.
impl Cursor {

  /// Provides a reference to the cursor’s parent list.
  pub fn as_list(&self) -> &'a LinkedList<T, A> { unimplemented!() }

  /// Provides a reference to the back element of the cursor’s parent list, or None if the list is empty.
  pub fn back(&self) -> Option<&'a T> { unimplemented!() }

  /// Use `std::collections::linked_list::Cursor::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::collections::linked_list::Cursor::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::collections::linked_list::Cursor::clone(&self)` to obtain `Cursor<'_, T, A>`.
  pub fn clone(&self) -> Cursor<'_, T, A> { unimplemented!() }

  /// Use `std::collections::linked_list::Cursor::clone_from(&mut self, source: &Self)` to obtain `()`.
  pub fn clone_from(&mut self, source: &Self) -> () { unimplemented!() }

  /// Use `std::collections::linked_list::Cursor::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `std::collections::linked_list::Cursor::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Returns a reference to the element that the cursor is currently pointing to.
  pub fn current(&self) -> Option<&'a T> { unimplemented!() }

  /// Use `std::collections::linked_list::Cursor::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Returns the argument unchanged.
  pub fn from(t: T) -> T { unimplemented!() }

  /// Provides a reference to the front element of the cursor’s parent list, or None if the list is empty.
  pub fn front(&self) -> Option<&'a T> { unimplemented!() }

  /// Returns the cursor position index within the LinkedList.
  pub fn index(&self) -> Option<usize> { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Moves the cursor to the next element of the LinkedList.
  pub fn move_next(&mut self) -> () { unimplemented!() }

  /// Moves the cursor to the previous element of the LinkedList.
  pub fn move_prev(&mut self) -> () { unimplemented!() }

  /// Returns a reference to the next element.
  pub fn peek_next(&self) -> Option<&'a T> { unimplemented!() }

  /// Returns a reference to the previous element.
  pub fn peek_prev(&self) -> Option<&'a T> { unimplemented!() }

  /// Use `std::collections::linked_list::Cursor::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Use `std::collections::linked_list::Cursor::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::collections::linked_list::Cursor::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::collections::linked_list::Cursor::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
