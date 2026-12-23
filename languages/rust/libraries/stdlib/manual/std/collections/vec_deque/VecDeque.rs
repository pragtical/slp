use std::collections::vec_deque::VecDeque;

/// A double-ended queue implemented with a growable ring buffer.
impl VecDeque {

  /// Returns a reference to the underlying allocator.
  pub fn allocator(&self) -> &A { unimplemented!() }

  /// Moves all the elements of other into self, leaving other empty.
  pub fn append(&mut self, other: &mut VecDeque<T, A>) -> () { unimplemented!() }

  /// Returns a pair of slices which contain, in order, the contents of the deque.
  pub fn as_mut_slices(&mut self) -> (&mut [T], &mut [T]) { unimplemented!() }

  /// Returns a pair of slices which contain, in order, the contents of the deque.
  pub fn as_slices(&self) -> (&[T], &[T]) { unimplemented!() }

  /// Provides a reference to the back element, or None if the deque is empty.
  pub fn back(&self) -> Option<&T> { unimplemented!() }

  /// Provides a mutable reference to the back element, or None if the deque is empty.
  pub fn back_mut(&mut self) -> Option<&mut T> { unimplemented!() }

  /// Binary searches this VecDeque for a given element. If the VecDeque is not sorted, the returned result is unspecified and meaningless.
  pub fn binary_search(&self, x: &T) -> Result<usize, usize>where T: Ord, { unimplemented!() }

  /// Binary searches this VecDeque with a comparator function.
  pub fn binary_search_by(&'a self, f: F) -> Result<usize, usize>where F: FnMut(&'a T) -> Ordering, { unimplemented!() }

  /// Binary searches this VecDeque with a key extraction function.
  pub fn binary_search_by_key( &'a self, b: &B, f: F, ) -> Result<usize, usize>where F: FnMut(&'a T) -> B, B: Ord, { unimplemented!() }

