use std::collections::binary_heap::BinaryHeap;

/// A priority queue implemented with a binary heap.
impl BinaryHeap {

  /// Returns a reference to the underlying allocator.
  pub fn allocator(&self) -> &A { unimplemented!() }

  /// Moves all the elements of other into self, leaving other empty.
  pub fn append(&mut self, other: &mut BinaryHeap<T, A>) -> () { unimplemented!() }

  /// Returns a mutable slice of all values in the underlying vector.
  pub fn as_mut_slice(&mut self) -> &mut [T] { unimplemented!() }

  /// Returns a slice of all values in the underlying vector, in arbitrary order.
  pub fn as_slice(&self) -> &[T] { unimplemented!() }

  /// Use `std::collections::binary_heap::BinaryHeap::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::collections::binary_heap::BinaryHeap::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Returns the number of elements the binary heap can hold without reallocating.
  pub fn capacity(&self) -> usize { unimplemented!() }

  /// Drops all items from the binary heap.
  pub fn clear(&mut self) -> () { unimplemented!() }

  /// Use `std::collections::binary_heap::BinaryHeap::clone(&self)` to obtain `BinaryHeap<T, A>`.
  pub fn clone(&self) -> BinaryHeap<T, A> { unimplemented!() }

  /// Overwrites the contents of self with a clone of the contents of source.
  pub fn clone_from(&mut self, source: &BinaryHeap<T, A>) -> () { unimplemented!() }

  /// Use `std::collections::binary_heap::BinaryHeap::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `std::collections::binary_heap::BinaryHeap::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Creates an empty BinaryHeap<T>.
  pub fn default() -> BinaryHeap<T> { unimplemented!() }

  /// Clears the binary heap, returning an iterator over the removed elements in arbitrary order. If the iterator is dropped before being fully consumed, it drops the remaining elements in arbitrary order.
  pub fn drain(&mut self) -> Drain<'_, T, A> ⓘwhere A: AllocatorNightly, { unimplemented!() }

  /// Clears the binary heap, returning an iterator over the removed elements in heap order. If the iterator is dropped before being fully consumed, it drops the remaining elements in heap order.
  pub fn drain_sorted(&mut self) -> DrainSorted<'_, T, A> ⓘ { unimplemented!() }

  /// Use `std::collections::binary_heap::BinaryHeap::extend(&mut self, iter: I)` to obtain `()`.
  pub fn extend(&mut self, iter: I) -> () { unimplemented!() }

