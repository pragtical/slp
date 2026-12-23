use std::task::Waker;

/// A Waker is a handle for waking up a task by notifying its executor that it is ready to be run.
impl Waker {

  /// Use `std::task::Waker::as_ref(&self)` to obtain `&LocalWaker`.
  pub fn as_ref(&self) -> &LocalWaker { unimplemented!() }

  /// Use `std::task::Waker::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::task::Waker::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::task::Waker::clone(&self)` to obtain `Waker`.
  pub fn clone(&self) -> Waker { unimplemented!() }

  /// Assigns a clone of source to self, unless self.will_wake(source) anyway.
  pub fn clone_from(&mut self, source: &Waker) -> () { unimplemented!() }

  /// Use `std::task::Waker::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `std::task::Waker::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Gets the data pointer used to create this Waker.
  pub fn data(&self) -> *const () { unimplemented!() }

  /// Use `std::task::Waker::drop(&mut self)` to obtain `()`.
  pub fn drop(&mut self) -> () { unimplemented!() }

  /// Use `std::task::Waker::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Use a Wake-able type as a Waker.
  pub fn from(waker: Arc<W>) -> Waker { unimplemented!() }

  /// Constructs a Waker from a function pointer.
  pub fn from_fn_ptr(f: fn()) -> Waker { unimplemented!() }

  /// Creates a new Waker from RawWaker.
  pub fn from_raw(waker: RawWaker) -> Waker { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Creates a new Waker from the provided data pointer and vtable.
  pub fn new( data: *const (), vtable: &'static RawWakerVTable, ) -> Waker { unimplemented!() }

  /// Returns a reference to a Waker that does nothing when used.
  pub fn noop() -> &'static Waker { unimplemented!() }

  /// Use `std::task::Waker::pin_drop(self: Pin<&mut Self>)` to obtain `()`.
  pub fn pin_drop(self: Pin<&mut Self>) -> () { unimplemented!() }

  /// Use `std::task::Waker::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Use `std::task::Waker::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::task::Waker::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::task::Waker::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

  /// Gets the vtable pointer used to create this Waker.
  pub fn vtable(&self) -> &'static RawWakerVTable { unimplemented!() }

  /// Wakes up the task associated with this Waker.
  pub fn wake(self) -> () { unimplemented!() }

  /// Wakes up the task associated with this Waker without consuming the Waker.
  pub fn wake_by_ref(&self) -> () { unimplemented!() }

  /// Returns true if this Waker and another Waker would awake the same task.
  pub fn will_wake(&self, other: &Waker) -> bool { unimplemented!() }

}
