use std::collections::linked_list::LinkedList;

/// A doubly-linked list with owned nodes.
impl LinkedList {

  /// Moves all elements from other to the end of the list.
  pub fn append(&mut self, other: &mut LinkedList<T>) -> () { unimplemented!() }

  /// Provides a reference to the back element, or None if the list is empty.
  pub fn back(&self) -> Option<&T> { unimplemented!() }

  /// Provides a mutable reference to the back element, or None if the list is empty.
  pub fn back_mut(&mut self) -> Option<&mut T> { unimplemented!() }

  /// Use `std::collections::linked_list::LinkedList::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::collections::linked_list::LinkedList::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::collections::linked_list::LinkedList::clamp(self, min: Self, max: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn clamp(self, min: Self, max: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::collections::linked_list::LinkedList::clamp_to(self, range: R)` to obtain `Selfwhere Self: Sized, R: ClampBounds<Self>,`.
  pub fn clamp_to(self, range: R) -> Selfwhere Self: Sized, R: ClampBounds<Self>, { unimplemented!() }

  /// Removes all elements from the LinkedList.
  pub fn clear(&mut self) -> () { unimplemented!() }

  /// Use `std::collections::linked_list::LinkedList::clone(&self)` to obtain `LinkedList<T, A>`.
  pub fn clone(&self) -> LinkedList<T, A> { unimplemented!() }

  /// Overwrites the contents of self with a clone of the contents of source.
  pub fn clone_from(&mut self, source: &LinkedList<T, A>) -> () { unimplemented!() }

  /// Use `std::collections::linked_list::LinkedList::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `std::collections::linked_list::LinkedList::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Use `std::collections::linked_list::LinkedList::cmp(&self, other: &LinkedList<T, A>)` to obtain `Ordering`.
  pub fn cmp(&self, other: &LinkedList<T, A>) -> Ordering { unimplemented!() }

  /// Returns true if the LinkedList contains an element equal to the given value.
  pub fn contains(&self, x: &T) -> boolwhere T: PartialEq, { unimplemented!() }

  /// Provides a cursor at the back element.
  pub fn cursor_back(&self) -> Cursor<'_, T, A> { unimplemented!() }

  /// Provides a cursor with editing operations at the back element.
  pub fn cursor_back_mut(&mut self) -> CursorMut<'_, T, A> { unimplemented!() }

  /// Provides a cursor at the front element.
  pub fn cursor_front(&self) -> Cursor<'_, T, A> { unimplemented!() }

  /// Provides a cursor with editing operations at the front element.
  pub fn cursor_front_mut(&mut self) -> CursorMut<'_, T, A> { unimplemented!() }

  /// Creates an empty LinkedList<T>.
  pub fn default() -> LinkedList<T> { unimplemented!() }

  /// Use `std::collections::linked_list::LinkedList::drop(&mut self)` to obtain `()`.
  pub fn drop(&mut self) -> () { unimplemented!() }

  /// Use `std::collections::linked_list::LinkedList::eq(&self, other: &LinkedList<T, A>)` to obtain `bool`.
  pub fn eq(&self, other: &LinkedList<T, A>) -> bool { unimplemented!() }

  /// Use `std::collections::linked_list::LinkedList::extend(&mut self, iter: I)` to obtain `()`.
  pub fn extend(&mut self, iter: I) -> () { unimplemented!() }