  /// Use `std::collections::binary_heap::BinaryHeap::extend_one(&mut self, _: &'a T)` to obtain `()`.
  pub fn extend_one(&mut self, _: &'a T) -> () { unimplemented!() }

  /// Use `std::collections::binary_heap::BinaryHeap::extend_reserve(&mut self, additional: usize)` to obtain `()`.
  pub fn extend_reserve(&mut self, additional: usize) -> () { unimplemented!() }

  /// Use `std::collections::binary_heap::BinaryHeap::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Converts a BinaryHeap<T> into a Vec<T>.
  pub fn from(heap: BinaryHeap<T, A>) -> Vec<T, A> { unimplemented!() }

  /// Use `std::collections::binary_heap::BinaryHeap::from_iter(iter: I)` to obtain `BinaryHeap<T>where I: IntoIterator<Item = T>,`.
  pub fn from_iter(iter: I) -> BinaryHeap<T>where I: IntoIterator<Item = T>, { unimplemented!() }

  /// Creates a BinaryHeap using the supplied vec. This does not rebuild the heap, so vec must already be a max-heap.
  pub fn from_raw_vec(vec: Vec<T, A>) -> BinaryHeap<T, A> { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Creates a consuming iterator, that is, one that moves each value out of the binary heap in arbitrary order. The binary heap cannot be used after calling this.
  pub fn into_iter(self) -> IntoIter<T, A> ⓘ { unimplemented!() }

  /// Returns an iterator which retrieves elements in heap order.
  pub fn into_iter_sorted(self) -> IntoIterSorted<T, A> ⓘ { unimplemented!() }

  /// Consumes the BinaryHeap and returns a vector in sorted (ascending) order.
  pub fn into_sorted_vec(self) -> Vec<T, A> { unimplemented!() }

  /// Consumes the BinaryHeap and returns the underlying vector in arbitrary order.
  pub fn into_vec(self) -> Vec<T, A> { unimplemented!() }

  /// Checks if the binary heap is empty.
  pub fn is_empty(&self) -> bool { unimplemented!() }

  /// Returns an iterator visiting all values in the underlying vector, in arbitrary order.
  pub fn iter(&self) -> Iter<'_, T> ⓘ { unimplemented!() }

  /// Returns the length of the binary heap.
  pub fn len(&self) -> usize { unimplemented!() }

  /// Creates an empty BinaryHeap as a max-heap.
  pub fn new() -> BinaryHeap<T> { unimplemented!() }

  /// Creates an empty BinaryHeap as a max-heap, using A as allocator.
  pub fn new_in(alloc: A) -> BinaryHeap<T, A> { unimplemented!() }

  /// Returns the greatest item in the binary heap, or None if it is empty.
  pub fn peek(&self) -> Option<&T> { unimplemented!() }

  /// Returns a mutable reference to the greatest item in the binary heap, or None if it is empty.
  pub fn peek_mut(&mut self) -> Option<PeekMut<'_, T, A>> { unimplemented!() }

  /// Removes the greatest item from the binary heap and returns it, or None if it is empty.
  pub fn pop(&mut self) -> Option<T> { unimplemented!() }

  /// Removes and returns the greatest item from the binary heap if the predicate returns true, or None if the predicate returns false or the heap is empty (the predicate will not be called in that case).
  pub fn pop_if(&mut self, predicate: impl FnOnce(&T) -> bool) -> Option<T> { unimplemented!() }

  /// Pushes an item onto the binary heap.
  pub fn push(&mut self, item: T) -> () { unimplemented!() }

  /// Reserves capacity for at least additional elements more than the current length. The allocator may reserve more space to speculatively avoid frequent allocations. After calling reserve, capacity will be greater than or equal to self.len() + additional. Does nothing if capacity is already sufficient.
  pub fn reserve(&mut self, additional: usize) -> () { unimplemented!() }

  /// Reserves the minimum capacity for at least additional elements more than the current length. Unlike reserve, this will not deliberately over-allocate to speculatively avoid frequent allocations. After calling reserve_exact, capacity will be greater than or equal to self.len() + additional. Does nothing if the capacity is already sufficient.
  pub fn reserve_exact(&mut self, additional: usize) -> () { unimplemented!() }

  /// Retains only the elements specified by the predicate.
  pub fn retain(&mut self, f: F) -> () { unimplemented!() }

  /// Discards capacity with a lower bound.
  pub fn shrink_to(&mut self, min_capacity: usize) -> () { unimplemented!() }

  /// Discards as much additional capacity as possible.
  pub fn shrink_to_fit(&mut self) -> () { unimplemented!() }

  /// Use `std::collections::binary_heap::BinaryHeap::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Use `std::collections::binary_heap::BinaryHeap::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::collections::binary_heap::BinaryHeap::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Tries to reserve capacity for at least additional elements more than the current length. The allocator may reserve more space to speculatively avoid frequent allocations. After calling try_reserve, capacity will be greater than or equal to self.len() + additional if it returns Ok(()). Does nothing if capacity is already sufficient. This method preserves the contents even if an error occurs.
  pub fn try_reserve(&mut self, additional: usize) -> Result<(), TryReserveError> { unimplemented!() }

  /// Tries to reserve the minimum capacity for at least additional elements more than the current length. Unlike try_reserve, this will not deliberately over-allocate to speculatively avoid frequent allocations. After calling try_reserve_exact, capacity will be greater than or equal to self.len() + additional if it returns Ok(()). Does nothing if the capacity is already sufficient.
  pub fn try_reserve_exact( &mut self, additional: usize, ) -> Result<(), TryReserveError> { unimplemented!() }

  /// Use `std::collections::binary_heap::BinaryHeap::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

  /// Creates an empty BinaryHeap with at least the specified capacity.
  pub fn with_capacity(capacity: usize) -> BinaryHeap<T> { unimplemented!() }

  /// Creates an empty BinaryHeap with at least the specified capacity, using A as allocator.
  pub fn with_capacity_in(capacity: usize, alloc: A) -> BinaryHeap<T, A> { unimplemented!() }

}
