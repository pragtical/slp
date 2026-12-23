/// Growable contiguous storage. Use `Vec::with_capacity(n)` if the initial size is known.
impl Vec {

  /// Constructs a new, empty `Vec<T>`.
  pub fn new() -> Vec { unimplemented!() }

  /// Constructs a new, empty `Vec<T>` with at least the specified capacity.
  pub fn with_capacity(capacity: usize) -> Vec { unimplemented!() }

  /// Creates a `Vec<T>` where each element is produced by calling `f` with that element's index while walking forward through the `Vec<T>`.
  pub fn from_fn(length: usize, f: F) -> Vec { unimplemented!() }

  /// Decomposes a `Vec<T>` into its raw components: `(pointer, length, capacity)`.
  pub fn into_raw_parts(self) -> (*mut T, usize, usize) { unimplemented!() }

  /// Decomposes a `Vec<T>` into its raw components: `(NonNull pointer, length, capacity)`.
  pub fn into_parts(self) -> (NonNull<T>, usize, usize) { unimplemented!() }

  /// Constructs a new, empty `Vec<T, A>`.
  pub fn new_in(alloc: A) -> Vec { unimplemented!() }

  /// Decomposes a `Vec<T>` into its raw components: `(pointer, length, capacity, allocator)`.
  pub fn into_raw_parts_with_allocator(self) -> (*mut T, usize, usize, A) { unimplemented!() }

  /// Decomposes a `Vec<T>` into its raw components: `(NonNull pointer, length, capacity, allocator)`.
  pub fn into_parts_with_allocator(self) -> (NonNull<T>, usize, usize, A) { unimplemented!() }

  /// Returns the total number of elements the vector can hold without reallocating.
  pub fn capacity(&self) -> usize { unimplemented!() }

  /// Reserves capacity for at least `additional` more elements to be inserted in the given `Vec<T>`. The collection may reserve more space to speculatively avoid frequent reallocations. After calling `reserve`, capacity will be greater than or equal to `self.len() + additional`. Does nothing if capacity is already sufficient.
  pub fn reserve(&mut self, additional: usize) -> () { unimplemented!() }

  /// Reserves the minimum capacity for at least `additional` more elements to be inserted in the given `Vec<T>`. Unlike [`reserve`], this will not deliberately over-allocate to speculatively avoid frequent allocations. After calling `reserve_exact`, capacity will be greater than or equal to `self.len() + additional`. Does nothing if the capacity is already sufficient.
  pub fn reserve_exact(&mut self, additional: usize) -> () { unimplemented!() }

  /// Tries to reserve capacity for at least `additional` more elements to be inserted in the given `Vec<T>`. The collection may reserve more space to speculatively avoid frequent reallocations. After calling `try_reserve`, capacity will be greater than or equal to `self.len() + additional` if it returns `Ok(())`. Does nothing if capacity is already sufficient. This method preserves the contents even if an error occurs.
  pub fn try_reserve(&mut self, additional: usize) -> Result<(), TryReserveError> { unimplemented!() }

  /// Tries to reserve the minimum capacity for at least `additional` elements to be inserted in the given `Vec<T>`. Unlike [`try_reserve`], this will not deliberately over-allocate to speculatively avoid frequent allocations. After calling `try_reserve_exact`, capacity will be greater than or equal to `self.len() + additional` if it returns `Ok(())`. Does nothing if the capacity is already sufficient.
  pub fn try_reserve_exact(&mut self, additional: usize) -> Result<(), TryReserveError> { unimplemented!() }

  /// Shrinks the capacity of the vector as much as possible.
  pub fn shrink_to_fit(&mut self) -> () { unimplemented!() }

  /// Shrinks the capacity of the vector with a lower bound.
  pub fn shrink_to(&mut self, min_capacity: usize) -> () { unimplemented!() }

  /// Converts the vector into [`Box<[T]>`][owned slice].
  pub fn into_boxed_slice(mut self) -> Box<[T], A> { unimplemented!() }

  /// Shortens the vector, keeping the first `len` elements and dropping the rest.
  pub fn truncate(&mut self, len: usize) -> () { unimplemented!() }

  /// Extracts a slice containing the entire vector.
  pub fn as_slice(&self) -> &[T] { unimplemented!() }

  /// Extracts a mutable slice of the entire vector.
  pub fn as_mut_slice(&mut self) -> &mut [T] { unimplemented!() }

  /// Returns a raw pointer to the vector's buffer, or a dangling raw pointer valid for zero sized reads if the vector [didn't allocate].
  pub fn as_ptr(&self) -> *const T { unimplemented!() }

  /// Returns a raw mutable pointer to the vector's buffer, or a dangling raw pointer valid for zero sized reads if the vector [didn't allocate].
  pub fn as_mut_ptr(&mut self) -> *mut T { unimplemented!() }

