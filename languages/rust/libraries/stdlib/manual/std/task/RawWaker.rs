use std::task::RawWaker;

/// A RawWaker allows the implementor of a task executor to create a Waker or a LocalWaker which provides customized wakeup behavior.
impl RawWaker {

  /// Use `std::task::RawWaker::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::task::RawWaker::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::task::RawWaker::eq(&self, other: &RawWaker)` to obtain `bool`.
  pub fn eq(&self, other: &RawWaker) -> bool { unimplemented!() }

  /// Use `std::task::RawWaker::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Use a Wake-able type as a RawWaker.
  pub fn from(waker: Arc<W>) -> RawWaker { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Use `std::task::RawWaker::ne(&self, other: &Rhs)` to obtain `bool`.
  pub fn ne(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Creates a new RawWaker from the provided data pointer and vtable.
  pub fn new(data: *const (), vtable: &'static RawWakerVTable) -> RawWaker { unimplemented!() }

  /// Use `std::task::RawWaker::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::task::RawWaker::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::task::RawWaker::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
