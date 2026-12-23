use std::task::LocalWaker;

/// A LocalWaker is analogous to a Waker, but it does not implement Send or Sync.
impl LocalWaker {

  /// Use `std::task::LocalWaker::as_ref(&self)` to obtain `&LocalWaker`.
  pub fn as_ref(&self) -> &LocalWaker { unimplemented!() }

  /// Use `std::task::LocalWaker::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::task::LocalWaker::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::task::LocalWaker::clone(&self)` to obtain `LocalWaker`.
  pub fn clone(&self) -> LocalWaker { unimplemented!() }

  /// Use `std::task::LocalWaker::clone_from(&mut self, source: &LocalWaker)` to obtain `()`.
  pub fn clone_from(&mut self, source: &LocalWaker) -> () { unimplemented!() }

  /// Use `std::task::LocalWaker::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `std::task::LocalWaker::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Gets the data pointer used to create this LocalWaker.
  pub fn data(&self) -> *const () { unimplemented!() }

  /// Use `std::task::LocalWaker::drop(&mut self)` to obtain `()`.
  pub fn drop(&mut self) -> () { unimplemented!() }

  /// Use `std::task::LocalWaker::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Use a Wake-able type as a LocalWaker.
  pub fn from(waker: Rc<W>) -> LocalWaker { unimplemented!() }

  /// Constructs a LocalWaker from a function pointer.
  pub fn from_fn_ptr(f: fn()) -> LocalWaker { unimplemented!() }

  /// Creates a new LocalWaker from RawWaker.
  pub fn from_raw(waker: RawWaker) -> LocalWaker { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Creates a new LocalWaker from the provided data pointer and vtable.
  pub fn new( data: *const (), vtable: &'static RawWakerVTable, ) -> LocalWaker { unimplemented!() }

  /// Returns a reference to a LocalWaker that does nothing when used.
  pub fn noop() -> &'static LocalWaker { unimplemented!() }

  /// Use `std::task::LocalWaker::pin_drop(self: Pin<&mut Self>)` to obtain `()`.
  pub fn pin_drop(self: Pin<&mut Self>) -> () { unimplemented!() }

  /// Use `std::task::LocalWaker::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Use `std::task::LocalWaker::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::task::LocalWaker::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::task::LocalWaker::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

  /// Gets the vtable pointer used to create this LocalWaker.
  pub fn vtable(&self) -> &'static RawWakerVTable { unimplemented!() }

  /// Wakes up the task associated with this LocalWaker.
  pub fn wake(self) -> () { unimplemented!() }

  /// Wakes up the task associated with this LocalWaker without consuming the LocalWaker.
  pub fn wake_by_ref(&self) -> () { unimplemented!() }

  /// Returns true if this LocalWaker and another LocalWaker would awake the same task.
  pub fn will_wake(&self, other: &LocalWaker) -> bool { unimplemented!() }

}
