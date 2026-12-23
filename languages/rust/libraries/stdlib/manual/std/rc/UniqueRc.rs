use std::rc::UniqueRc;

/// A uniquely owned Rc.
impl UniqueRc {

  /// Use `std::rc::UniqueRc::as_fd(&self)` to obtain `BorrowedFd<'_>`.
  pub fn as_fd(&self) -> BorrowedFd<'_> { unimplemented!() }

  /// Use `std::rc::UniqueRc::as_handle(&self)` to obtain `BorrowedHandle<'_>`.
  pub fn as_handle(&self) -> BorrowedHandle<'_> { unimplemented!() }

  /// Use `std::rc::UniqueRc::as_mut(&mut self)` to obtain `&mut T`.
  pub fn as_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::rc::UniqueRc::as_raw_fd(&self)` to obtain `RawFd`.
  pub fn as_raw_fd(&self) -> RawFd { unimplemented!() }

  /// Use `std::rc::UniqueRc::as_ref(&self)` to obtain `&T`.
  pub fn as_ref(&self) -> &T { unimplemented!() }

  /// Use `std::rc::UniqueRc::as_socket(&self)` to obtain `BorrowedSocket<'_>`.
  pub fn as_socket(&self) -> BorrowedSocket<'_> { unimplemented!() }

  /// Converts to UniqueRc<T, A>.
  pub fn assume_init(self) -> UniqueRc<T, A> { unimplemented!() }

  /// Use `std::rc::UniqueRc::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::rc::UniqueRc::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::rc::UniqueRc::clamp(self, min: Self, max: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn clamp(self, min: Self, max: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::rc::UniqueRc::clamp_to(self, range: R)` to obtain `Selfwhere Self: Sized, R: ClampBounds<Self>,`.
  pub fn clamp_to(self, range: R) -> Selfwhere Self: Sized, R: ClampBounds<Self>, { unimplemented!() }

  /// Comparison for two UniqueRcs.
  pub fn cmp(&self, other: &UniqueRc<T, A>) -> Ordering { unimplemented!() }

  /// Use `std::rc::UniqueRc::deref(&self)` to obtain `&T`.
  pub fn deref(&self) -> &T { unimplemented!() }

  /// Use `std::rc::UniqueRc::deref_mut(&mut self)` to obtain `&mut T`.
  pub fn deref_mut(&mut self) -> &mut T { unimplemented!() }

  /// Creates a new weak reference to the UniqueRc.
  pub fn downgrade(this: &UniqueRc<T, A>) -> Weak<T, A> { unimplemented!() }

  /// Use `std::rc::UniqueRc::drop(&mut self)` to obtain `()`.
  pub fn drop(&mut self) -> () { unimplemented!() }

  /// Equality for two UniqueRcs.
  pub fn eq(&self, other: &UniqueRc<T, A>) -> bool { unimplemented!() }

  /// Use `std::rc::UniqueRc::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Use `std::rc::UniqueRc::from(value: T)` to obtain `UniqueRc<T>`.
  pub fn from(value: T) -> UniqueRc<T> { unimplemented!() }

  /// ‘Greater than or equal to’ comparison for two UniqueRcs.
  pub fn ge(&self, other: &UniqueRc<T, A>) -> bool { unimplemented!() }

  /// Greater-than comparison for two UniqueRcs.
  pub fn gt(&self, other: &UniqueRc<T, A>) -> bool { unimplemented!() }

  /// Use `std::rc::UniqueRc::hash(&self, state: &mut H)` to obtain `()`.
  pub fn hash(&self, state: &mut H) -> () { unimplemented!() }

  /// Use `std::rc::UniqueRc::hash_slice(data: &[Self], state: &mut H)` to obtain `()`.
  pub fn hash_slice(data: &[Self], state: &mut H) -> () { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Converts the UniqueRc into a regular Rc.
  pub fn into_rc(this: UniqueRc<T, A>) -> Rc<T, A> { unimplemented!() }

  /// ‘Less than or equal to’ comparison for two UniqueRcs.
  pub fn le(&self, other: &UniqueRc<T, A>) -> bool { unimplemented!() }

  /// Less-than comparison for two UniqueRcs.
  pub fn lt(&self, other: &UniqueRc<T, A>) -> bool { unimplemented!() }

  /// Maps the value in a UniqueRc, reusing the allocation if possible.
  pub fn map(this: UniqueRc<T, A>, f: impl FnOnce(T) -> U) -> UniqueRc<U, A> { unimplemented!() }

  /// Use `std::rc::UniqueRc::max(self, other: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn max(self, other: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::rc::UniqueRc::min(self, other: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn min(self, other: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Inequality for two UniqueRcs.
  pub fn ne(&self, other: &UniqueRc<T, A>) -> bool { unimplemented!() }

  /// Creates a new UniqueRc.
  pub fn new(value: T) -> UniqueRc<T> { unimplemented!() }

  /// Creates a new UniqueRc in the provided allocator.
  pub fn new_in(value: T, alloc: A) -> UniqueRc<T, A> { unimplemented!() }

  /// Partial comparison for two UniqueRcs.
  pub fn partial_cmp(&self, other: &UniqueRc<T, A>) -> Option<Ordering> { unimplemented!() }

  /// Use `std::rc::UniqueRc::pin_drop(self: Pin<&mut Self>)` to obtain `()`.
  pub fn pin_drop(self: Pin<&mut Self>) -> () { unimplemented!() }

  /// Use `std::rc::UniqueRc::to_string(&self)` to obtain `String`.
  pub fn to_string(&self) -> String { unimplemented!() }

  /// Use `std::rc::UniqueRc::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::rc::UniqueRc::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Attempts to map the value in a UniqueRc, reusing the allocation if possible.
  pub fn try_map( this: UniqueRc<T, A>, f: impl FnOnce(T) -> R, ) -> <<R as Try>::Residual as Residual<UniqueRc<<R as Try>::Output, A>>>::TryTypewhere R: Try, <R as Try>::Residual: Residual<UniqueRc<<R as Try>::Output, A>>, { unimplemented!() }

  /// Like new, but returns an error if the allocation fails, instead of calling handle_alloc_error.
  pub fn try_new(value: T) -> Result<UniqueRc<T>, AllocError> { unimplemented!() }

  /// Like new_in, but returns an error if the allocation fails, instead of calling handle_alloc_error.
  pub fn try_new_in(value: T, alloc: A) -> Result<UniqueRc<T, A>, AllocError> { unimplemented!() }

  /// Use `std::rc::UniqueRc::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

  /// Consumes the UniqueRc, returning its wrapped value.
  pub fn unwrap(this: UniqueRc<T, A>) -> T { unimplemented!() }

  /// Consumes the UniqueRc, returning its wrapped value and allocator.
  pub fn unwrap_with_allocator(this: UniqueRc<T, A>) -> (T, A) { unimplemented!() }

  /// Writes the value and converts to UniqueRc<T, A>.
  pub fn write(this: UniqueRc<MaybeUninit<T>, A>, value: T) -> UniqueRc<T, A> { unimplemented!() }

}
