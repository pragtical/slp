use std::range::RangeFrom;

/// A range only bounded inclusively below.
impl RangeFrom {

  /// Use `std::range::RangeFrom::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::range::RangeFrom::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::range::RangeFrom::bound(self)` to obtain `(OneSidedRangeBound, T)`.
  pub fn bound(self) -> (OneSidedRangeBound, T) { unimplemented!() }

  /// Use `std::range::RangeFrom::clone(&self)` to obtain `RangeFrom<Idx>`.
  pub fn clone(&self) -> RangeFrom<Idx> { unimplemented!() }

  /// Use `std::range::RangeFrom::clone_from(&mut self, source: &Self)` to obtain `()`.
  pub fn clone_from(&mut self, source: &Self) -> () { unimplemented!() }

  /// Use `std::range::RangeFrom::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `std::range::RangeFrom::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Returns true if item is contained in the range.
  pub fn contains(&self, item: &U) -> boolwhere Idx: PartialOrd<U>, U: PartialOrd<Idx> + ?Sized, { unimplemented!() }

  /// Use `std::range::RangeFrom::end_bound(&self)` to obtain `Bound<&T>`.
  pub fn end_bound(&self) -> Bound<&T> { unimplemented!() }

  /// Use `std::range::RangeFrom::eq(&self, other: &RangeFrom<Idx>)` to obtain `bool`.
  pub fn eq(&self, other: &RangeFrom<Idx>) -> bool { unimplemented!() }

  /// Use `std::range::RangeFrom::fmt(&self, fmt: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, fmt: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Use `std::range::RangeFrom::from(value: RangeFrom<T>)` to obtain `RangeFrom<T> ⓘ`.
  pub fn from(value: RangeFrom<T>) -> RangeFrom<T> ⓘ { unimplemented!() }

  /// Use `std::range::RangeFrom::get( self, slice: &ByteStr, )` to obtain `Option<&<RangeFrom<usize> as SliceIndex<ByteStr>>::Output>`.
  pub fn get( self, slice: &ByteStr, ) -> Option<&<RangeFrom<usize> as SliceIndex<ByteStr>>::Output> { unimplemented!() }

  /// Use `std::range::RangeFrom::get_mut( self, slice: &mut ByteStr, )` to obtain `Option<&mut <RangeFrom<usize> as SliceIndex<ByteStr>>::Output>`.
  pub fn get_mut( self, slice: &mut ByteStr, ) -> Option<&mut <RangeFrom<usize> as SliceIndex<ByteStr>>::Output> { unimplemented!() }

  /// Use `std::range::RangeFrom::get_unchecked( self, slice: *const ByteStr, )` to obtain `*const <RangeFrom<usize> as SliceIndex<ByteStr>>::Output`.
  pub fn get_unchecked( self, slice: *const ByteStr, ) -> *const <RangeFrom<usize> as SliceIndex<ByteStr>>::Output { unimplemented!() }

  /// Use `std::range::RangeFrom::get_unchecked_mut( self, slice: *mut ByteStr, )` to obtain `*mut <RangeFrom<usize> as SliceIndex<ByteStr>>::Output`.
  pub fn get_unchecked_mut( self, slice: *mut ByteStr, ) -> *mut <RangeFrom<usize> as SliceIndex<ByteStr>>::Output { unimplemented!() }

  /// Use `std::range::RangeFrom::hash(&self, state: &mut __H)` to obtain `()`.
  pub fn hash(&self, state: &mut __H) -> () { unimplemented!() }

  /// Use `std::range::RangeFrom::hash_slice(data: &[Self], state: &mut H)` to obtain `()`.
  pub fn hash_slice(data: &[Self], state: &mut H) -> () { unimplemented!() }

  /// Use `std::range::RangeFrom::index(&self, index: RangeFrom<usize>)` to obtain `&CStr`.
  pub fn index(&self, index: RangeFrom<usize>) -> &CStr { unimplemented!() }

  /// Use `std::range::RangeFrom::index_mut( self, slice: &mut ByteStr, )` to obtain `&mut <RangeFrom<usize> as SliceIndex<ByteStr>>::Output`.
  pub fn index_mut( self, slice: &mut ByteStr, ) -> &mut <RangeFrom<usize> as SliceIndex<ByteStr>>::Output { unimplemented!() }

  /// Use `std::range::RangeFrom::intersect(self, other: R)` to obtain `(Bound<T>, Bound<T>)where Self: Sized, T: Ord, R: IntoBounds<T>,`.
  pub fn intersect(self, other: R) -> (Bound<T>, Bound<T>)where Self: Sized, T: Ord, R: IntoBounds<T>, { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Use `std::range::RangeFrom::into_bounds(self)` to obtain `(Bound<T>, Bound<T>)`.
  pub fn into_bounds(self) -> (Bound<T>, Bound<T>) { unimplemented!() }

  /// Use `std::range::RangeFrom::into_iter(self)` to obtain `<RangeFrom<A> as IntoIterator>::IntoIter`.
  pub fn into_iter(self) -> <RangeFrom<A> as IntoIterator>::IntoIter { unimplemented!() }

  /// Use `std::range::RangeFrom::is_empty(&self)` to obtain `boolwhere T: PartialOrd,`.
  pub fn is_empty(&self) -> boolwhere T: PartialOrd, { unimplemented!() }

  /// Creates an iterator over the elements within this range.
  pub fn iter(&self) -> RangeFromIter<Idx> ⓘ { unimplemented!() }

  /// Use `std::range::RangeFrom::ne(&self, other: &Rhs)` to obtain `bool`.
  pub fn ne(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::range::RangeFrom::start_bound(&self)` to obtain `Bound<&T>`.
  pub fn start_bound(&self) -> Bound<&T> { unimplemented!() }

  /// Use `std::range::RangeFrom::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Use `std::range::RangeFrom::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::range::RangeFrom::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::range::RangeFrom::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
