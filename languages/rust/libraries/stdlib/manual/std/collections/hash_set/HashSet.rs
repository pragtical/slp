use std::collections::hash_set::HashSet;

/// A hash set implemented as a HashMap where the value is ().
impl HashSet {

  /// Returns the intersection of self and rhs as a new HashSet<T, S>.
  pub fn bitand(self, rhs: &HashSet<T, S>) -> HashSet<T, S> { unimplemented!() }

  /// Returns the union of self and rhs as a new HashSet<T, S>.
  pub fn bitor(self, rhs: &HashSet<T, S>) -> HashSet<T, S> { unimplemented!() }

  /// Returns the symmetric difference of self and rhs as a new HashSet<T, S>.
  pub fn bitxor(self, rhs: &HashSet<T, S>) -> HashSet<T, S> { unimplemented!() }

  /// Use `std::collections::hash_set::HashSet::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::collections::hash_set::HashSet::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Returns the number of elements the set can hold without reallocating.
  pub fn capacity(&self) -> usize { unimplemented!() }

  /// Clears the set, removing all values.
  pub fn clear(&mut self) -> () { unimplemented!() }

  /// Use `std::collections::hash_set::HashSet::clone(&self)` to obtain `Self`.
  pub fn clone(&self) -> Self { unimplemented!() }

  /// Overwrites the contents of self with a clone of the contents of source.
  pub fn clone_from(&mut self, other: &Self) -> () { unimplemented!() }

  /// Use `std::collections::hash_set::HashSet::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `std::collections::hash_set::HashSet::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Returns true if the set contains a value.
  pub fn contains(&self, value: &Q) -> boolwhere T: Borrow<Q>, Q: Hash + Eq + ?Sized, { unimplemented!() }

  /// Creates an empty HashSet<T, S> with the Default value for the hasher.
  pub fn default() -> HashSet<T, S> { unimplemented!() }

  /// Visits the values representing the difference, i.e., the values that are in self but not in other.
  pub fn difference( &'a self, other: &'a HashSet<T, S, A>, ) -> Difference<'a, T, S, A> ⓘ { unimplemented!() }

  /// Clears the set, returning all elements as an iterator. Keeps the allocated memory for reuse.
  pub fn drain(&mut self) -> Drain<'_, T, A> ⓘ { unimplemented!() }

  /// Gets the given value’s corresponding entry in the set for in-place manipulation.
  pub fn entry(&mut self, value: T) -> Entry<'_, T, S, A> { unimplemented!() }

  /// Use `std::collections::hash_set::HashSet::eq(&self, other: &HashSet<T, S, A>)` to obtain `bool`.
  pub fn eq(&self, other: &HashSet<T, S, A>) -> bool { unimplemented!() }

  /// Use `std::collections::hash_set::HashSet::extend(&mut self, iter: I)` to obtain `()`.
  pub fn extend(&mut self, iter: I) -> () { unimplemented!() }

