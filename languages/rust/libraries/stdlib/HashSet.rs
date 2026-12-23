use std::collections::HashSet;

/// Collection of distinct values. `insert` returns whether the value was new.
impl HashSet {

  /// Creates an empty `HashSet`.
  pub fn new() -> HashSet<T, RandomState> { unimplemented!() }

  /// Creates an empty `HashSet` with at least the specified capacity.
  pub fn with_capacity(capacity: usize) -> HashSet<T, RandomState> { unimplemented!() }

  /// Creates a new empty hash set which will use the given hasher to hash keys.
  pub fn with_hasher(hasher: S) -> HashSet<T, S> { unimplemented!() }

  /// Creates an empty `HashSet` with at least the specified capacity, using `hasher` to hash the keys.
  pub fn with_capacity_and_hasher(capacity: usize, hasher: S) -> HashSet<T, S> { unimplemented!() }

  /// Returns the number of elements the set can hold without reallocating.
  pub fn capacity(&self) -> usize { unimplemented!() }

  /// An iterator visiting all elements in arbitrary order. The iterator element type is `&'a T`.
  pub fn iter(&self) -> Iter<'_, T> { unimplemented!() }

  /// Returns the number of elements in the set.
  pub fn len(&self) -> usize { unimplemented!() }

  /// Returns `true` if the set contains no elements.
  pub fn is_empty(&self) -> bool { unimplemented!() }

  /// Clears the set, returning all elements as an iterator. Keeps the allocated memory for reuse.
  pub fn drain(&mut self) -> Drain<'_, T, A> { unimplemented!() }

  /// Creates an iterator which uses a closure to determine if an element should be removed.
  pub fn extract_if(&mut self, pred: F) -> ExtractIf<'_, T, F, A> { unimplemented!() }

  /// Retains only the elements specified by the predicate.
  pub fn retain(&mut self, f: F) -> () { unimplemented!() }

  /// Clears the set, removing all values.
  pub fn clear(&mut self) -> () { unimplemented!() }

  /// Returns a reference to the set's [`BuildHasher`].
  pub fn hasher(&self) -> &S { unimplemented!() }
}