  /// Returns a reference to the underlying allocator.
  pub fn allocator(&self) -> &A { unimplemented!() }

  /// Removes an element from the vector and returns it.
  pub fn swap_remove(&mut self, index: usize) -> T { unimplemented!() }

  /// Inserts an element at position `index` within the vector, shifting all elements after it to the right.
  pub fn insert(&mut self, index: usize, element: T) -> () { unimplemented!() }

  /// Inserts an element at position `index` within the vector, shifting all elements after it to the right, and returning a reference to the new element.
  pub fn insert_mut(&mut self, index: usize, element: T) -> &mut T { unimplemented!() }

  /// Removes and returns the element at position `index` within the vector, shifting all elements after it to the left.
  pub fn remove(&mut self, index: usize) -> T { unimplemented!() }

  /// Retains only the elements specified by the predicate.
  pub fn retain(&mut self, mut f: F) -> () { unimplemented!() }

  /// Retains only the elements specified by the predicate, passing a mutable reference to it.
  pub fn retain_mut(&mut self, mut f: F) -> () { unimplemented!() }

  /// Removes all but the first of consecutive elements in the vector that resolve to the same key.
  pub fn dedup_by_key(&mut self, mut key: F) -> () { unimplemented!() }

  /// Removes all but the first of consecutive elements in the vector that are "equal" according to the given predicate function.
  pub fn dedup_by(&mut self, mut same_bucket: F) -> () { unimplemented!() }

  /// Removes the last element from a vector and returns it, or [`None`] if it is empty.
  pub fn pop(&mut self) -> Option<T> { unimplemented!() }

  /// Removes and returns the last element from a vector if the predicate returns `true`, or [`None`] if the predicate returns false or the vector is empty (the predicate will not be called in that case).
  pub fn pop_if(&mut self, predicate: impl FnOnce(&mut T) -> bool) -> Option<T> { unimplemented!() }

  /// Moves all the elements of `other` into `self`, leaving `other` empty.
  pub fn append(&mut self, other: &mut Self) -> () { unimplemented!() }

  /// Removes the subslice indicated by the given range from the vector, returning a double-ended iterator over the removed subslice.
  pub fn drain(&mut self, range: R) -> Drain<'_, T, A> { unimplemented!() }

  /// Clears the vector, removing all values.
  pub fn clear(&mut self) -> () { unimplemented!() }

  /// Returns the number of elements in the vector, also referred to as its 'length'.
  pub fn len(&self) -> usize { unimplemented!() }

  /// Returns `true` if the vector contains no elements.
  pub fn is_empty(&self) -> bool { unimplemented!() }

  /// Splits the collection into two at the given index.
  pub fn split_off(&mut self, at: usize) -> Vec { unimplemented!() }

  /// Resizes the `Vec` in-place so that `len` is equal to `new_len`.
  pub fn resize_with(&mut self, new_len: usize, f: F) -> () { unimplemented!() }

  /// Consumes and leaks the `Vec`, returning a mutable reference to the contents, `&'a mut [T]`.
  pub fn leak(self) -> &'a mut [T] { unimplemented!() }

  /// Returns the remaining spare capacity of the vector as a slice of `MaybeUninit<T>`.
  pub fn spare_capacity_mut(&mut self) -> &mut [MaybeUninit<T>] { unimplemented!() }

  /// Resizes the `Vec` in-place so that `len` is equal to `new_len`.
  pub fn resize(&mut self, new_len: usize, value: T) -> () { unimplemented!() }

  /// Clones and appends all elements in a slice to the `Vec`.
  pub fn extend_from_slice(&mut self, other: &[T]) -> () { unimplemented!() }

  /// Given a range `src`, clones a slice of elements in that range and appends it to the end.
  pub fn extend_from_within(&mut self, src: R) -> () { unimplemented!() }

  /// Takes a `Vec<[T; N]>` and flattens it into a `Vec<T>`.
  pub fn into_flattened(self) -> Vec<T, A> { unimplemented!() }

  /// Removes consecutive repeated elements in the vector according to the [`PartialEq`] trait implementation.
  pub fn dedup(&mut self) -> () { unimplemented!() }

  /// Creates a splicing iterator that replaces the specified range in the vector with the given `replace_with` iterator and yields the removed items. `replace_with` does not need to be the same length as `range`.
  pub fn splice(&mut self, range: R, replace_with: I) -> Splice<'_, I::IntoIter, A> { unimplemented!() }

  /// Creates an iterator which uses a closure to determine if an element in the range should be removed.
  pub fn extract_if(&mut self, range: R, filter: F) -> ExtractIf<'_, T, F, A> { unimplemented!() }
}
