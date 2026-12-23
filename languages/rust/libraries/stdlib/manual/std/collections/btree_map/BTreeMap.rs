use std::collections::btree_map::BTreeMap;

/// An ordered map based on a B-Tree.
impl BTreeMap {

  /// Moves all elements from other into self, leaving other empty.
  pub fn append(&mut self, other: &mut BTreeMap<K, V, A>) -> () { unimplemented!() }

  /// Use `std::collections::btree_map::BTreeMap::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::collections::btree_map::BTreeMap::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::collections::btree_map::BTreeMap::clamp(self, min: Self, max: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn clamp(self, min: Self, max: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::collections::btree_map::BTreeMap::clamp_to(self, range: R)` to obtain `Selfwhere Self: Sized, R: ClampBounds<Self>,`.
  pub fn clamp_to(self, range: R) -> Selfwhere Self: Sized, R: ClampBounds<Self>, { unimplemented!() }

  /// Clears the map, removing all elements.
  pub fn clear(&mut self) -> () { unimplemented!() }

  /// Use `std::collections::btree_map::BTreeMap::clone(&self)` to obtain `BTreeMap<K, V, A>`.
  pub fn clone(&self) -> BTreeMap<K, V, A> { unimplemented!() }

  /// Use `std::collections::btree_map::BTreeMap::clone_from(&mut self, source: &Self)` to obtain `()`.
  pub fn clone_from(&mut self, source: &Self) -> () { unimplemented!() }

  /// Use `std::collections::btree_map::BTreeMap::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `std::collections::btree_map::BTreeMap::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Use `std::collections::btree_map::BTreeMap::cmp(&self, other: &BTreeMap<K, V, A>)` to obtain `Ordering`.
  pub fn cmp(&self, other: &BTreeMap<K, V, A>) -> Ordering { unimplemented!() }

  /// Returns true if the map contains a value for the specified key.
  pub fn contains_key(&self, key: &Q) -> boolwhere K: Borrow<Q> + Ord, Q: Ord + ?Sized, { unimplemented!() }

  /// Creates an empty BTreeMap.
  pub fn default() -> BTreeMap<K, V> { unimplemented!() }

  /// Use `std::collections::btree_map::BTreeMap::drop(&mut self)` to obtain `()`.
  pub fn drop(&mut self) -> () { unimplemented!() }

  /// Gets the given key’s corresponding entry in the map for in-place manipulation.
  pub fn entry(&mut self, key: K) -> Entry<'_, K, V, A>where K: Ord, { unimplemented!() }

  /// Use `std::collections::btree_map::BTreeMap::eq(&self, other: &BTreeMap<K, V, A>)` to obtain `bool`.
  pub fn eq(&self, other: &BTreeMap<K, V, A>) -> bool { unimplemented!() }

  /// Use `std::collections::btree_map::BTreeMap::extend(&mut self, iter: I)` to obtain `()`.
  pub fn extend(&mut self, iter: I) -> () { unimplemented!() }

  /// Use `std::collections::btree_map::BTreeMap::extend_one(&mut self, _: (&'a K, &'a V))` to obtain `()`.
  pub fn extend_one(&mut self, _: (&'a K, &'a V)) -> () { unimplemented!() }

  /// Use `std::collections::btree_map::BTreeMap::extend_reserve(&mut self, additional: usize)` to obtain `()`.
  pub fn extend_reserve(&mut self, additional: usize) -> () { unimplemented!() }

  /// Creates an iterator that visits elements (key-value pairs) in the specified range in ascending key order and uses a closure to determine if an element should be removed.
  pub fn extract_if( &mut self, range: R, pred: F, ) -> ExtractIf<'_, K, V, R, F, A> ⓘwhere K: Ord, R: RangeBounds<K>, F: FnMut(&K, &mut V) -> bool, { unimplemented!() }

  /// Returns the first entry in the map for in-place manipulation. The key of this entry is the minimum key in the map.
  pub fn first_entry(&mut self) -> Option<OccupiedEntry<'_, K, V, A>>where K: Ord, { unimplemented!() }

  /// Returns the first key-value pair in the map. The key in this pair is the minimum key in the map.
  pub fn first_key_value(&self) -> Option<(&K, &V)>where K: Ord, { unimplemented!() }

  /// Use `std::collections::btree_map::BTreeMap::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Converts a [(K, V); N] into a BTreeMap<K, V>.
  pub fn from(arr: [(K, V); N]) -> BTreeMap<K, V> { unimplemented!() }

  /// Constructs a BTreeMap<K, V> from an iterator of key-value pairs.
  pub fn from_iter(iter: I) -> BTreeMap<K, V>where I: IntoIterator<Item = (K, V)>, { unimplemented!() }

