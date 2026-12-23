use std::sync::mpsc::Receiver;

/// The receiving half of Rust’s channel (or sync_channel) type. This half can only be owned by one thread.
impl Receiver {

  /// Use `std::sync::mpsc::Receiver::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::sync::mpsc::Receiver::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::sync::mpsc::Receiver::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result { unimplemented!() }

  /// Returns the argument unchanged.
  pub fn from(t: T) -> T { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Use `std::sync::mpsc::Receiver::into_iter(self)` to obtain `Iter<'a, T> ⓘ`.
  pub fn into_iter(self) -> Iter<'a, T> ⓘ { unimplemented!() }

  /// Returns true if the channel is disconnected.
  pub fn is_disconnected(&self) -> bool { unimplemented!() }

  /// Returns an iterator that will block waiting for messages, but never panic!. It will return None when the channel has hung up.
  pub fn iter(&self) -> Iter<'_, T> ⓘ { unimplemented!() }

  /// Attempts to wait for a value on this receiver, returning an error if the corresponding channel has hung up.
  pub fn recv(&self) -> Result<T, RecvError> { unimplemented!() }

  /// Attempts to wait for a value on this receiver, returning an error if the corresponding channel has hung up, or if deadline is reached.
  pub fn recv_deadline(&self, deadline: Instant) -> Result<T, RecvTimeoutError> { unimplemented!() }

  /// Attempts to wait for a value on this receiver, returning an error if the corresponding channel has hung up, or if it waits more than timeout.
  pub fn recv_timeout(&self, timeout: Duration) -> Result<T, RecvTimeoutError> { unimplemented!() }

  /// Use `std::sync::mpsc::Receiver::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::sync::mpsc::Receiver::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Returns an iterator that will attempt to yield all pending values. It will return None if there are no more pending values or if the channel has hung up. The iterator will never panic! or block the user by waiting for values.
  pub fn try_iter(&self) -> TryIter<'_, T> ⓘ { unimplemented!() }

  /// Attempts to return a pending value on this receiver without blocking.
  pub fn try_recv(&self) -> Result<T, TryRecvError> { unimplemented!() }

  /// Use `std::sync::mpsc::Receiver::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
