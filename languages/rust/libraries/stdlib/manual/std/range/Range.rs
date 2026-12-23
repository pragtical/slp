use std::range::Range;

/// A (half-open) range bounded inclusively below and exclusively above.
impl Range {

  /// Use `std::range::Range::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::range::Range::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::range::Range::clone(&self)` to obtain `Range<Idx>`.
  pub fn clone(&self) -> Range<Idx> { unimplemented!() }

  /// Use `std::range::Range::clone_from(&mut self, source: &Self)` to obtain `()`.
  pub fn clone_from(&mut self, source: &Self) -> () { unimplemented!() }

  /// Use `std::range::Range::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `std::range::Range::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Returns true if item is contained in the range.
  pub fn contains(&self, item: &U) -> boolwhere Idx: PartialOrd<U>, U: PartialOrd<Idx> + ?Sized, { unimplemented!() }

  /// Use `std::range::Range::default()` to obtain `Range<Idx>`.
  pub fn default() -> Range<Idx> { unimplemented!() }

  /// Use `std::range::Range::end_bound(&self)` to obtain `Bound<&T>`.
  pub fn end_bound(&self) -> Bound<&T> { unimplemented!() }

  /// Use `std::range::Range::eq(&self, other: &Range<Idx>)` to obtain `bool`.
  pub fn eq(&self, other: &Range<Idx>) -> bool { unimplemented!() }

  /// Use `std::range::Range::fmt(&self, fmt: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, fmt: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Use `std::range::Range::from(value: Range<T>)` to obtain `Range<T> ⓘ`.
  pub fn from(value: Range<T>) -> Range<T> ⓘ { unimplemented!() }

  /// Use `std::range::Range::get( self, slice: &ByteStr, )` to obtain `Option<&<Range<usize> as SliceIndex<ByteStr>>::Output>`.
  pub fn get( self, slice: &ByteStr, ) -> Option<&<Range<usize> as SliceIndex<ByteStr>>::Output> { unimplemented!() }

  /// Use `std::range::Range::get_mut( self, slice: &mut ByteStr, )` to obtain `Option<&mut <Range<usize> as SliceIndex<ByteStr>>::Output>`.
  pub fn get_mut( self, slice: &mut ByteStr, ) -> Option<&mut <Range<usize> as SliceIndex<ByteStr>>::Output> { unimplemented!() }

  /// Use `std::range::Range::get_unchecked( self, slice: *const ByteStr, )` to obtain `*const <Range<usize> as SliceIndex<ByteStr>>::Output`.
  pub fn get_unchecked( self, slice: *const ByteStr, ) -> *const <Range<usize> as SliceIndex<ByteStr>>::Output { unimplemented!() }

  /// Use `std::range::Range::get_unchecked_mut( self, slice: *mut ByteStr, )` to obtain `*mut <Range<usize> as SliceIndex<ByteStr>>::Output`.
  pub fn get_unchecked_mut( self, slice: *mut ByteStr, ) -> *mut <Range<usize> as SliceIndex<ByteStr>>::Output { unimplemented!() }

  /// Use `std::range::Range::hash(&self, state: &mut __H)` to obtain `()`.
  pub fn hash(&self, state: &mut __H) -> () { unimplemented!() }

  /// Use `std::range::Range::hash_slice(data: &[Self], state: &mut H)` to obtain `()`.
  pub fn hash_slice(data: &[Self], state: &mut H) -> () { unimplemented!() }

  /// Use `std::range::Range::index( self, slice: &ByteStr, )` to obtain `&<Range<usize> as SliceIndex<ByteStr>>::Output`.
  pub fn index( self, slice: &ByteStr, ) -> &<Range<usize> as SliceIndex<ByteStr>>::Output { unimplemented!() }

  /// Use `std::range::Range::index_mut( self, slice: &mut ByteStr, )` to obtain `&mut <Range<usize> as SliceIndex<ByteStr>>::Output`.
  pub fn index_mut( self, slice: &mut ByteStr, ) -> &mut <Range<usize> as SliceIndex<ByteStr>>::Output { unimplemented!() }

  /// Use `std::range::Range::intersect(self, other: R)` to obtain `(Bound<T>, Bound<T>)where Self: Sized, T: Ord, R: IntoBounds<T>,`.
  pub fn intersect(self, other: R) -> (Bound<T>, Bound<T>)where Self: Sized, T: Ord, R: IntoBounds<T>, { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Use `std::range::Range::into_bounds(self)` to obtain `(Bound<T>, Bound<T>)`.
  pub fn into_bounds(self) -> (Bound<T>, Bound<T>) { unimplemented!() }

  /// Use `std::range::Range::into_iter(self)` to obtain `<Range<A> as IntoIterator>::IntoIter`.
  pub fn into_iter(self) -> <Range<A> as IntoIterator>::IntoIter { unimplemented!() }

  /// Returns true if the range contains no items.
  pub fn is_empty(&self) -> boolwhere Idx: PartialOrd, { unimplemented!() }

  /// Use `std::range::Range::is_in_bounds(&self, len: usize)` to obtain `bool`.
  pub fn is_in_bounds(&self, len: usize) -> bool { unimplemented!() }

  /// Use `std::range::Range::is_overlapping(&self, other: &Range<usize>)` to obtain `bool`.
  pub fn is_overlapping(&self, other: &Range<usize>) -> bool { unimplemented!() }

  /// Creates an iterator over the elements within this range.
  pub fn iter(&self) -> RangeIter<Idx> ⓘ { unimplemented!() }

  /// Use `std::range::Range::ne(&self, other: &Rhs)` to obtain `bool`.
  pub fn ne(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::range::Range::start_bound(&self)` to obtain `Bound<&T>`.
  pub fn start_bound(&self) -> Bound<&T> { unimplemented!() }

  /// Use `std::range::Range::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Use `std::range::Range::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::range::Range::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::range::Range::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
