use std::range::RangeInclusive;

/// A range bounded inclusively below and above.
impl RangeInclusive {

  /// Use `std::range::RangeInclusive::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::range::RangeInclusive::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::range::RangeInclusive::clone(&self)` to obtain `RangeInclusive<Idx>`.
  pub fn clone(&self) -> RangeInclusive<Idx> { unimplemented!() }

  /// Use `std::range::RangeInclusive::clone_from(&mut self, source: &Self)` to obtain `()`.
  pub fn clone_from(&mut self, source: &Self) -> () { unimplemented!() }

  /// Use `std::range::RangeInclusive::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `std::range::RangeInclusive::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Returns true if item is contained in the range.
  pub fn contains(&self, item: &U) -> boolwhere Idx: PartialOrd<U>, U: PartialOrd<Idx> + ?Sized, { unimplemented!() }

  /// Use `std::range::RangeInclusive::end_bound(&self)` to obtain `Bound<&T>`.
  pub fn end_bound(&self) -> Bound<&T> { unimplemented!() }

  /// Use `std::range::RangeInclusive::eq(&self, other: &RangeInclusive<Idx>)` to obtain `bool`.
  pub fn eq(&self, other: &RangeInclusive<Idx>) -> bool { unimplemented!() }

  /// Use `std::range::RangeInclusive::fmt(&self, fmt: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, fmt: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Use `std::range::RangeInclusive::from(value: RangeInclusive<T>)` to obtain `RangeInclusive<T> ⓘ`.
  pub fn from(value: RangeInclusive<T>) -> RangeInclusive<T> ⓘ { unimplemented!() }

  /// Use `std::range::RangeInclusive::get( self, slice: &ByteStr, )` to obtain `Option<&<RangeInclusive<usize> as SliceIndex<ByteStr>>::Output>`.
  pub fn get( self, slice: &ByteStr, ) -> Option<&<RangeInclusive<usize> as SliceIndex<ByteStr>>::Output> { unimplemented!() }

  /// Use `std::range::RangeInclusive::get_mut( self, slice: &mut ByteStr, )` to obtain `Option<&mut <RangeInclusive<usize> as SliceIndex<ByteStr>>::Output>`.
  pub fn get_mut( self, slice: &mut ByteStr, ) -> Option<&mut <RangeInclusive<usize> as SliceIndex<ByteStr>>::Output> { unimplemented!() }

  /// Use `std::range::RangeInclusive::get_unchecked( self, slice: *const ByteStr, )` to obtain `*const <RangeInclusive<usize> as SliceIndex<ByteStr>>::Output`.
  pub fn get_unchecked( self, slice: *const ByteStr, ) -> *const <RangeInclusive<usize> as SliceIndex<ByteStr>>::Output { unimplemented!() }

  /// Use `std::range::RangeInclusive::get_unchecked_mut( self, slice: *mut ByteStr, )` to obtain `*mut <RangeInclusive<usize> as SliceIndex<ByteStr>>::Output`.
  pub fn get_unchecked_mut( self, slice: *mut ByteStr, ) -> *mut <RangeInclusive<usize> as SliceIndex<ByteStr>>::Output { unimplemented!() }

  /// Use `std::range::RangeInclusive::hash(&self, state: &mut __H)` to obtain `()`.
  pub fn hash(&self, state: &mut __H) -> () { unimplemented!() }

  /// Use `std::range::RangeInclusive::hash_slice(data: &[Self], state: &mut H)` to obtain `()`.
  pub fn hash_slice(data: &[Self], state: &mut H) -> () { unimplemented!() }

  /// Use `std::range::RangeInclusive::index( self, slice: &ByteStr, )` to obtain `&<RangeInclusive<usize> as SliceIndex<ByteStr>>::Output`.
  pub fn index( self, slice: &ByteStr, ) -> &<RangeInclusive<usize> as SliceIndex<ByteStr>>::Output { unimplemented!() }

  /// Use `std::range::RangeInclusive::index_mut( self, slice: &mut ByteStr, )` to obtain `&mut <RangeInclusive<usize> as SliceIndex<ByteStr>>::Output`.
  pub fn index_mut( self, slice: &mut ByteStr, ) -> &mut <RangeInclusive<usize> as SliceIndex<ByteStr>>::Output { unimplemented!() }

  /// Use `std::range::RangeInclusive::intersect(self, other: R)` to obtain `(Bound<T>, Bound<T>)where Self: Sized, T: Ord, R: IntoBounds<T>,`.
  pub fn intersect(self, other: R) -> (Bound<T>, Bound<T>)where Self: Sized, T: Ord, R: IntoBounds<T>, { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Use `std::range::RangeInclusive::into_bounds(self)` to obtain `(Bound<T>, Bound<T>)`.
  pub fn into_bounds(self) -> (Bound<T>, Bound<T>) { unimplemented!() }

  /// Use `std::range::RangeInclusive::into_iter(self)` to obtain `<RangeInclusive<A> as IntoIterator>::IntoIter`.
  pub fn into_iter(self) -> <RangeInclusive<A> as IntoIterator>::IntoIter { unimplemented!() }

  /// Returns true if the range contains no items.
  pub fn is_empty(&self) -> boolwhere Idx: PartialOrd, { unimplemented!() }

  /// Use `std::range::RangeInclusive::is_in_bounds(&self, len: usize)` to obtain `bool`.
  pub fn is_in_bounds(&self, len: usize) -> bool { unimplemented!() }

  /// Use `std::range::RangeInclusive::is_overlapping(&self, other: &RangeInclusive<usize>)` to obtain `bool`.
  pub fn is_overlapping(&self, other: &RangeInclusive<usize>) -> bool { unimplemented!() }

  /// Creates an iterator over the elements within this range.
  pub fn iter(&self) -> RangeInclusiveIter<Idx> ⓘ { unimplemented!() }

  /// Use `std::range::RangeInclusive::ne(&self, other: &Rhs)` to obtain `bool`.
  pub fn ne(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Chooses a random number within the range.
  pub fn sample(&self, source: &mut (impl Rng + ?Sized)) -> i8 { unimplemented!() }

  /// Use `std::range::RangeInclusive::start_bound(&self)` to obtain `Bound<&T>`.
  pub fn start_bound(&self) -> Bound<&T> { unimplemented!() }

  /// Use `std::range::RangeInclusive::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Use `std::range::RangeInclusive::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::range::RangeInclusive::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::range::RangeInclusive::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
