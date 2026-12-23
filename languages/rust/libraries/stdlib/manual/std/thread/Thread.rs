use std::thread::Thread;

/// A handle to a thread.
impl Thread {

  /// Use `std::thread::Thread::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::thread::Thread::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::thread::Thread::clone(&self)` to obtain `Self`.
  pub fn clone(&self) -> Self { unimplemented!() }

  /// Use `std::thread::Thread::clone_from(&mut self, source: &Self)` to obtain `()`.
  pub fn clone_from(&mut self, source: &Self) -> () { unimplemented!() }

  /// Use `std::thread::Thread::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `std::thread::Thread::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Use `std::thread::Thread::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result { unimplemented!() }

  /// Returns the argument unchanged.
  pub fn from(t: T) -> T { unimplemented!() }

  /// Constructs a Thread from a raw pointer.
  pub fn from_raw(ptr: *const ()) -> Thread { unimplemented!() }

  /// Gets the thread’s unique identifier.
  pub fn id(&self) -> ThreadId { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Consumes the Thread, returning a raw pointer.
  pub fn into_raw(self) -> *const () { unimplemented!() }

  /// Gets the thread’s name.
  pub fn name(&self) -> Option<&str> { unimplemented!() }

  /// Gets the id the operating system gave this thread, if it has one that can be read.
  pub fn os_id(&self) -> Option<u64> { unimplemented!() }

  /// Use `std::thread::Thread::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Use `std::thread::Thread::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::thread::Thread::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::thread::Thread::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

  /// Atomically makes the handle’s token available if it is not already.
  pub fn unpark(&self) -> () { unimplemented!() }

}