  /// Use `std::collections::hash_set::HashSet::extend_one(&mut self, item: &'a T)` to obtain `()`.
  pub fn extend_one(&mut self, item: &'a T) -> () { unimplemented!() }

  /// Use `std::collections::hash_set::HashSet::extend_reserve(&mut self, additional: usize)` to obtain `()`.
  pub fn extend_reserve(&mut self, additional: usize) -> () { unimplemented!() }

  /// Creates an iterator which uses a closure to determine if an element should be removed.
  pub fn extract_if(&mut self, pred: F) -> ExtractIf<'_, T, F, A> ⓘwhere F: FnMut(&T) -> bool, { unimplemented!() }

  /// Use `std::collections::hash_set::HashSet::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result { unimplemented!() }

  /// Converts a [T; N] into a HashSet<T>.
  pub fn from(arr: [T; N]) -> Self { unimplemented!() }

  /// Use `std::collections::hash_set::HashSet::from_iter(iter: I)` to obtain `HashSet<T, S>`.
  pub fn from_iter(iter: I) -> HashSet<T, S> { unimplemented!() }

  /// Returns a reference to the value in the set, if any, that is equal to the given value.
  pub fn get(&self, value: &Q) -> Option<&T>where T: Borrow<Q>, Q: Hash + Eq + ?Sized, { unimplemented!() }

  /// Inserts the given value into the set if it is not present, then returns a reference to the value in the set.
  pub fn get_or_insert(&mut self, value: T) -> &T { unimplemented!() }

  /// Inserts a value computed from f into the set if the given value is not present, then returns a reference to the value in the set.
  pub fn get_or_insert_with(&mut self, value: &Q, f: F) -> &Twhere T: Borrow<Q>, Q: Hash + Eq + ?Sized, F: FnOnce(&Q) -> T, { unimplemented!() }

  /// Returns a reference to the set’s BuildHasher.
  pub fn hasher(&self) -> &S { unimplemented!() }

  /// Adds a value to the set.
  pub fn insert(&mut self, value: T) -> bool { unimplemented!() }

  /// Visits the values representing the intersection, i.e., the values that are both in self and other.
  pub fn intersection( &'a self, other: &'a HashSet<T, S, A>, ) -> Intersection<'a, T, S, A> ⓘ { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Use `std::collections::hash_set::HashSet::into_iter(self)` to obtain `Iter<'a, T> ⓘ`.
  pub fn into_iter(self) -> Iter<'a, T> ⓘ { unimplemented!() }

  /// Returns true if self has no elements in common with other. This is equivalent to checking for an empty intersection.
  pub fn is_disjoint(&self, other: &HashSet<T, S, A>) -> bool { unimplemented!() }

  /// Returns true if the set contains no elements.
  pub fn is_empty(&self) -> bool { unimplemented!() }

  /// Returns true if the set is a subset of another, i.e., other contains at least all the values in self.
  pub fn is_subset(&self, other: &HashSet<T, S, A>) -> bool { unimplemented!() }

  /// Returns true if the set is a superset of another, i.e., self contains at least all the values in other.
  pub fn is_superset(&self, other: &HashSet<T, S, A>) -> bool { unimplemented!() }

  /// An iterator visiting all elements in arbitrary order. The iterator element type is &'a T.
  pub fn iter(&self) -> Iter<'_, T> ⓘ { unimplemented!() }

  /// Returns the number of elements in the set.
  pub fn len(&self) -> usize { unimplemented!() }

  /// Use `std::collections::hash_set::HashSet::ne(&self, other: &Rhs)` to obtain `bool`.
  pub fn ne(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Creates an empty HashSet.
  pub fn new() -> HashSet<T, RandomState> { unimplemented!() }

  /// Creates an empty HashSet in the provided allocator.
  pub fn new_in(alloc: A) -> HashSet<T, RandomState, A> { unimplemented!() }

  /// Removes a value from the set. Returns whether the value was present in the set.
  pub fn remove(&mut self, value: &Q) -> boolwhere T: Borrow<Q>, Q: Hash + Eq + ?Sized, { unimplemented!() }

  /// Adds a value to the set, replacing the existing value, if any, that is equal to the given one. Returns the replaced value.
  pub fn replace(&mut self, value: T) -> Option<T> { unimplemented!() }

  /// Reserves capacity for at least additional more elements to be inserted in the HashSet. The collection may reserve more space to speculatively avoid frequent reallocations. After calling reserve, capacity will be greater than or equal to self.len() + additional. Does nothing if capacity is already sufficient.
  pub fn reserve(&mut self, additional: usize) -> () { unimplemented!() }

  /// Retains only the elements specified by the predicate.
  pub fn retain(&mut self, f: F) -> () { unimplemented!() }

  /// Shrinks the capacity of the set with a lower limit. It will drop down no lower than the supplied limit while maintaining the internal rules and possibly leaving some space in accordance with the resize policy.
  pub fn shrink_to(&mut self, min_capacity: usize) -> () { unimplemented!() }

  /// Shrinks the capacity of the set as much as possible. It will drop down as much as possible while maintaining the internal rules and possibly leaving some space in accordance with the resize policy.
  pub fn shrink_to_fit(&mut self) -> () { unimplemented!() }

  /// Returns the difference of self and rhs as a new HashSet<T, S>.
  pub fn sub(self, rhs: &HashSet<T, S>) -> HashSet<T, S> { unimplemented!() }

  /// Visits the values representing the symmetric difference, i.e., the values that are in self or in other but not in both.
  pub fn symmetric_difference( &'a self, other: &'a HashSet<T, S, A>, ) -> SymmetricDifference<'a, T, S, A> ⓘ { unimplemented!() }

  /// Removes and returns the value in the set, if any, that is equal to the given one.
  pub fn take(&mut self, value: &Q) -> Option<T>where T: Borrow<Q>, Q: Hash + Eq + ?Sized, { unimplemented!() }

  /// Use `std::collections::hash_set::HashSet::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Use `std::collections::hash_set::HashSet::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::collections::hash_set::HashSet::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Tries to reserve capacity for at least additional more elements to be inserted in the HashSet. The collection may reserve more space to speculatively avoid frequent reallocations. After calling try_reserve, capacity will be greater than or equal to self.len() + additional if it returns Ok(()). Does nothing if capacity is already sufficient.
  pub fn try_reserve(&mut self, additional: usize) -> Result<(), TryReserveError> { unimplemented!() }

  /// Use `std::collections::hash_set::HashSet::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

  /// Visits the values representing the union, i.e., all the values in self or other, without duplicates.
  pub fn union(&'a self, other: &'a HashSet<T, S, A>) -> Union<'a, T, S, A> ⓘ { unimplemented!() }

  /// Creates an empty HashSet with at least the specified capacity.
  pub fn with_capacity(capacity: usize) -> HashSet<T, RandomState> { unimplemented!() }

  /// Creates an empty HashSet with at least the specified capacity, using hasher to hash the keys.
  pub fn with_capacity_and_hasher(capacity: usize, hasher: S) -> HashSet<T, S> { unimplemented!() }

  /// Creates an empty HashSet with at least the specified capacity, using hasher to hash the keys and alloc to allocate memory.
  pub fn with_capacity_and_hasher_in( capacity: usize, hasher: S, alloc: A, ) -> HashSet<T, S, A> { unimplemented!() }

  /// Creates an empty HashSet with at least the specified capacity.
  pub fn with_capacity_in(capacity: usize, alloc: A) -> HashSet<T, RandomState, A> { unimplemented!() }

  /// Creates a new empty hash set which will use the given hasher to hash keys.
  pub fn with_hasher(hasher: S) -> HashSet<T, S> { unimplemented!() }

  /// Creates a new empty hash set which will use the given hasher to hash keys and will allocate memory using the provided allocator.
  pub fn with_hasher_in(hasher: S, alloc: A) -> HashSet<T, S, A> { unimplemented!() }

}
