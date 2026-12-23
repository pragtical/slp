use std::collections::btree_set::BTreeSet;

/// An ordered set based on a B-Tree.
impl BTreeSet {

  /// Moves all elements from other into self, leaving other empty.
  pub fn append(&mut self, other: &mut BTreeSet<T, A>) -> () { unimplemented!() }

  /// Returns the intersection of self and rhs as a new BTreeSet<T>.
  pub fn bitand(self, rhs: &BTreeSet<T, A>) -> BTreeSet<T, A> { unimplemented!() }

  /// Returns the union of self and rhs as a new BTreeSet<T>.
  pub fn bitor(self, rhs: &BTreeSet<T, A>) -> BTreeSet<T, A> { unimplemented!() }

  /// Returns the symmetric difference of self and rhs as a new BTreeSet<T>.
  pub fn bitxor(self, rhs: &BTreeSet<T, A>) -> BTreeSet<T, A> { unimplemented!() }

  /// Use `std::collections::btree_set::BTreeSet::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::collections::btree_set::BTreeSet::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::collections::btree_set::BTreeSet::clamp(self, min: Self, max: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn clamp(self, min: Self, max: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::collections::btree_set::BTreeSet::clamp_to(self, range: R)` to obtain `Selfwhere Self: Sized, R: ClampBounds<Self>,`.
  pub fn clamp_to(self, range: R) -> Selfwhere Self: Sized, R: ClampBounds<Self>, { unimplemented!() }

  /// Clears the set, removing all elements.
  pub fn clear(&mut self) -> () { unimplemented!() }

  /// Use `std::collections::btree_set::BTreeSet::clone(&self)` to obtain `BTreeSet<T, A>`.
  pub fn clone(&self) -> BTreeSet<T, A> { unimplemented!() }

  /// Use `std::collections::btree_set::BTreeSet::clone_from(&mut self, source: &BTreeSet<T, A>)` to obtain `()`.
  pub fn clone_from(&mut self, source: &BTreeSet<T, A>) -> () { unimplemented!() }

  /// Use `std::collections::btree_set::BTreeSet::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `std::collections::btree_set::BTreeSet::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Use `std::collections::btree_set::BTreeSet::cmp(&self, other: &BTreeSet<T, A>)` to obtain `Ordering`.
  pub fn cmp(&self, other: &BTreeSet<T, A>) -> Ordering { unimplemented!() }

  /// Returns true if the set contains an element equal to the value.
  pub fn contains(&self, value: &Q) -> boolwhere T: Borrow<Q> + Ord, Q: Ord + ?Sized, { unimplemented!() }

  /// Creates an empty BTreeSet.
  pub fn default() -> BTreeSet<T> { unimplemented!() }

  /// Visits the elements representing the difference, i.e., the elements that are in self but not in other, in ascending order.
  pub fn difference( &'a self, other: &'a BTreeSet<T, A>, ) -> Difference<'a, T, A> ⓘwhere T: Ord, { unimplemented!() }

  /// Gets the given value’s corresponding entry in the set for in-place manipulation.
  pub fn entry(&mut self, value: T) -> Entry<'_, T, A>where T: Ord, { unimplemented!() }

  /// Use `std::collections::btree_set::BTreeSet::eq(&self, other: &BTreeSet<T, A>)` to obtain `bool`.
  pub fn eq(&self, other: &BTreeSet<T, A>) -> bool { unimplemented!() }

  /// Use `std::collections::btree_set::BTreeSet::extend(&mut self, iter: I)` to obtain `()`.
  pub fn extend(&mut self, iter: I) -> () { unimplemented!() }

