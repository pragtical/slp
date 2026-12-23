use std::collections::HashMap;

/// Associate keys with values. Look up a borrowed key with `get` and match the resulting
/// `Option`.
impl HashMap {

  /// Creates an empty `HashMap`.
  pub fn new() -> HashMap<K, V, RandomState> { unimplemented!() }

  /// Creates an empty `HashMap` with at least the specified capacity.
  pub fn with_capacity(capacity: usize) -> HashMap<K, V, RandomState> { unimplemented!() }

  /// Creates an empty `HashMap` which will use the given hash builder to hash keys.
  pub fn with_hasher(hash_builder: S) -> HashMap<K, V, S> { unimplemented!() }

  /// Creates an empty `HashMap` with at least the specified capacity, using `hasher` to hash the keys.
  pub fn with_capacity_and_hasher(capacity: usize, hasher: S) -> HashMap<K, V, S> { unimplemented!() }

  /// Returns the number of elements the map can hold without reallocating.
  pub fn capacity(&self) -> usize { unimplemented!() }

  /// An iterator visiting all keys in arbitrary order. The iterator element type is `&'a K`.
  pub fn keys(&self) -> Keys<'_, K, V> { unimplemented!() }

  /// Creates a consuming iterator visiting all the keys in arbitrary order. The map cannot be used after calling this. The iterator element type is `K`.
  pub fn into_keys(self) -> IntoKeys<K, V, A> { unimplemented!() }

  /// An iterator visiting all values in arbitrary order. The iterator element type is `&'a V`.
  pub fn values(&self) -> Values<'_, K, V> { unimplemented!() }

  /// An iterator visiting all values mutably in arbitrary order. The iterator element type is `&'a mut V`.
  pub fn values_mut(&mut self) -> ValuesMut<'_, K, V> { unimplemented!() }

  /// Creates a consuming iterator visiting all the values in arbitrary order. The map cannot be used after calling this. The iterator element type is `V`.
  pub fn into_values(self) -> IntoValues<K, V, A> { unimplemented!() }

  /// An iterator visiting all key-value pairs in arbitrary order. The iterator element type is `(&'a K, &'a V)`.
  pub fn iter(&self) -> Iter<'_, K, V> { unimplemented!() }

  /// An iterator visiting all key-value pairs in arbitrary order, with mutable references to the values. The iterator element type is `(&'a K, &'a mut V)`.
  pub fn iter_mut(&mut self) -> IterMut<'_, K, V> { unimplemented!() }

  /// Returns the number of elements in the map.
  pub fn len(&self) -> usize { unimplemented!() }

  /// Returns `true` if the map contains no elements.
  pub fn is_empty(&self) -> bool { unimplemented!() }

  /// Clears the map, returning all key-value pairs as an iterator. Keeps the allocated memory for reuse.
  pub fn drain(&mut self) -> Drain<'_, K, V, A> { unimplemented!() }

  /// Creates an iterator which uses a closure to determine if an element (key-value pair) should be removed.
  pub fn extract_if(&mut self, pred: F) -> ExtractIf<'_, K, V, F, A> { unimplemented!() }

  /// Retains only the elements specified by the predicate.
  pub fn retain(&mut self, f: F) -> () { unimplemented!() }

  /// Clears the map, removing all key-value pairs. Keeps the allocated memory for reuse.
  pub fn clear(&mut self) -> () { unimplemented!() }

  /// Returns a reference to the map's [`BuildHasher`].
  pub fn hasher(&self) -> &S { unimplemented!() }
}
