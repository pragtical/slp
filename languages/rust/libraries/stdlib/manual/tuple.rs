/// A finite heterogeneous sequence, (T, U, ..).
impl tuple {

  /// Use `tuple::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `tuple::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `tuple::clamp(self, min: Self, max: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn clamp(self, min: Self, max: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `tuple::clamp_to(self, range: R)` to obtain `Selfwhere Self: Sized, R: ClampBounds<Self>,`.
  pub fn clamp_to(self, range: R) -> Selfwhere Self: Sized, R: ClampBounds<Self>, { unimplemented!() }

  /// Use `tuple::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `tuple::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Use `tuple::cmp(&self, other: &(T,))` to obtain `Ordering`.
  pub fn cmp(&self, other: &(T,)) -> Ordering { unimplemented!() }

  /// Use `tuple::contains(&self, item: &U)` to obtain `boolwhere T: PartialOrd<U>, U: PartialOrd<T> + ?Sized,`.
  pub fn contains(&self, item: &U) -> boolwhere T: PartialOrd<U>, U: PartialOrd<T> + ?Sized, { unimplemented!() }

  /// Use `tuple::default()` to obtain `(T,)`.
  pub fn default() -> (T,) { unimplemented!() }

  /// Use `tuple::end_bound(&self)` to obtain `Bound<&T>`.
  pub fn end_bound(&self) -> Bound<&T> { unimplemented!() }

  /// Use `tuple::eq(&self, other: &(T,))` to obtain `bool`.
  pub fn eq(&self, other: &(T,)) -> bool { unimplemented!() }

  /// Use `tuple::extend(&mut self, iter: I)` to obtain `()`.
  pub fn extend(&mut self, iter: I) -> () { unimplemented!() }

  /// Use `tuple::extend_one(&mut self, _: (&'a K, &'a V))` to obtain `()`.
  pub fn extend_one(&mut self, _: (&'a K, &'a V)) -> () { unimplemented!() }

  /// Use `tuple::extend_reserve(&mut self, additional: usize)` to obtain `()`.
  pub fn extend_reserve(&mut self, additional: usize) -> () { unimplemented!() }

  /// Use `tuple::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Converts a tuple struct (Into<IpAddr>, u16) into a SocketAddr.
  pub fn from(pieces: (I, u16)) -> SocketAddr { unimplemented!() }

  /// Constructs a BTreeMap<K, V> from an iterator of key-value pairs.
  pub fn from_iter(iter: I) -> BTreeMap<K, V>where I: IntoIterator<Item = (K, V)>, { unimplemented!() }

  /// Use `tuple::ge(&self, other: &(T,))` to obtain `bool`.
  pub fn ge(&self, other: &(T,)) -> bool { unimplemented!() }

  /// Use `tuple::get( self, slice: &ByteStr, )` to obtain `Option<&<(Bound<usize>, Bound<usize>) as SliceIndex<ByteStr>>::Output>`.
  pub fn get( self, slice: &ByteStr, ) -> Option<&<(Bound<usize>, Bound<usize>) as SliceIndex<ByteStr>>::Output> { unimplemented!() }

  /// Use `tuple::get_mut( self, slice: &mut ByteStr, )` to obtain `Option<&mut <(Bound<usize>, Bound<usize>) as SliceIndex<ByteStr>>::Output>`.
  pub fn get_mut( self, slice: &mut ByteStr, ) -> Option<&mut <(Bound<usize>, Bound<usize>) as SliceIndex<ByteStr>>::Output> { unimplemented!() }

  /// Use `tuple::get_unchecked( self, slice: *const ByteStr, )` to obtain `*const <(Bound<usize>, Bound<usize>) as SliceIndex<ByteStr>>::Output`.
  pub fn get_unchecked( self, slice: *const ByteStr, ) -> *const <(Bound<usize>, Bound<usize>) as SliceIndex<ByteStr>>::Output { unimplemented!() }

  /// Use `tuple::get_unchecked_mut( self, slice: *mut ByteStr, )` to obtain `*mut <(Bound<usize>, Bound<usize>) as SliceIndex<ByteStr>>::Output`.
  pub fn get_unchecked_mut( self, slice: *mut ByteStr, ) -> *mut <(Bound<usize>, Bound<usize>) as SliceIndex<ByteStr>>::Output { unimplemented!() }

  /// Use `tuple::gt(&self, other: &(T,))` to obtain `bool`.
  pub fn gt(&self, other: &(T,)) -> bool { unimplemented!() }

  /// Use `tuple::hash(&self, state: &mut S)` to obtain `()`.
  pub fn hash(&self, state: &mut S) -> () { unimplemented!() }

  /// Use `tuple::hash_slice(data: &[Self], state: &mut H)` to obtain `()`.
  pub fn hash_slice(data: &[Self], state: &mut H) -> () { unimplemented!() }

  /// Use `tuple::index( self, slice: &ByteStr, )` to obtain `&<(Bound<usize>, Bound<usize>) as SliceIndex<ByteStr>>::Output`.
  pub fn index( self, slice: &ByteStr, ) -> &<(Bound<usize>, Bound<usize>) as SliceIndex<ByteStr>>::Output { unimplemented!() }

  /// Use `tuple::index_mut( self, slice: &mut ByteStr, )` to obtain `&mut <(Bound<usize>, Bound<usize>) as SliceIndex<ByteStr>>::Output`.
  pub fn index_mut( self, slice: &mut ByteStr, ) -> &mut <(Bound<usize>, Bound<usize>) as SliceIndex<ByteStr>>::Output { unimplemented!() }

  /// Use `tuple::intersect(self, other: R)` to obtain `(Bound<T>, Bound<T>)where Self: Sized, T: Ord, R: IntoBounds<T>,`.
  pub fn intersect(self, other: R) -> (Bound<T>, Bound<T>)where Self: Sized, T: Ord, R: IntoBounds<T>, { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Use `tuple::into_bounds(self)` to obtain `(Bound<T>, Bound<T>)`.
  pub fn into_bounds(self) -> (Bound<T>, Bound<T>) { unimplemented!() }

  /// Use `tuple::is_empty(&self)` to obtain `boolwhere T: PartialOrd,`.
  pub fn is_empty(&self) -> boolwhere T: PartialOrd, { unimplemented!() }

  /// Use `tuple::le(&self, other: &(T,))` to obtain `bool`.
  pub fn le(&self, other: &(T,)) -> bool { unimplemented!() }

  /// Use `tuple::lt(&self, other: &(T,))` to obtain `bool`.
  pub fn lt(&self, other: &(T,)) -> bool { unimplemented!() }

  /// Use `tuple::max(self, other: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn max(self, other: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `tuple::min(self, other: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn min(self, other: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `tuple::ne(&self, other: &(T,))` to obtain `bool`.
  pub fn ne(&self, other: &(T,)) -> bool { unimplemented!() }

  /// Use `tuple::partial_cmp(&self, other: &(T,))` to obtain `Option<Ordering>`.
  pub fn partial_cmp(&self, other: &(T,)) -> Option<Ordering> { unimplemented!() }

  /// Use `tuple::start_bound(&self)` to obtain `Bound<&T>`.
  pub fn start_bound(&self) -> Bound<&T> { unimplemented!() }

  /// Use `tuple::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Use `tuple::to_socket_addrs(&self)` to obtain `Result<IntoIter<SocketAddr>>`.
  pub fn to_socket_addrs(&self) -> Result<IntoIter<SocketAddr>> { unimplemented!() }

  /// Use `tuple::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `tuple::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `tuple::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