  /// Use `std::collections::btree_set::BTreeSet::extend_one(&mut self, _: &'a T)` to obtain `()`.
  pub fn extend_one(&mut self, _: &'a T) -> () { unimplemented!() }

  /// Use `std::collections::btree_set::BTreeSet::extend_reserve(&mut self, additional: usize)` to obtain `()`.
  pub fn extend_reserve(&mut self, additional: usize) -> () { unimplemented!() }

  /// Creates an iterator that visits elements in the specified range in ascending order and uses a closure to determine if an element should be removed.
  pub fn extract_if( &mut self, range: R, pred: F, ) -> ExtractIf<'_, T, R, F, A> ⓘwhere T: Ord, R: RangeBounds<T>, F: FnMut(&T) -> bool, { unimplemented!() }

  /// Returns a reference to the first element in the set, if any. This element is always the minimum of all elements in the set.
  pub fn first(&self) -> Option<&T>where T: Ord, { unimplemented!() }

  /// Use `std::collections::btree_set::BTreeSet::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Converts a [T; N] into a BTreeSet<T>.
  pub fn from(arr: [T; N]) -> BTreeSet<T> { unimplemented!() }

  /// Use `std::collections::btree_set::BTreeSet::from_iter(iter: I)` to obtain `BTreeSet<T>where I: IntoIterator<Item = T>,`.
  pub fn from_iter(iter: I) -> BTreeSet<T>where I: IntoIterator<Item = T>, { unimplemented!() }

  /// Use `std::collections::btree_set::BTreeSet::ge(&self, other: &Rhs)` to obtain `bool`.
  pub fn ge(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Returns a reference to the element in the set, if any, that is equal to the value.
  pub fn get(&self, value: &Q) -> Option<&T>where T: Borrow<Q> + Ord, Q: Ord + ?Sized, { unimplemented!() }

  /// Inserts the given value into the set if it is not present, then returns a reference to the value in the set.
  pub fn get_or_insert(&mut self, value: T) -> &Twhere T: Ord, { unimplemented!() }

  /// Inserts a value computed from f into the set if the given value is not present, then returns a reference to the value in the set.
  pub fn get_or_insert_with(&mut self, value: &Q, f: F) -> &Twhere T: Borrow<Q> + Ord, Q: Ord + ?Sized, F: FnOnce(&Q) -> T, { unimplemented!() }

  /// Use `std::collections::btree_set::BTreeSet::gt(&self, other: &Rhs)` to obtain `bool`.
  pub fn gt(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::collections::btree_set::BTreeSet::hash(&self, state: &mut H)` to obtain `()`.
  pub fn hash(&self, state: &mut H) -> () { unimplemented!() }

  /// Use `std::collections::btree_set::BTreeSet::hash_slice(data: &[Self], state: &mut H)` to obtain `()`.
  pub fn hash_slice(data: &[Self], state: &mut H) -> () { unimplemented!() }

  /// Adds a value to the set.
  pub fn insert(&mut self, value: T) -> boolwhere T: Ord, { unimplemented!() }

  /// Visits the elements representing the intersection, i.e., the elements that are both in self and other, in ascending order.
  pub fn intersection( &'a self, other: &'a BTreeSet<T, A>, ) -> Intersection<'a, T, A> ⓘwhere T: Ord, { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Gets an iterator for moving out the BTreeSet’s contents in ascending order.
  pub fn into_iter(self) -> IntoIter<T, A> ⓘ { unimplemented!() }

  /// Returns true if self has no elements in common with other. This is equivalent to checking for an empty intersection.
  pub fn is_disjoint(&self, other: &BTreeSet<T, A>) -> boolwhere T: Ord, { unimplemented!() }

  /// Returns true if the set contains no elements.
  pub fn is_empty(&self) -> bool { unimplemented!() }

  /// Returns true if the set is a subset of another, i.e., other contains at least all the elements in self.
  pub fn is_subset(&self, other: &BTreeSet<T, A>) -> boolwhere T: Ord, { unimplemented!() }

  /// Returns true if the set is a superset of another, i.e., self contains at least all the elements in other.
  pub fn is_superset(&self, other: &BTreeSet<T, A>) -> boolwhere T: Ord, { unimplemented!() }

  /// Gets an iterator that visits the elements in the BTreeSet in ascending order.
  pub fn iter(&self) -> Iter<'_, T> ⓘ { unimplemented!() }

  /// Returns a reference to the last element in the set, if any. This element is always the maximum of all elements in the set.
  pub fn last(&self) -> Option<&T>where T: Ord, { unimplemented!() }

  /// Use `std::collections::btree_set::BTreeSet::le(&self, other: &Rhs)` to obtain `bool`.
  pub fn le(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Returns the number of elements in the set.
  pub fn len(&self) -> usize { unimplemented!() }

  /// Returns a Cursor pointing at the gap before the smallest element greater than the given bound.
  pub fn lower_bound(&self, bound: Bound<&Q>) -> Cursor<'_, T>where T: Borrow<Q> + Ord, Q: Ord + ?Sized, { unimplemented!() }

  /// Returns a CursorMut pointing at the gap before the smallest element greater than the given bound.
  pub fn lower_bound_mut(&mut self, bound: Bound<&Q>) -> CursorMut<'_, T, A>where T: Borrow<Q> + Ord, Q: Ord + ?Sized, { unimplemented!() }

  /// Use `std::collections::btree_set::BTreeSet::lt(&self, other: &Rhs)` to obtain `bool`.
  pub fn lt(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::collections::btree_set::BTreeSet::max(self, other: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn max(self, other: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::collections::btree_set::BTreeSet::min(self, other: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn min(self, other: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::collections::btree_set::BTreeSet::ne(&self, other: &Rhs)` to obtain `bool`.
  pub fn ne(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Makes a new, empty BTreeSet.
  pub fn new() -> BTreeSet<T> { unimplemented!() }

  /// Makes a new BTreeSet with a reasonable choice of B.
  pub fn new_in(alloc: A) -> BTreeSet<T, A> { unimplemented!() }

  /// Use `std::collections::btree_set::BTreeSet::partial_cmp(&self, other: &BTreeSet<T, A>)` to obtain `Option<Ordering>`.
  pub fn partial_cmp(&self, other: &BTreeSet<T, A>) -> Option<Ordering> { unimplemented!() }

  /// Removes the first element from the set and returns it, if any. The first element is always the minimum element in the set.
  pub fn pop_first(&mut self) -> Option<T>where T: Ord, { unimplemented!() }

  /// Removes the last element from the set and returns it, if any. The last element is always the maximum element in the set.
  pub fn pop_last(&mut self) -> Option<T>where T: Ord, { unimplemented!() }

  /// Constructs a double-ended iterator over a sub-range of elements in the set. The simplest way is to use the range syntax min..max, thus range(min..max) will yield elements from min (inclusive) to max (exclusive). The range may also be entered as (Bound<T>, Bound<T>), so for example range((Excluded(4), Included(10))) will yield a left-exclusive, right-inclusive range from 4 to 10.
  pub fn range(&self, range: R) -> Range<'_, T> ⓘwhere K: Ord + ?Sized, T: Borrow<K> + Ord, R: RangeBounds<K>, { unimplemented!() }

  /// If the set contains an element equal to the value, removes it from the set and drops it. Returns whether such an element was present.
  pub fn remove(&mut self, value: &Q) -> boolwhere T: Borrow<Q> + Ord, Q: Ord + ?Sized, { unimplemented!() }

  /// Adds a value to the set, replacing the existing element, if any, that is equal to the value. Returns the replaced element.
  pub fn replace(&mut self, value: T) -> Option<T>where T: Ord, { unimplemented!() }

  /// Retains only the elements specified by the predicate.
  pub fn retain(&mut self, f: F) -> () { unimplemented!() }

  /// Splits the collection into two at the value. Returns a new collection with all elements greater than or equal to the value.
  pub fn split_off(&mut self, value: &Q) -> BTreeSet<T, A>where Q: Ord + ?Sized, T: Borrow<Q> + Ord, A: Clone, { unimplemented!() }

  /// Returns the difference of self and rhs as a new BTreeSet<T>.
  pub fn sub(self, rhs: &BTreeSet<T, A>) -> BTreeSet<T, A> { unimplemented!() }

  /// Visits the elements representing the symmetric difference, i.e., the elements that are in self or in other but not in both, in ascending order.
  pub fn symmetric_difference( &'a self, other: &'a BTreeSet<T, A>, ) -> SymmetricDifference<'a, T> ⓘwhere T: Ord, { unimplemented!() }

  /// Removes and returns the element in the set, if any, that is equal to the value.
  pub fn take(&mut self, value: &Q) -> Option<T>where T: Borrow<Q> + Ord, Q: Ord + ?Sized, { unimplemented!() }

  /// Use `std::collections::btree_set::BTreeSet::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Use `std::collections::btree_set::BTreeSet::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::collections::btree_set::BTreeSet::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::collections::btree_set::BTreeSet::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

  /// Visits the elements representing the union, i.e., all the elements in self or other, without duplicates, in ascending order.
  pub fn union(&'a self, other: &'a BTreeSet<T, A>) -> Union<'a, T> ⓘwhere T: Ord, { unimplemented!() }

  /// Returns a Cursor pointing at the gap after the greatest element smaller than the given bound.
  pub fn upper_bound(&self, bound: Bound<&Q>) -> Cursor<'_, T>where T: Borrow<Q> + Ord, Q: Ord + ?Sized, { unimplemented!() }

  /// Returns a CursorMut pointing at the gap after the greatest element smaller than the given bound.
  pub fn upper_bound_mut(&mut self, bound: Bound<&Q>) -> CursorMut<'_, T, A>where T: Borrow<Q> + Ord, Q: Ord + ?Sized, { unimplemented!() }

}
