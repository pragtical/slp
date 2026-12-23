use std::thread::Builder;

/// Thread factory, which can be used in order to configure the properties of a new thread.
impl Builder {

  /// Use `std::thread::Builder::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::thread::Builder::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::thread::Builder::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result { unimplemented!() }

  /// Returns the argument unchanged.
  pub fn from(t: T) -> T { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Names the thread-to-be. Currently the name is used for identification only in panic messages.
  pub fn name(self, name: String) -> Builder { unimplemented!() }

  /// Generates the base configuration for spawning a thread, from which configuration methods can be chained.
  pub fn new() -> Builder { unimplemented!() }

  /// Disables running and inheriting spawn hooks.
  pub fn no_hooks(self) -> Builder { unimplemented!() }

  /// Spawns a new thread by taking ownership of the Builder, and returns an io::Result to its JoinHandle.
  pub fn spawn(self, f: F) -> Result<JoinHandle<T>>where F: FnOnce() -> T + Send + 'static, T: Send + 'static, { unimplemented!() }

  /// Spawns a new scoped thread using the settings set through this Builder.
  pub fn spawn_scoped( self, scope: &'scope Scope<'scope, 'env>, f: F, ) -> Result<ScopedJoinHandle<'scope, T>>where F: FnOnce() -> T + Send + 'scope, T: Send + 'scope, { unimplemented!() }

  /// Spawns a new thread without any lifetime restrictions by taking ownership of the Builder, and returns an io::Result to its JoinHandle.
  pub fn spawn_unchecked(self, f: F) -> Result<JoinHandle<T>>where F: FnOnce() -> T + Send, T: Send, { unimplemented!() }

  /// Sets the size of the stack (in bytes) for the new thread.
  pub fn stack_size(self, size: usize) -> Builder { unimplemented!() }

  /// Use `std::thread::Builder::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::thread::Builder::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::thread::Builder::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