  /// Use `std::collections::linked_list::LinkedList::extend_one(&mut self, _: &'a T)` to obtain `()`.
  pub fn extend_one(&mut self, _: &'a T) -> () { unimplemented!() }

  /// Use `std::collections::linked_list::LinkedList::extend_reserve(&mut self, additional: usize)` to obtain `()`.
  pub fn extend_reserve(&mut self, additional: usize) -> () { unimplemented!() }

  /// Creates an iterator which uses a closure to determine if an element should be removed.
  pub fn extract_if(&mut self, filter: F) -> ExtractIf<'_, T, F, A> ⓘwhere F: FnMut(&mut T) -> bool, { unimplemented!() }

  /// Use `std::collections::linked_list::LinkedList::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Converts a [T; N] into a LinkedList<T>.
  pub fn from(arr: [T; N]) -> LinkedList<T> { unimplemented!() }

  /// Use `std::collections::linked_list::LinkedList::from_iter(iter: I)` to obtain `LinkedList<T>where I: IntoIterator<Item = T>,`.
  pub fn from_iter(iter: I) -> LinkedList<T>where I: IntoIterator<Item = T>, { unimplemented!() }

  /// Provides a reference to the front element, or None if the list is empty.
  pub fn front(&self) -> Option<&T> { unimplemented!() }

  /// Provides a mutable reference to the front element, or None if the list is empty.
  pub fn front_mut(&mut self) -> Option<&mut T> { unimplemented!() }

  /// Use `std::collections::linked_list::LinkedList::ge(&self, other: &Rhs)` to obtain `bool`.
  pub fn ge(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::collections::linked_list::LinkedList::gt(&self, other: &Rhs)` to obtain `bool`.
  pub fn gt(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::collections::linked_list::LinkedList::hash(&self, state: &mut H)` to obtain `()`.
  pub fn hash(&self, state: &mut H) -> () { unimplemented!() }

  /// Use `std::collections::linked_list::LinkedList::hash_slice(data: &[Self], state: &mut H)` to obtain `()`.
  pub fn hash_slice(data: &[Self], state: &mut H) -> () { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Consumes the list into an iterator yielding elements by value.
  pub fn into_iter(self) -> IntoIter<T, A> ⓘ { unimplemented!() }

  /// Returns true if the LinkedList is empty.
  pub fn is_empty(&self) -> bool { unimplemented!() }

  /// Provides a forward iterator.
  pub fn iter(&self) -> Iter<'_, T> ⓘ { unimplemented!() }

  /// Provides a forward iterator with mutable references.
  pub fn iter_mut(&mut self) -> IterMut<'_, T> ⓘ { unimplemented!() }

  /// Use `std::collections::linked_list::LinkedList::le(&self, other: &Rhs)` to obtain `bool`.
  pub fn le(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Returns the length of the LinkedList.
  pub fn len(&self) -> usize { unimplemented!() }

  /// Use `std::collections::linked_list::LinkedList::lt(&self, other: &Rhs)` to obtain `bool`.
  pub fn lt(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::collections::linked_list::LinkedList::max(self, other: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn max(self, other: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::collections::linked_list::LinkedList::min(self, other: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn min(self, other: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::collections::linked_list::LinkedList::ne(&self, other: &LinkedList<T, A>)` to obtain `bool`.
  pub fn ne(&self, other: &LinkedList<T, A>) -> bool { unimplemented!() }

  /// Creates an empty LinkedList.
  pub fn new() -> LinkedList<T> { unimplemented!() }

  /// Constructs an empty LinkedList<T, A>.
  pub fn new_in(alloc: A) -> LinkedList<T, A> { unimplemented!() }

  /// Use `std::collections::linked_list::LinkedList::partial_cmp(&self, other: &LinkedList<T, A>)` to obtain `Option<Ordering>`.
  pub fn partial_cmp(&self, other: &LinkedList<T, A>) -> Option<Ordering> { unimplemented!() }

  /// Use `std::collections::linked_list::LinkedList::pin_drop(self: Pin<&mut Self>)` to obtain `()`.
  pub fn pin_drop(self: Pin<&mut Self>) -> () { unimplemented!() }

  /// Removes the last element from a list and returns it, or None if it is empty.
  pub fn pop_back(&mut self) -> Option<T> { unimplemented!() }

  /// Removes the first element and returns it, or None if the list is empty.
  pub fn pop_front(&mut self) -> Option<T> { unimplemented!() }

  /// Adds an element to the back of the list.
  pub fn push_back(&mut self, elt: T) -> () { unimplemented!() }

  /// Adds an element to the back of the list, returning a reference to it.
  pub fn push_back_mut(&mut self, elt: T) -> &mut T { unimplemented!() }

  /// Adds an element to the front of the list.
  pub fn push_front(&mut self, elt: T) -> () { unimplemented!() }

  /// Adds an element to the front of the list, returning a reference to it.
  pub fn push_front_mut(&mut self, elt: T) -> &mut T { unimplemented!() }

  /// Removes the element at the given index and returns it.
  pub fn remove(&mut self, at: usize) -> T { unimplemented!() }

  /// Retains only the elements specified by the predicate.
  pub fn retain(&mut self, f: F) -> () { unimplemented!() }

  /// Splits the list into two at the given index. Returns everything after the given index, including the index.
  pub fn split_off(&mut self, at: usize) -> LinkedList<T, A>where A: AllocatorClone, { unimplemented!() }

  /// Use `std::collections::linked_list::LinkedList::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Use `std::collections::linked_list::LinkedList::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::collections::linked_list::LinkedList::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::collections::linked_list::LinkedList::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
