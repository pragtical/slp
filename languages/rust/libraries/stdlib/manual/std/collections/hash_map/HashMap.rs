use std::collections::hash_map::HashMap;

/// A hash map implemented with quadratic probing and SIMD lookup.
impl HashMap {

  /// Use `std::collections::hash_map::HashMap::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::collections::hash_map::HashMap::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Returns the number of elements the map can hold without reallocating.
  pub fn capacity(&self) -> usize { unimplemented!() }

  /// Clears the map, removing all key-value pairs. Keeps the allocated memory for reuse.
  pub fn clear(&mut self) -> () { unimplemented!() }

  /// Use `std::collections::hash_map::HashMap::clone(&self)` to obtain `Self`.
  pub fn clone(&self) -> Self { unimplemented!() }

  /// Use `std::collections::hash_map::HashMap::clone_from(&mut self, source: &Self)` to obtain `()`.
  pub fn clone_from(&mut self, source: &Self) -> () { unimplemented!() }

  /// Use `std::collections::hash_map::HashMap::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `std::collections::hash_map::HashMap::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Returns true if the map contains a value for the specified key.
  pub fn contains_key(&self, k: &Q) -> boolwhere K: Borrow<Q>, Q: Hash + Eq + ?Sized, { unimplemented!() }

  /// Creates an empty HashMap<K, V, S>, with the Default value for the hasher.
  pub fn default() -> HashMap<K, V, S> { unimplemented!() }

  /// Clears the map, returning all key-value pairs as an iterator. Keeps the allocated memory for reuse.
  pub fn drain(&mut self) -> Drain<'_, K, V, A> ⓘ { unimplemented!() }

  /// Gets the given key’s corresponding entry in the map for in-place manipulation.
  pub fn entry(&mut self, key: K) -> Entry<'_, K, V, A> { unimplemented!() }

  /// Use `std::collections::hash_map::HashMap::eq(&self, other: &HashMap<K, V, S, A>)` to obtain `bool`.
  pub fn eq(&self, other: &HashMap<K, V, S, A>) -> bool { unimplemented!() }

  /// Use `std::collections::hash_map::HashMap::extend(&mut self, iter: I)` to obtain `()`.
  pub fn extend(&mut self, iter: I) -> () { unimplemented!() }

  /// Use `std::collections::hash_map::HashMap::extend_one(&mut self, (k, v): (&'a K, &'a V))` to obtain `()`.
  pub fn extend_one(&mut self, (k, v): (&'a K, &'a V)) -> () { unimplemented!() }

  /// Use `std::collections::hash_map::HashMap::extend_reserve(&mut self, additional: usize)` to obtain `()`.
  pub fn extend_reserve(&mut self, additional: usize) -> () { unimplemented!() }

  /// Creates an iterator which uses a closure to determine if an element (key-value pair) should be removed.
  pub fn extract_if(&mut self, pred: F) -> ExtractIf<'_, K, V, F, A> ⓘwhere F: FnMut(&K, &mut V) -> bool, { unimplemented!() }

  /// Use `std::collections::hash_map::HashMap::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result { unimplemented!() }

  /// Converts a [(K, V); N] into a HashMap<K, V>.
  pub fn from(arr: [(K, V); N]) -> Self { unimplemented!() }

  /// Constructs a HashMap<K, V> from an iterator of key-value pairs.
  pub fn from_iter(iter: I) -> HashMap<K, V, S> { unimplemented!() }

  /// Returns a reference to the value corresponding to the key.
  pub fn get(&self, k: &Q) -> Option<&V>where K: Borrow<Q>, Q: Hash + Eq + ?Sized, { unimplemented!() }