  /// Use `std::collections::vec_deque::VecDeque::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::collections::vec_deque::VecDeque::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::collections::vec_deque::VecDeque::by_ref(&mut self)` to obtain `&mut Selfwhere Self: Sized,`.
  pub fn by_ref(&mut self) -> &mut Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::collections::vec_deque::VecDeque::bytes(self)` to obtain `Bytes<Self> ⓘwhere Self: Sized,`.
  pub fn bytes(self) -> Bytes<Self> ⓘwhere Self: Sized, { unimplemented!() }

  /// Returns the number of elements the deque can hold without reallocating.
  pub fn capacity(&self) -> usize { unimplemented!() }

  /// Use `std::collections::vec_deque::VecDeque::chain(self, next: R)` to obtain `Chain<Self, R> ⓘwhere R: Read, Self: Sized,`.
  pub fn chain(self, next: R) -> Chain<Self, R> ⓘwhere R: Read, Self: Sized, { unimplemented!() }

  /// Use `std::collections::vec_deque::VecDeque::clamp(self, min: Self, max: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn clamp(self, min: Self, max: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::collections::vec_deque::VecDeque::clamp_to(self, range: R)` to obtain `Selfwhere Self: Sized, R: ClampBounds<Self>,`.
  pub fn clamp_to(self, range: R) -> Selfwhere Self: Sized, R: ClampBounds<Self>, { unimplemented!() }

  /// Clears the deque, removing all values.
  pub fn clear(&mut self) -> () { unimplemented!() }

  /// Use `std::collections::vec_deque::VecDeque::clone(&self)` to obtain `VecDeque<T, A>`.
  pub fn clone(&self) -> VecDeque<T, A> { unimplemented!() }

  /// Overwrites the contents of self with a clone of the contents of source.
  pub fn clone_from(&mut self, source: &VecDeque<T, A>) -> () { unimplemented!() }

  /// Use `std::collections::vec_deque::VecDeque::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `std::collections::vec_deque::VecDeque::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Use `std::collections::vec_deque::VecDeque::cmp(&self, other: &VecDeque<T, A>)` to obtain `Ordering`.
  pub fn cmp(&self, other: &VecDeque<T, A>) -> Ordering { unimplemented!() }

  /// Use `std::collections::vec_deque::VecDeque::consume(&mut self, amt: usize)` to obtain `()`.
  pub fn consume(&mut self, amt: usize) -> () { unimplemented!() }

  /// Returns true if the deque contains an element equal to the given value.
  pub fn contains(&self, x: &T) -> boolwhere T: PartialEq, { unimplemented!() }

  /// Creates an empty deque.
  pub fn default() -> VecDeque<T> { unimplemented!() }

  /// Removes the specified range from the deque in bulk, returning all removed elements as an iterator. If the iterator is dropped before being fully consumed, it drops the remaining removed elements.
  pub fn drain(&mut self, range: R) -> Drain<'_, T, A> ⓘwhere R: RangeBounds<usize>, { unimplemented!() }

  /// Use `std::collections::vec_deque::VecDeque::drop(&mut self)` to obtain `()`.
  pub fn drop(&mut self) -> () { unimplemented!() }

  /// Use `std::collections::vec_deque::VecDeque::eq(&self, other: &VecDeque<T, A>)` to obtain `bool`.
  pub fn eq(&self, other: &VecDeque<T, A>) -> bool { unimplemented!() }

  /// Use `std::collections::vec_deque::VecDeque::extend(&mut self, iter: I)` to obtain `()`.
  pub fn extend(&mut self, iter: I) -> () { unimplemented!() }

  /// Clones the elements at the range src and appends them to the end.
  pub fn extend_from_within(&mut self, src: R) -> () { unimplemented!() }

  /// Prepends all contents of the iterator to the front of the deque, as if push_front was called repeatedly with the values yielded by the iterator.
  pub fn extend_front(&mut self, iter: I) -> () { unimplemented!() }

  /// Use `std::collections::vec_deque::VecDeque::extend_one(&mut self, _: &'a T)` to obtain `()`.
  pub fn extend_one(&mut self, _: &'a T) -> () { unimplemented!() }

  /// Use `std::collections::vec_deque::VecDeque::extend_reserve(&mut self, additional: usize)` to obtain `()`.
  pub fn extend_reserve(&mut self, additional: usize) -> () { unimplemented!() }

  /// Creates an iterator which uses a closure to determine if an element in the range should be removed.
  pub fn extract_if( &mut self, range: R, filter: F, ) -> ExtractIf<'_, T, F, A> ⓘwhere F: FnMut(&mut T) -> bool, R: RangeBounds<usize>, { unimplemented!() }

  /// Returns the contents of the “front” slice as returned by as_slices. If the contained byte slices of the VecDeque are discontiguous, multiple calls to fill_buf will be needed to read the entire content.
  pub fn fill_buf(&mut self) -> Result<&[u8], Error> { unimplemented!() }

  /// Use `std::collections::vec_deque::VecDeque::flush(&mut self)` to obtain `Result<(), Error>`.
  pub fn flush(&mut self) -> Result<(), Error> { unimplemented!() }

  /// Use `std::collections::vec_deque::VecDeque::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Turn a Vec<T> into a VecDeque<T>.
  pub fn from(other: Vec<T, A>) -> VecDeque<T, A> { unimplemented!() }

  /// Use `std::collections::vec_deque::VecDeque::from_iter(iter: I)` to obtain `VecDeque<T>where I: IntoIterator<Item = T>,`.
  pub fn from_iter(iter: I) -> VecDeque<T>where I: IntoIterator<Item = T>, { unimplemented!() }

  /// Provides a reference to the front element, or None if the deque is empty.
  pub fn front(&self) -> Option<&T> { unimplemented!() }

  /// Provides a mutable reference to the front element, or None if the deque is empty.
  pub fn front_mut(&mut self) -> Option<&mut T> { unimplemented!() }

  /// Use `std::collections::vec_deque::VecDeque::ge(&self, other: &Rhs)` to obtain `bool`.
  pub fn ge(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Provides a reference to the element at the given index.
  pub fn get(&self, index: usize) -> Option<&T> { unimplemented!() }

  /// Provides a mutable reference to the element at the given index.
  pub fn get_mut(&mut self, index: usize) -> Option<&mut T> { unimplemented!() }

  /// Use `std::collections::vec_deque::VecDeque::gt(&self, other: &Rhs)` to obtain `bool`.
  pub fn gt(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::collections::vec_deque::VecDeque::has_data_left(&mut self)` to obtain `Result<bool, Error>`.
  pub fn has_data_left(&mut self) -> Result<bool, Error> { unimplemented!() }

  /// Use `std::collections::vec_deque::VecDeque::hash(&self, state: &mut H)` to obtain `()`.
  pub fn hash(&self, state: &mut H) -> () { unimplemented!() }

  /// Use `std::collections::vec_deque::VecDeque::hash_slice(data: &[Self], state: &mut H)` to obtain `()`.
  pub fn hash_slice(data: &[Self], state: &mut H) -> () { unimplemented!() }

  /// Use `std::collections::vec_deque::VecDeque::index(&self, index: usize)` to obtain `&T`.
  pub fn index(&self, index: usize) -> &T { unimplemented!() }

  /// Use `std::collections::vec_deque::VecDeque::index_mut(&mut self, index: usize)` to obtain `&mut T`.
  pub fn index_mut(&mut self, index: usize) -> &mut T { unimplemented!() }

  /// Inserts an element at index within the deque, shifting all elements with indices greater than or equal to index towards the back.
  pub fn insert(&mut self, index: usize, value: T) -> () { unimplemented!() }

  /// Inserts an element at index within the deque, shifting all elements with indices greater than or equal to index towards the back, and returning a reference to it.
  pub fn insert_mut(&mut self, index: usize, value: T) -> &mut T { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Consumes the deque into a front-to-back iterator yielding elements by value.
  pub fn into_iter(self) -> IntoIter<T, A> ⓘ { unimplemented!() }

  /// Returns true if the deque is empty.
  pub fn is_empty(&self) -> bool { unimplemented!() }

  /// Use `std::collections::vec_deque::VecDeque::is_read_vectored(&self)` to obtain `bool`.
  pub fn is_read_vectored(&self) -> bool { unimplemented!() }

  /// Use `std::collections::vec_deque::VecDeque::is_write_vectored(&self)` to obtain `bool`.
  pub fn is_write_vectored(&self) -> bool { unimplemented!() }

  /// Returns a front-to-back iterator.
  pub fn iter(&self) -> Iter<'_, T> ⓘ { unimplemented!() }

  /// Returns a front-to-back iterator that returns mutable references.
  pub fn iter_mut(&mut self) -> IterMut<'_, T> ⓘ { unimplemented!() }

  /// Use `std::collections::vec_deque::VecDeque::le(&self, other: &Rhs)` to obtain `bool`.
  pub fn le(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Returns the number of elements in the deque.
  pub fn len(&self) -> usize { unimplemented!() }

  /// Use `std::collections::vec_deque::VecDeque::lines(self)` to obtain `Lines<Self> ⓘwhere Self: Sized,`.
  pub fn lines(self) -> Lines<Self> ⓘwhere Self: Sized, { unimplemented!() }

  /// Use `std::collections::vec_deque::VecDeque::lt(&self, other: &Rhs)` to obtain `bool`.
  pub fn lt(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Rearranges the internal storage of this deque so it is one contiguous slice, which is then returned.
  pub fn make_contiguous(&mut self) -> &mut [T] { unimplemented!() }

  /// Use `std::collections::vec_deque::VecDeque::max(self, other: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn max(self, other: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::collections::vec_deque::VecDeque::min(self, other: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn min(self, other: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::collections::vec_deque::VecDeque::ne(&self, other: &Rhs)` to obtain `bool`.
  pub fn ne(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Creates an empty deque.
  pub fn new() -> VecDeque<T> { unimplemented!() }

  /// Creates an empty deque.
  pub fn new_in(alloc: A) -> VecDeque<T, A> { unimplemented!() }

  /// Use `std::collections::vec_deque::VecDeque::partial_cmp(&self, other: &VecDeque<T, A>)` to obtain `Option<Ordering>`.
  pub fn partial_cmp(&self, other: &VecDeque<T, A>) -> Option<Ordering> { unimplemented!() }

  /// Returns the index of the partition point according to the given predicate (the index of the first element of the second partition).
  pub fn partition_point(&self, pred: P) -> usizewhere P: FnMut(&T) -> bool, { unimplemented!() }

  /// Use `std::collections::vec_deque::VecDeque::pin_drop(self: Pin<&mut Self>)` to obtain `()`.
  pub fn pin_drop(self: Pin<&mut Self>) -> () { unimplemented!() }

  /// Removes the last element from the deque and returns it, or None if it is empty.
  pub fn pop_back(&mut self) -> Option<T> { unimplemented!() }

  /// Removes and returns the last element from the deque if the predicate returns true, or None if the predicate returns false or the deque is empty (the predicate will not be called in that case).
  pub fn pop_back_if( &mut self, predicate: impl FnOnce(&mut T) -> bool, ) -> Option<T> { unimplemented!() }

  /// Removes the first element and returns it, or None if the deque is empty.
  pub fn pop_front(&mut self) -> Option<T> { unimplemented!() }

  /// Removes and returns the first element from the deque if the predicate returns true, or None if the predicate returns false or the deque is empty (the predicate will not be called in that case).
  pub fn pop_front_if( &mut self, predicate: impl FnOnce(&mut T) -> bool, ) -> Option<T> { unimplemented!() }

  /// Prepends all contents of the iterator to the front of the deque. The order of the contents is preserved.
  pub fn prepend(&mut self, other: I) -> () { unimplemented!() }

  /// Clones the elements at the range src and prepends them to the front.
  pub fn prepend_from_within(&mut self, src: R) -> () { unimplemented!() }

  /// Appends an element to the back of the deque.
  pub fn push_back(&mut self, value: T) -> () { unimplemented!() }

  /// Appends an element to the back of the deque, returning a reference to it.
  pub fn push_back_mut(&mut self, value: T) -> &mut T { unimplemented!() }

  /// Prepends an element to the deque.
  pub fn push_front(&mut self, value: T) -> () { unimplemented!() }

  /// Prepends an element to the deque, returning a reference to it.
  pub fn push_front_mut(&mut self, value: T) -> &mut T { unimplemented!() }

  /// Creates an iterator that covers the specified range in the deque.
  pub fn range(&self, range: R) -> Iter<'_, T> ⓘwhere R: RangeBounds<usize>, { unimplemented!() }

  /// Creates an iterator that covers the specified mutable range in the deque.
  pub fn range_mut(&mut self, range: R) -> IterMut<'_, T> ⓘwhere R: RangeBounds<usize>, { unimplemented!() }

  /// Fill buf with the contents of the “front” slice as returned by as_slices. If the contained byte slices of the VecDeque are discontiguous, multiple calls to read will be needed to read the entire content.
  pub fn read(&mut self, buf: &mut [u8]) -> Result<usize, Error> { unimplemented!() }

  /// Use `std::collections::vec_deque::VecDeque::read_array(&mut self)` to obtain `Result<[u8`.
  pub fn read_array(&mut self) -> Result<[u8 { unimplemented!() }

  /// Use `std::collections::vec_deque::VecDeque::read_be(&mut self)` to obtain `Result<T, Error>where T: FromEndianBytes, Self: Sized,`.
  pub fn read_be(&mut self) -> Result<T, Error>where T: FromEndianBytes, Self: Sized, { unimplemented!() }

  /// Use `std::collections::vec_deque::VecDeque::read_buf(&mut self, cursor: BorrowedCursor<'_, u8>)` to obtain `Result<(), Error>`.
  pub fn read_buf(&mut self, cursor: BorrowedCursor<'_, u8>) -> Result<(), Error> { unimplemented!() }

  /// Use `std::collections::vec_deque::VecDeque::read_buf_exact( &mut self, cursor: BorrowedCursor<'_, u8>, )` to obtain `Result<(), Error>`.
  pub fn read_buf_exact( &mut self, cursor: BorrowedCursor<'_, u8>, ) -> Result<(), Error> { unimplemented!() }

  /// Use `std::collections::vec_deque::VecDeque::read_exact(&mut self, buf: &mut [u8])` to obtain `Result<(), Error>`.
  pub fn read_exact(&mut self, buf: &mut [u8]) -> Result<(), Error> { unimplemented!() }

  /// Use `std::collections::vec_deque::VecDeque::read_le(&mut self)` to obtain `Result<T, Error>where T: FromEndianBytes, Self: Sized,`.
  pub fn read_le(&mut self) -> Result<T, Error>where T: FromEndianBytes, Self: Sized, { unimplemented!() }

  /// Use `std::collections::vec_deque::VecDeque::read_line(&mut self, buf: &mut String)` to obtain `Result<usize, Error>`.
  pub fn read_line(&mut self, buf: &mut String) -> Result<usize, Error> { unimplemented!() }

  /// Use `std::collections::vec_deque::VecDeque::read_to_end(&mut self, buf: &mut Vec<u8>)` to obtain `Result<usize, Error>`.
  pub fn read_to_end(&mut self, buf: &mut Vec<u8>) -> Result<usize, Error> { unimplemented!() }

  /// Use `std::collections::vec_deque::VecDeque::read_to_string(&mut self, buf: &mut String)` to obtain `Result<usize, Error>`.
  pub fn read_to_string(&mut self, buf: &mut String) -> Result<usize, Error> { unimplemented!() }

  /// Use `std::collections::vec_deque::VecDeque::read_until(&mut self, byte: u8, buf: &mut Vec<u8>)` to obtain `Result<usize, Error>`.
  pub fn read_until(&mut self, byte: u8, buf: &mut Vec<u8>) -> Result<usize, Error> { unimplemented!() }

  /// Use `std::collections::vec_deque::VecDeque::read_vectored(&mut self, bufs: &mut [IoSliceMut<'_>])` to obtain `Result<usize, Error>`.
  pub fn read_vectored(&mut self, bufs: &mut [IoSliceMut<'_>]) -> Result<usize, Error> { unimplemented!() }

  /// Removes and returns the element at index from the deque. Whichever end is closer to the removal point will be moved to make room, and all the affected elements will be moved to new positions. Returns None if index is out of bounds.
  pub fn remove(&mut self, index: usize) -> Option<T> { unimplemented!() }

  /// Reserves capacity for at least additional more elements to be inserted in the given deque. The collection may reserve more space to speculatively avoid frequent reallocations.
  pub fn reserve(&mut self, additional: usize) -> () { unimplemented!() }

  /// Reserves the minimum capacity for at least additional more elements to be inserted in the given deque. Does nothing if the capacity is already sufficient.
  pub fn reserve_exact(&mut self, additional: usize) -> () { unimplemented!() }

  /// Modifies the deque in-place so that len() is equal to new_len, either by removing excess elements from the back or by appending clones of value to the back.
  pub fn resize(&mut self, new_len: usize, value: T) -> () { unimplemented!() }

  /// Modifies the deque in-place so that len() is equal to new_len, either by removing excess elements from the back or by appending elements generated by calling generator to the back.
  pub fn resize_with(&mut self, new_len: usize, generator: impl FnMut() -> T) -> () { unimplemented!() }

  /// Retains only the elements specified by the predicate.
  pub fn retain(&mut self, f: F) -> () { unimplemented!() }

  /// Shortens the deque, keeping the last len elements and dropping the rest.
  pub fn retain_back(&mut self, len: usize) -> () { unimplemented!() }

  /// Retains only the elements specified by the predicate.
  pub fn retain_mut(&mut self, f: F) -> () { unimplemented!() }

  /// Rotates the double-ended queue n places to the left.
  pub fn rotate_left(&mut self, n: usize) -> () { unimplemented!() }

  /// Rotates the double-ended queue n places to the right.
  pub fn rotate_right(&mut self, n: usize) -> () { unimplemented!() }

  /// Shrinks the capacity of the deque with a lower bound.
  pub fn shrink_to(&mut self, min_capacity: usize) -> () { unimplemented!() }

  /// Shrinks the capacity of the deque as much as possible.
  pub fn shrink_to_fit(&mut self) -> () { unimplemented!() }

  /// Use `std::collections::vec_deque::VecDeque::skip_until(&mut self, byte: u8)` to obtain `Result<usize, Error>`.
  pub fn skip_until(&mut self, byte: u8) -> Result<usize, Error> { unimplemented!() }

  /// Creates a splicing iterator that replaces the specified range in the deque with the given replace_with iterator and yields the removed items. replace_with does not need to be the same length as range.
  pub fn splice( &mut self, range: R, replace_with: I, ) -> Splice<'_, <I as IntoIterator>::IntoIter, A> ⓘwhere R: RangeBounds<usize>, I: IntoIterator<Item = T>, { unimplemented!() }

  /// Use `std::collections::vec_deque::VecDeque::split(self, byte: u8)` to obtain `Split<Self> ⓘwhere Self: Sized,`.
  pub fn split(self, byte: u8) -> Split<Self> ⓘwhere Self: Sized, { unimplemented!() }

  /// Splits the deque into two at the given index.
  pub fn split_off(&mut self, at: usize) -> VecDeque<T, A>where A: Clone, { unimplemented!() }

  /// Swaps elements at indices i and j.
  pub fn swap(&mut self, i: usize, j: usize) -> () { unimplemented!() }

  /// Removes an element from anywhere in the deque and returns it, replacing it with the last element.
  pub fn swap_remove_back(&mut self, index: usize) -> Option<T> { unimplemented!() }

  /// Removes an element from anywhere in the deque and returns it, replacing it with the first element.
  pub fn swap_remove_front(&mut self, index: usize) -> Option<T> { unimplemented!() }

  /// Use `std::collections::vec_deque::VecDeque::take(self, limit: u64)` to obtain `Take<Self> ⓘwhere Self: Sized,`.
  pub fn take(self, limit: u64) -> Take<Self> ⓘwhere Self: Sized, { unimplemented!() }

  /// Use `std::collections::vec_deque::VecDeque::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Shortens the deque, keeping the first len elements and dropping the rest.
  pub fn truncate(&mut self, len: usize) -> () { unimplemented!() }

  /// Shortens the deque to the elements within range, dropping the rest.
  pub fn truncate_to_range(&mut self, range: R) -> () { unimplemented!() }

  /// Use `std::collections::vec_deque::VecDeque::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::collections::vec_deque::VecDeque::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Tries to reserve capacity for at least additional more elements to be inserted in the given deque. The collection may reserve more space to speculatively avoid frequent reallocations. After calling try_reserve, capacity will be greater than or equal to self.len() + additional if it returns Ok(()). Does nothing if capacity is already sufficient. This method preserves the contents even if an error occurs.
  pub fn try_reserve(&mut self, additional: usize) -> Result<(), TryReserveError> { unimplemented!() }

  /// Tries to reserve the minimum capacity for at least additional more elements to be inserted in the given deque. After calling try_reserve_exact, capacity will be greater than or equal to self.len() + additional if it returns Ok(()). Does nothing if the capacity is already sufficient.
  pub fn try_reserve_exact( &mut self, additional: usize, ) -> Result<(), TryReserveError> { unimplemented!() }

  /// Creates an empty deque with space for at least capacity elements.
  pub fn try_with_capacity( capacity: usize, ) -> Result<VecDeque<T>, TryReserveError> { unimplemented!() }

  /// Use `std::collections::vec_deque::VecDeque::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

  /// Creates an empty deque with space for at least capacity elements.
  pub fn with_capacity(capacity: usize) -> VecDeque<T> { unimplemented!() }

  /// Creates an empty deque with space for at least capacity elements.
  pub fn with_capacity_in(capacity: usize, alloc: A) -> VecDeque<T, A> { unimplemented!() }

  /// Use `std::collections::vec_deque::VecDeque::write(&mut self, buf: &[u8])` to obtain `Result<usize, Error>`.
  pub fn write(&mut self, buf: &[u8]) -> Result<usize, Error> { unimplemented!() }

  /// Use `std::collections::vec_deque::VecDeque::write_all(&mut self, buf: &[u8])` to obtain `Result<(), Error>`.
  pub fn write_all(&mut self, buf: &[u8]) -> Result<(), Error> { unimplemented!() }

  /// Use `std::collections::vec_deque::VecDeque::write_all_vectored(&mut self, bufs: &mut [IoSlice<'_>])` to obtain `Result<(), Error>`.
  pub fn write_all_vectored(&mut self, bufs: &mut [IoSlice<'_>]) -> Result<(), Error> { unimplemented!() }

  /// Use `std::collections::vec_deque::VecDeque::write_fmt(&mut self, args: Arguments<'_>)` to obtain `Result<(), Error>`.
  pub fn write_fmt(&mut self, args: Arguments<'_>) -> Result<(), Error> { unimplemented!() }

  /// Use `std::collections::vec_deque::VecDeque::write_vectored(&mut self, bufs: &[IoSlice<'_>])` to obtain `Result<usize, Error>`.
  pub fn write_vectored(&mut self, bufs: &[IoSlice<'_>]) -> Result<usize, Error> { unimplemented!() }

}
