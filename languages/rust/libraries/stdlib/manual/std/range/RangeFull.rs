use std::range::RangeFull;

/// An unbounded range (..).
impl RangeFull {

  /// Use `std::range::RangeFull::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::range::RangeFull::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::range::RangeFull::clamp(self, value: T)` to obtain `T`.
  pub fn clamp(self, value: T) -> T { unimplemented!() }

  /// Use `std::range::RangeFull::clone(&self)` to obtain `RangeFull`.
  pub fn clone(&self) -> RangeFull { unimplemented!() }

  /// Use `std::range::RangeFull::clone_from(&mut self, source: &Self)` to obtain `()`.
  pub fn clone_from(&mut self, source: &Self) -> () { unimplemented!() }

  /// Use `std::range::RangeFull::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `std::range::RangeFull::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Use `std::range::RangeFull::contains(&self, item: &U)` to obtain `boolwhere T: PartialOrd<U>, U: PartialOrd<T> + ?Sized,`.
  pub fn contains(&self, item: &U) -> boolwhere T: PartialOrd<U>, U: PartialOrd<T> + ?Sized, { unimplemented!() }

  /// Use `std::range::RangeFull::default()` to obtain `RangeFull`.
  pub fn default() -> RangeFull { unimplemented!() }

  /// Use `std::range::RangeFull::end_bound(&self)` to obtain `Bound<&T>`.
  pub fn end_bound(&self) -> Bound<&T> { unimplemented!() }

  /// Use `std::range::RangeFull::eq(&self, other: &RangeFull)` to obtain `bool`.
  pub fn eq(&self, other: &RangeFull) -> bool { unimplemented!() }

  /// Use `std::range::RangeFull::fmt(&self, fmt: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, fmt: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Returns the argument unchanged.
  pub fn from(t: T) -> T { unimplemented!() }

  /// Use `std::range::RangeFull::get( self, slice: &ByteStr, )` to obtain `Option<&<RangeFull as SliceIndex<ByteStr>>::Output>`.
  pub fn get( self, slice: &ByteStr, ) -> Option<&<RangeFull as SliceIndex<ByteStr>>::Output> { unimplemented!() }

  /// Use `std::range::RangeFull::get_mut( self, slice: &mut ByteStr, )` to obtain `Option<&mut <RangeFull as SliceIndex<ByteStr>>::Output>`.
  pub fn get_mut( self, slice: &mut ByteStr, ) -> Option<&mut <RangeFull as SliceIndex<ByteStr>>::Output> { unimplemented!() }

  /// Use `std::range::RangeFull::get_unchecked( self, slice: *const ByteStr, )` to obtain `*const <RangeFull as SliceIndex<ByteStr>>::Output`.
  pub fn get_unchecked( self, slice: *const ByteStr, ) -> *const <RangeFull as SliceIndex<ByteStr>>::Output { unimplemented!() }

  /// Use `std::range::RangeFull::get_unchecked_mut( self, slice: *mut ByteStr, )` to obtain `*mut <RangeFull as SliceIndex<ByteStr>>::Output`.
  pub fn get_unchecked_mut( self, slice: *mut ByteStr, ) -> *mut <RangeFull as SliceIndex<ByteStr>>::Output { unimplemented!() }

  /// Use `std::range::RangeFull::hash(&self, state: &mut __H)` to obtain `()`.
  pub fn hash(&self, state: &mut __H) -> () { unimplemented!() }

  /// Use `std::range::RangeFull::hash_slice(data: &[Self], state: &mut H)` to obtain `()`.
  pub fn hash_slice(data: &[Self], state: &mut H) -> () { unimplemented!() }

  /// Use `std::range::RangeFull::index(&self, _: RangeFull)` to obtain `&ByteStr`.
  pub fn index(&self, _: RangeFull) -> &ByteStr { unimplemented!() }

  /// Use `std::range::RangeFull::index_mut(&mut self, _: RangeFull)` to obtain `&mut ByteStr`.
  pub fn index_mut(&mut self, _: RangeFull) -> &mut ByteStr { unimplemented!() }

  /// Use `std::range::RangeFull::intersect(self, other: R)` to obtain `(Bound<T>, Bound<T>)where Self: Sized, T: Ord, R: IntoBounds<T>,`.
  pub fn intersect(self, other: R) -> (Bound<T>, Bound<T>)where Self: Sized, T: Ord, R: IntoBounds<T>, { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Use `std::range::RangeFull::into_bounds(self)` to obtain `(Bound<T>, Bound<T>)`.
  pub fn into_bounds(self) -> (Bound<T>, Bound<T>) { unimplemented!() }

  /// Use `std::range::RangeFull::is_empty(&self)` to obtain `boolwhere T: PartialOrd,`.
  pub fn is_empty(&self) -> boolwhere T: PartialOrd, { unimplemented!() }

  /// Use `std::range::RangeFull::ne(&self, other: &Rhs)` to obtain `bool`.
  pub fn ne(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::range::RangeFull::sample(&self, source: &mut (impl Rng + ?Sized))` to obtain `bool`.
  pub fn sample(&self, source: &mut (impl Rng + ?Sized)) -> bool { unimplemented!() }

  /// Use `std::range::RangeFull::start_bound(&self)` to obtain `Bound<&T>`.
  pub fn start_bound(&self) -> Bound<&T> { unimplemented!() }

  /// Use `std::range::RangeFull::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Use `std::range::RangeFull::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::range::RangeFull::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::range::RangeFull::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
