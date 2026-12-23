use std::range::RangeToInclusive;

/// A range only bounded inclusively above.
impl RangeToInclusive {

  /// Use `std::range::RangeToInclusive::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::range::RangeToInclusive::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::range::RangeToInclusive::bound(self)` to obtain `(OneSidedRangeBound, T)`.
  pub fn bound(self) -> (OneSidedRangeBound, T) { unimplemented!() }

  /// Use `std::range::RangeToInclusive::clone(&self)` to obtain `RangeToInclusive<Idx>`.
  pub fn clone(&self) -> RangeToInclusive<Idx> { unimplemented!() }

  /// Use `std::range::RangeToInclusive::clone_from(&mut self, source: &Self)` to obtain `()`.
  pub fn clone_from(&mut self, source: &Self) -> () { unimplemented!() }

  /// Use `std::range::RangeToInclusive::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `std::range::RangeToInclusive::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Returns true if item is contained in the range.
  pub fn contains(&self, item: &U) -> boolwhere Idx: PartialOrd<U>, U: PartialOrd<Idx> + ?Sized, { unimplemented!() }

  /// Use `std::range::RangeToInclusive::end_bound(&self)` to obtain `Bound<&T>`.
  pub fn end_bound(&self) -> Bound<&T> { unimplemented!() }

  /// Use `std::range::RangeToInclusive::eq(&self, other: &RangeToInclusive<Idx>)` to obtain `bool`.
  pub fn eq(&self, other: &RangeToInclusive<Idx>) -> bool { unimplemented!() }

  /// Use `std::range::RangeToInclusive::fmt(&self, fmt: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, fmt: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Use `std::range::RangeToInclusive::from(value: RangeToInclusive<T>)` to obtain `RangeToInclusive<T>`.
  pub fn from(value: RangeToInclusive<T>) -> RangeToInclusive<T> { unimplemented!() }

  /// Use `std::range::RangeToInclusive::get( self, slice: &ByteStr, )` to obtain `Option<&<RangeToInclusive<usize> as SliceIndex<ByteStr>>::Output>`.
  pub fn get( self, slice: &ByteStr, ) -> Option<&<RangeToInclusive<usize> as SliceIndex<ByteStr>>::Output> { unimplemented!() }

  /// Use `std::range::RangeToInclusive::get_mut( self, slice: &mut ByteStr, )` to obtain `Option<&mut <RangeToInclusive<usize> as SliceIndex<ByteStr>>::Output>`.
  pub fn get_mut( self, slice: &mut ByteStr, ) -> Option<&mut <RangeToInclusive<usize> as SliceIndex<ByteStr>>::Output> { unimplemented!() }

  /// Use `std::range::RangeToInclusive::get_unchecked( self, slice: *const ByteStr, )` to obtain `*const <RangeToInclusive<usize> as SliceIndex<ByteStr>>::Output`.
  pub fn get_unchecked( self, slice: *const ByteStr, ) -> *const <RangeToInclusive<usize> as SliceIndex<ByteStr>>::Output { unimplemented!() }

  /// Use `std::range::RangeToInclusive::get_unchecked_mut( self, slice: *mut ByteStr, )` to obtain `*mut <RangeToInclusive<usize> as SliceIndex<ByteStr>>::Output`.
  pub fn get_unchecked_mut( self, slice: *mut ByteStr, ) -> *mut <RangeToInclusive<usize> as SliceIndex<ByteStr>>::Output { unimplemented!() }

  /// Use `std::range::RangeToInclusive::hash(&self, state: &mut __H)` to obtain `()`.
  pub fn hash(&self, state: &mut __H) -> () { unimplemented!() }

  /// Use `std::range::RangeToInclusive::hash_slice(data: &[Self], state: &mut H)` to obtain `()`.
  pub fn hash_slice(data: &[Self], state: &mut H) -> () { unimplemented!() }

  /// Use `std::range::RangeToInclusive::index( self, slice: &ByteStr, )` to obtain `&<RangeToInclusive<usize> as SliceIndex<ByteStr>>::Output`.
  pub fn index( self, slice: &ByteStr, ) -> &<RangeToInclusive<usize> as SliceIndex<ByteStr>>::Output { unimplemented!() }

  /// Use `std::range::RangeToInclusive::index_mut( self, slice: &mut ByteStr, )` to obtain `&mut <RangeToInclusive<usize> as SliceIndex<ByteStr>>::Output`.
  pub fn index_mut( self, slice: &mut ByteStr, ) -> &mut <RangeToInclusive<usize> as SliceIndex<ByteStr>>::Output { unimplemented!() }

  /// Use `std::range::RangeToInclusive::intersect(self, other: R)` to obtain `(Bound<T>, Bound<T>)where Self: Sized, T: Ord, R: IntoBounds<T>,`.
  pub fn intersect(self, other: R) -> (Bound<T>, Bound<T>)where Self: Sized, T: Ord, R: IntoBounds<T>, { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Use `std::range::RangeToInclusive::into_bounds(self)` to obtain `(Bound<T>, Bound<T>)`.
  pub fn into_bounds(self) -> (Bound<T>, Bound<T>) { unimplemented!() }

  /// Use `std::range::RangeToInclusive::is_empty(&self)` to obtain `boolwhere T: PartialOrd,`.
  pub fn is_empty(&self) -> boolwhere T: PartialOrd, { unimplemented!() }

  /// Use `std::range::RangeToInclusive::ne(&self, other: &Rhs)` to obtain `bool`.
  pub fn ne(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::range::RangeToInclusive::start_bound(&self)` to obtain `Bound<&T>`.
  pub fn start_bound(&self) -> Bound<&T> { unimplemented!() }

  /// Use `std::range::RangeToInclusive::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Use `std::range::RangeToInclusive::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::range::RangeToInclusive::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::range::RangeToInclusive::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
