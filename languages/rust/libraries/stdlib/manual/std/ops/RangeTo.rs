use std::ops::RangeTo;

/// A range only bounded exclusively above (..end).
impl RangeTo {

  /// Use `std::ops::RangeTo::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::ops::RangeTo::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::ops::RangeTo::bound(self)` to obtain `(OneSidedRangeBound, T)`.
  pub fn bound(self) -> (OneSidedRangeBound, T) { unimplemented!() }

  /// Use `std::ops::RangeTo::clone(&self)` to obtain `RangeTo<Idx>`.
  pub fn clone(&self) -> RangeTo<Idx> { unimplemented!() }

  /// Use `std::ops::RangeTo::clone_from(&mut self, source: &Self)` to obtain `()`.
  pub fn clone_from(&mut self, source: &Self) -> () { unimplemented!() }

  /// Use `std::ops::RangeTo::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `std::ops::RangeTo::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Returns true if item is contained in the range.
  pub fn contains(&self, item: &U) -> boolwhere Idx: PartialOrd<U>, U: PartialOrd<Idx> + ?Sized, { unimplemented!() }

  /// Use `std::ops::RangeTo::end_bound(&self)` to obtain `Bound<&T>`.
  pub fn end_bound(&self) -> Bound<&T> { unimplemented!() }

  /// Use `std::ops::RangeTo::eq(&self, other: &RangeTo<Idx>)` to obtain `bool`.
  pub fn eq(&self, other: &RangeTo<Idx>) -> bool { unimplemented!() }

  /// Use `std::ops::RangeTo::fmt(&self, fmt: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, fmt: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Returns the argument unchanged.
  pub fn from(t: T) -> T { unimplemented!() }

  /// Use `std::ops::RangeTo::get( self, slice: &ByteStr, )` to obtain `Option<&<RangeTo<usize> as SliceIndex<ByteStr>>::Output>`.
  pub fn get( self, slice: &ByteStr, ) -> Option<&<RangeTo<usize> as SliceIndex<ByteStr>>::Output> { unimplemented!() }

  /// Use `std::ops::RangeTo::get_mut( self, slice: &mut ByteStr, )` to obtain `Option<&mut <RangeTo<usize> as SliceIndex<ByteStr>>::Output>`.
  pub fn get_mut( self, slice: &mut ByteStr, ) -> Option<&mut <RangeTo<usize> as SliceIndex<ByteStr>>::Output> { unimplemented!() }

  /// Use `std::ops::RangeTo::get_unchecked( self, slice: *const ByteStr, )` to obtain `*const <RangeTo<usize> as SliceIndex<ByteStr>>::Output`.
  pub fn get_unchecked( self, slice: *const ByteStr, ) -> *const <RangeTo<usize> as SliceIndex<ByteStr>>::Output { unimplemented!() }

  /// Use `std::ops::RangeTo::get_unchecked_mut( self, slice: *mut ByteStr, )` to obtain `*mut <RangeTo<usize> as SliceIndex<ByteStr>>::Output`.
  pub fn get_unchecked_mut( self, slice: *mut ByteStr, ) -> *mut <RangeTo<usize> as SliceIndex<ByteStr>>::Output { unimplemented!() }

  /// Use `std::ops::RangeTo::hash(&self, state: &mut __H)` to obtain `()`.
  pub fn hash(&self, state: &mut __H) -> () { unimplemented!() }

  /// Use `std::ops::RangeTo::hash_slice(data: &[Self], state: &mut H)` to obtain `()`.
  pub fn hash_slice(data: &[Self], state: &mut H) -> () { unimplemented!() }

  /// Use `std::ops::RangeTo::index(&self, r: RangeTo<usize>)` to obtain `&ByteStr`.
  pub fn index(&self, r: RangeTo<usize>) -> &ByteStr { unimplemented!() }

  /// Use `std::ops::RangeTo::index_mut(&mut self, r: RangeTo<usize>)` to obtain `&mut ByteStr`.
  pub fn index_mut(&mut self, r: RangeTo<usize>) -> &mut ByteStr { unimplemented!() }

  /// Use `std::ops::RangeTo::intersect(self, other: R)` to obtain `(Bound<T>, Bound<T>)where Self: Sized, T: Ord, R: IntoBounds<T>,`.
  pub fn intersect(self, other: R) -> (Bound<T>, Bound<T>)where Self: Sized, T: Ord, R: IntoBounds<T>, { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Use `std::ops::RangeTo::into_bounds(self)` to obtain `(Bound<T>, Bound<T>)`.
  pub fn into_bounds(self) -> (Bound<T>, Bound<T>) { unimplemented!() }

  /// Use `std::ops::RangeTo::is_empty(&self)` to obtain `boolwhere T: PartialOrd,`.
  pub fn is_empty(&self) -> boolwhere T: PartialOrd, { unimplemented!() }

  /// Use `std::ops::RangeTo::ne(&self, other: &Rhs)` to obtain `bool`.
  pub fn ne(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::ops::RangeTo::start_bound(&self)` to obtain `Bound<&T>`.
  pub fn start_bound(&self) -> Bound<&T> { unimplemented!() }

  /// Use `std::ops::RangeTo::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Use `std::ops::RangeTo::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::ops::RangeTo::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::ops::RangeTo::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