  /// Attempts to get mutable references to N values in the map at once.
  pub fn get_disjoint_mut( &mut self, ks: [&Q; N], ) -> [Option<&mut V> { unimplemented!() }

  /// Attempts to get mutable references to N values in the map at once, without validating that the values are unique.
  pub fn get_disjoint_unchecked_mut( &mut self, ks: [&Q; N], ) -> [Option<&mut V> { unimplemented!() }

  /// Returns the key-value pair corresponding to the supplied key. This is potentially useful:
  pub fn get_key_value(&self, k: &Q) -> Option<(&K, &V)>where K: Borrow<Q>, Q: Hash + Eq + ?Sized, { unimplemented!() }

  /// Returns a mutable reference to the value corresponding to the key.
  pub fn get_mut(&mut self, k: &Q) -> Option<&mut V>where K: Borrow<Q>, Q: Hash + Eq + ?Sized, { unimplemented!() }

  /// Returns a reference to the map’s BuildHasher.
  pub fn hasher(&self) -> &S { unimplemented!() }

  /// Returns a reference to the value corresponding to the supplied key.
  pub fn index(&self, key: &Q) -> &V { unimplemented!() }

  /// Inserts a key-value pair into the map.
  pub fn insert(&mut self, k: K, v: V) -> Option<V> { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Use `std::collections::hash_map::HashMap::into_iter(self)` to obtain `Iter<'a, K, V> ⓘ`.
  pub fn into_iter(self) -> Iter<'a, K, V> ⓘ { unimplemented!() }

  /// Creates a consuming iterator visiting all the keys in arbitrary order. The map cannot be used after calling this. The iterator element type is K.
  pub fn into_keys(self) -> IntoKeys<K, V, A> ⓘ { unimplemented!() }

  /// Creates a consuming iterator visiting all the values in arbitrary order. The map cannot be used after calling this. The iterator element type is V.
  pub fn into_values(self) -> IntoValues<K, V, A> ⓘ { unimplemented!() }

  /// Returns true if the map contains no elements.
  pub fn is_empty(&self) -> bool { unimplemented!() }

  /// An iterator visiting all key-value pairs in arbitrary order. The iterator element type is (&'a K, &'a V).
  pub fn iter(&self) -> Iter<'_, K, V> ⓘ { unimplemented!() }

  /// An iterator visiting all key-value pairs in arbitrary order, with mutable references to the values. The iterator element type is (&'a K, &'a mut V).
  pub fn iter_mut(&mut self) -> IterMut<'_, K, V> ⓘ { unimplemented!() }

  /// An iterator visiting all keys in arbitrary order. The iterator element type is &'a K.
  pub fn keys(&self) -> Keys<'_, K, V> ⓘ { unimplemented!() }

  /// Returns the number of elements in the map.
  pub fn len(&self) -> usize { unimplemented!() }

  /// Use `std::collections::hash_map::HashMap::ne(&self, other: &Rhs)` to obtain `bool`.
  pub fn ne(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Creates an empty HashMap.
  pub fn new() -> HashMap<K, V, RandomState> { unimplemented!() }

  /// Creates an empty HashMap using the given allocator.
  pub fn new_in(alloc: A) -> Self { unimplemented!() }

  /// Removes a key from the map, returning the value at the key if the key was previously in the map.
  pub fn remove(&mut self, k: &Q) -> Option<V>where K: Borrow<Q>, Q: Hash + Eq + ?Sized, { unimplemented!() }

  /// Removes a key from the map, returning the stored key and value if the key was previously in the map.
  pub fn remove_entry(&mut self, k: &Q) -> Option<(K, V)>where K: Borrow<Q>, Q: Hash + Eq + ?Sized, { unimplemented!() }

  /// Reserves capacity for at least additional more elements to be inserted in the HashMap. The collection may reserve more space to speculatively avoid frequent reallocations. After calling reserve, capacity will be greater than or equal to self.len() + additional. Does nothing if capacity is already sufficient.
  pub fn reserve(&mut self, additional: usize) -> () { unimplemented!() }

  /// Retains only the elements specified by the predicate.
  pub fn retain(&mut self, f: F) -> () { unimplemented!() }

  /// Shrinks the capacity of the map with a lower limit. It will drop down no lower than the supplied limit while maintaining the internal rules and possibly leaving some space in accordance with the resize policy.
  pub fn shrink_to(&mut self, min_capacity: usize) -> () { unimplemented!() }

  /// Shrinks the capacity of the map as much as possible. It will drop down as much as possible while maintaining the internal rules and possibly leaving some space in accordance with the resize policy.
  pub fn shrink_to_fit(&mut self) -> () { unimplemented!() }

  /// Use `std::collections::hash_map::HashMap::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Use `std::collections::hash_map::HashMap::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Tries to insert a key-value pair into the map, and returns a mutable reference to the value in the entry.
  pub fn try_insert( &mut self, key: K, value: V, ) -> Result<&mut V, OccupiedError<'_, K, V, A>> { unimplemented!() }

  /// Use `std::collections::hash_map::HashMap::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Tries to reserve capacity for at least additional more elements to be inserted in the HashMap. The collection may reserve more space to speculatively avoid frequent reallocations. After calling try_reserve, capacity will be greater than or equal to self.len() + additional if it returns Ok(()). Does nothing if capacity is already sufficient.
  pub fn try_reserve(&mut self, additional: usize) -> Result<(), TryReserveError> { unimplemented!() }

  /// Use `std::collections::hash_map::HashMap::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

  /// An iterator visiting all values in arbitrary order. The iterator element type is &'a V.
  pub fn values(&self) -> Values<'_, K, V> ⓘ { unimplemented!() }

  /// An iterator visiting all values mutably in arbitrary order. The iterator element type is &'a mut V.
  pub fn values_mut(&mut self) -> ValuesMut<'_, K, V> ⓘ { unimplemented!() }

  /// Creates an empty HashMap with at least the specified capacity.
  pub fn with_capacity(capacity: usize) -> HashMap<K, V, RandomState> { unimplemented!() }

  /// Creates an empty HashMap with at least the specified capacity, using hasher to hash the keys.
  pub fn with_capacity_and_hasher(capacity: usize, hasher: S) -> HashMap<K, V, S> { unimplemented!() }

  /// Creates an empty HashMap with at least the specified capacity, using hasher to hash the keys and alloc to allocate memory.
  pub fn with_capacity_and_hasher_in( capacity: usize, hash_builder: S, alloc: A, ) -> Self { unimplemented!() }

  /// Creates an empty HashMap with at least the specified capacity using the given allocator.
  pub fn with_capacity_in(capacity: usize, alloc: A) -> Self { unimplemented!() }

  /// Creates an empty HashMap which will use the given hash builder to hash keys.
  pub fn with_hasher(hash_builder: S) -> HashMap<K, V, S> { unimplemented!() }

  /// Creates an empty HashMap which will use the given hash builder and allocator.
  pub fn with_hasher_in(hash_builder: S, alloc: A) -> Self { unimplemented!() }

}