  /// Use `std::collections::btree_map::BTreeMap::ge(&self, other: &Rhs)` to obtain `bool`.
  pub fn ge(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Returns a reference to the value corresponding to the key.
  pub fn get(&self, key: &Q) -> Option<&V>where K: Borrow<Q> + Ord, Q: Ord + ?Sized, { unimplemented!() }

  /// Returns the key-value pair corresponding to the supplied key. This is potentially useful:
  pub fn get_key_value(&self, k: &Q) -> Option<(&K, &V)>where K: Borrow<Q> + Ord, Q: Ord + ?Sized, { unimplemented!() }

  /// Returns a mutable reference to the value corresponding to the key.
  pub fn get_mut(&mut self, key: &Q) -> Option<&mut V>where K: Borrow<Q> + Ord, Q: Ord + ?Sized, { unimplemented!() }

  /// Use `std::collections::btree_map::BTreeMap::gt(&self, other: &Rhs)` to obtain `bool`.
  pub fn gt(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::collections::btree_map::BTreeMap::hash(&self, state: &mut H)` to obtain `()`.
  pub fn hash(&self, state: &mut H) -> () { unimplemented!() }

  /// Use `std::collections::btree_map::BTreeMap::hash_slice(data: &[Self], state: &mut H)` to obtain `()`.
  pub fn hash_slice(data: &[Self], state: &mut H) -> () { unimplemented!() }

  /// Returns a reference to the value corresponding to the supplied key.
  pub fn index(&self, key: &Q) -> &V { unimplemented!() }

  /// Inserts a key-value pair into the map.
  pub fn insert(&mut self, key: K, value: V) -> Option<V>where K: Ord, { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Use `std::collections::btree_map::BTreeMap::into_iter(self)` to obtain `Iter<'a, K, V> ⓘ`.
  pub fn into_iter(self) -> Iter<'a, K, V> ⓘ { unimplemented!() }

  /// Creates a consuming iterator visiting all the keys, in sorted order. The map cannot be used after calling this. The iterator element type is K.
  pub fn into_keys(self) -> IntoKeys<K, V, A> ⓘ { unimplemented!() }

  /// Creates a consuming iterator visiting all the values, in order by key. The map cannot be used after calling this. The iterator element type is V.
  pub fn into_values(self) -> IntoValues<K, V, A> ⓘ { unimplemented!() }

  /// Returns true if the map contains no elements.
  pub fn is_empty(&self) -> bool { unimplemented!() }

  /// Gets an iterator over the entries of the map, sorted by key.
  pub fn iter(&self) -> Iter<'_, K, V> ⓘ { unimplemented!() }

  /// Gets a mutable iterator over the entries of the map, sorted by key.
  pub fn iter_mut(&mut self) -> IterMut<'_, K, V> ⓘ { unimplemented!() }

  /// Gets an iterator over the keys of the map, in sorted order.
  pub fn keys(&self) -> Keys<'_, K, V> ⓘ { unimplemented!() }

  /// Returns the last entry in the map for in-place manipulation. The key of this entry is the maximum key in the map.
  pub fn last_entry(&mut self) -> Option<OccupiedEntry<'_, K, V, A>>where K: Ord, { unimplemented!() }

  /// Returns the last key-value pair in the map. The key in this pair is the maximum key in the map.
  pub fn last_key_value(&self) -> Option<(&K, &V)>where K: Ord, { unimplemented!() }

  /// Use `std::collections::btree_map::BTreeMap::le(&self, other: &Rhs)` to obtain `bool`.
  pub fn le(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Returns the number of elements in the map.
  pub fn len(&self) -> usize { unimplemented!() }

  /// Returns a Cursor pointing at the gap before the smallest key greater than the given bound.
  pub fn lower_bound(&self, bound: Bound<&Q>) -> Cursor<'_, K, V>where K: Borrow<Q> + Ord, Q: Ord + ?Sized, { unimplemented!() }

  /// Returns a CursorMut pointing at the gap before the smallest key greater than the given bound.
  pub fn lower_bound_mut(&mut self, bound: Bound<&Q>) -> CursorMut<'_, K, V, A>where K: Borrow<Q> + Ord, Q: Ord + ?Sized, { unimplemented!() }

  /// Use `std::collections::btree_map::BTreeMap::lt(&self, other: &Rhs)` to obtain `bool`.
  pub fn lt(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::collections::btree_map::BTreeMap::max(self, other: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn max(self, other: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Moves all elements from other into self, leaving other empty.
  pub fn merge( &mut self, other: BTreeMap<K, V, A>, conflict: impl FnMut(&K, V, V) -> V, ) -> () { unimplemented!() }

  /// Use `std::collections::btree_map::BTreeMap::min(self, other: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn min(self, other: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::collections::btree_map::BTreeMap::ne(&self, other: &Rhs)` to obtain `bool`.
  pub fn ne(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Makes a new, empty BTreeMap.
  pub fn new() -> BTreeMap<K, V> { unimplemented!() }

  /// Makes a new empty BTreeMap with a reasonable choice for B.
  pub fn new_in(alloc: A) -> BTreeMap<K, V, A> { unimplemented!() }

  /// Use `std::collections::btree_map::BTreeMap::partial_cmp(&self, other: &BTreeMap<K, V, A>)` to obtain `Option<Ordering>`.
  pub fn partial_cmp(&self, other: &BTreeMap<K, V, A>) -> Option<Ordering> { unimplemented!() }

  /// Use `std::collections::btree_map::BTreeMap::pin_drop(self: Pin<&mut Self>)` to obtain `()`.
  pub fn pin_drop(self: Pin<&mut Self>) -> () { unimplemented!() }

  /// Removes and returns the first element in the map. The key of this element is the minimum key that was in the map.
  pub fn pop_first(&mut self) -> Option<(K, V)>where K: Ord, { unimplemented!() }

  /// Removes and returns the last element in the map. The key of this element is the maximum key that was in the map.
  pub fn pop_last(&mut self) -> Option<(K, V)>where K: Ord, { unimplemented!() }

  /// Constructs a double-ended iterator over a sub-range of elements in the map. The simplest way is to use the range syntax min..max, thus range(min..max) will yield elements from min (inclusive) to max (exclusive). The range may also be entered as (Bound<T>, Bound<T>), so for example range((Excluded(4), Included(10))) will yield a left-exclusive, right-inclusive range from 4 to 10.
  pub fn range(&self, range: R) -> Range<'_, K, V> ⓘwhere T: Ord + ?Sized, K: Borrow<T> + Ord, R: RangeBounds<T>, { unimplemented!() }

  /// Constructs a mutable double-ended iterator over a sub-range of elements in the map. The simplest way is to use the range syntax min..max, thus range(min..max) will yield elements from min (inclusive) to max (exclusive). The range may also be entered as (Bound<T>, Bound<T>), so for example range((Excluded(4), Included(10))) will yield a left-exclusive, right-inclusive range from 4 to 10.
  pub fn range_mut(&mut self, range: R) -> RangeMut<'_, K, V> ⓘwhere T: Ord + ?Sized, K: Borrow<T> + Ord, R: RangeBounds<T>, { unimplemented!() }

  /// Removes a key from the map, returning the value at the key if the key was previously in the map.
  pub fn remove(&mut self, key: &Q) -> Option<V>where K: Borrow<Q> + Ord, Q: Ord + ?Sized, { unimplemented!() }

  /// Removes a key from the map, returning the stored key and value if the key was previously in the map.
  pub fn remove_entry(&mut self, key: &Q) -> Option<(K, V)>where K: Borrow<Q> + Ord, Q: Ord + ?Sized, { unimplemented!() }

  /// Retains only the elements specified by the predicate.
  pub fn retain(&mut self, f: F) -> () { unimplemented!() }

  /// Splits the collection into two at the given key. Returns everything after the given key, including the key. If the key is not present, the split will occur at the nearest greater key, or return an empty map if no such key exists.
  pub fn split_off(&mut self, key: &Q) -> BTreeMap<K, V, A>where Q: Ord + ?Sized, K: Borrow<Q> + Ord, A: Clone, { unimplemented!() }

  /// Use `std::collections::btree_map::BTreeMap::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Use `std::collections::btree_map::BTreeMap::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Tries to insert a key-value pair into the map, and returns a mutable reference to the value in the entry.
  pub fn try_insert( &mut self, key: K, value: V, ) -> Result<&mut V, OccupiedError<'_, K, V, A>>where K: Ord, { unimplemented!() }

  /// Use `std::collections::btree_map::BTreeMap::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::collections::btree_map::BTreeMap::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

  /// Returns a Cursor pointing at the gap after the greatest key smaller than the given bound.
  pub fn upper_bound(&self, bound: Bound<&Q>) -> Cursor<'_, K, V>where K: Borrow<Q> + Ord, Q: Ord + ?Sized, { unimplemented!() }

  /// Returns a CursorMut pointing at the gap after the greatest key smaller than the given bound.
  pub fn upper_bound_mut(&mut self, bound: Bound<&Q>) -> CursorMut<'_, K, V, A>where K: Borrow<Q> + Ord, Q: Ord + ?Sized, { unimplemented!() }

  /// Gets an iterator over the values of the map, in order by key.
  pub fn values(&self) -> Values<'_, K, V> ⓘ { unimplemented!() }

  /// Gets a mutable iterator over the values of the map, in order by key.
  pub fn values_mut(&mut self) -> ValuesMut<'_, K, V> ⓘ { unimplemented!() }

}
