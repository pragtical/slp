use std::sync::UniqueArc;

/// A uniquely owned Arc.
impl UniqueArc {

  /// Use `std::sync::UniqueArc::as_mut(&mut self)` to obtain `&mut T`.
  pub fn as_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::sync::UniqueArc::as_ref(&self)` to obtain `&T`.
  pub fn as_ref(&self) -> &T { unimplemented!() }

  /// Converts to UniqueArc<T, A>.
  pub fn assume_init(self) -> UniqueArc<T, A> { unimplemented!() }

  /// Use `std::sync::UniqueArc::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::sync::UniqueArc::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::sync::UniqueArc::clamp(self, min: Self, max: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn clamp(self, min: Self, max: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::sync::UniqueArc::clamp_to(self, range: R)` to obtain `Selfwhere Self: Sized, R: ClampBounds<Self>,`.
  pub fn clamp_to(self, range: R) -> Selfwhere Self: Sized, R: ClampBounds<Self>, { unimplemented!() }

  /// Comparison for two UniqueArcs.
  pub fn cmp(&self, other: &UniqueArc<T, A>) -> Ordering { unimplemented!() }

  /// Use `std::sync::UniqueArc::deref(&self)` to obtain `&T`.
  pub fn deref(&self) -> &T { unimplemented!() }

  /// Use `std::sync::UniqueArc::deref_mut(&mut self)` to obtain `&mut T`.
  pub fn deref_mut(&mut self) -> &mut T { unimplemented!() }

  /// Creates a new weak reference to the UniqueArc.
  pub fn downgrade(this: &UniqueArc<T, A>) -> Weak<T, A> { unimplemented!() }

  /// Use `std::sync::UniqueArc::drop(&mut self)` to obtain `()`.
  pub fn drop(&mut self) -> () { unimplemented!() }

  /// Equality for two UniqueArcs.
  pub fn eq(&self, other: &UniqueArc<T, A>) -> bool { unimplemented!() }

  /// Use `std::sync::UniqueArc::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Use `std::sync::UniqueArc::from(value: T)` to obtain `UniqueArc<T>`.
  pub fn from(value: T) -> UniqueArc<T> { unimplemented!() }

  /// ‘Greater than or equal to’ comparison for two UniqueArcs.
  pub fn ge(&self, other: &UniqueArc<T, A>) -> bool { unimplemented!() }

  /// Greater-than comparison for two UniqueArcs.
  pub fn gt(&self, other: &UniqueArc<T, A>) -> bool { unimplemented!() }

  /// Use `std::sync::UniqueArc::hash(&self, state: &mut H)` to obtain `()`.
  pub fn hash(&self, state: &mut H) -> () { unimplemented!() }

  /// Use `std::sync::UniqueArc::hash_slice(data: &[Self], state: &mut H)` to obtain `()`.
  pub fn hash_slice(data: &[Self], state: &mut H) -> () { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Converts the UniqueArc into a regular Arc.
  pub fn into_arc(this: UniqueArc<T, A>) -> Arc<T, A> ⓘ { unimplemented!() }

  /// ‘Less than or equal to’ comparison for two UniqueArcs.
  pub fn le(&self, other: &UniqueArc<T, A>) -> bool { unimplemented!() }

  /// Less-than comparison for two UniqueArcs.
  pub fn lt(&self, other: &UniqueArc<T, A>) -> bool { unimplemented!() }

  /// Maps the value in a UniqueArc, reusing the allocation if possible.
  pub fn map(this: UniqueArc<T, A>, f: impl FnOnce(T) -> U) -> UniqueArc<U, A> { unimplemented!() }

  /// Use `std::sync::UniqueArc::max(self, other: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn max(self, other: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::sync::UniqueArc::min(self, other: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn min(self, other: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::sync::UniqueArc::ne(&self, other: &Rhs)` to obtain `bool`.
  pub fn ne(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Creates a new UniqueArc.
  pub fn new(value: T) -> UniqueArc<T> { unimplemented!() }

  /// Creates a new UniqueArc in the provided allocator.
  pub fn new_in(data: T, alloc: A) -> UniqueArc<T, A> { unimplemented!() }

  /// Partial comparison for two UniqueArcs.
  pub fn partial_cmp(&self, other: &UniqueArc<T, A>) -> Option<Ordering> { unimplemented!() }

  /// Use `std::sync::UniqueArc::pin_drop(self: Pin<&mut Self>)` to obtain `()`.
  pub fn pin_drop(self: Pin<&mut Self>) -> () { unimplemented!() }

  /// Use `std::sync::UniqueArc::to_string(&self)` to obtain `String`.
  pub fn to_string(&self) -> String { unimplemented!() }

  /// Use `std::sync::UniqueArc::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::sync::UniqueArc::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Attempts to map the value in a UniqueArc, reusing the allocation if possible.
  pub fn try_map( this: UniqueArc<T, A>, f: impl FnOnce(T) -> R, ) -> <<R as Try>::Residual as Residual<UniqueArc<<R as Try>::Output, A>>>::TryTypewhere R: Try, <R as Try>::Residual: Residual<UniqueArc<<R as Try>::Output, A>>, { unimplemented!() }

  /// Like new, but returns an error if the allocation fails, instead of calling handle_alloc_error.
  pub fn try_new(value: T) -> Result<UniqueArc<T>, AllocError> { unimplemented!() }

  /// Like new_in, but returns an error if the allocation fails, instead of calling handle_alloc_error.
  pub fn try_new_in(data: T, alloc: A) -> Result<UniqueArc<T, A>, AllocError> { unimplemented!() }

  /// Use `std::sync::UniqueArc::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

  /// Consumes the UniqueArc, returning its wrapped value.
  pub fn unwrap(this: UniqueArc<T, A>) -> T { unimplemented!() }

  /// Consumes the UniqueArc, returning its wrapped value and allocator.
  pub fn unwrap_with_allocator(this: UniqueArc<T, A>) -> (T, A) { unimplemented!() }

  /// Writes the value and converts to UniqueArc<T, A>.
  pub fn write(this: UniqueArc<MaybeUninit<T>, A>, value: T) -> UniqueArc<T, A> { unimplemented!() }

}
