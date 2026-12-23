use std::sync::oneshot::Receiver;

/// The receiving half of a oneshot channel.
impl Receiver {

  /// Use `std::sync::oneshot::Receiver::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::sync::oneshot::Receiver::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::sync::oneshot::Receiver::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result { unimplemented!() }

  /// Returns the argument unchanged.
  pub fn from(t: T) -> T { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Receives the value from the sending end, blocking the calling thread until it gets it.
  pub fn recv(self) -> Result<T, RecvError> { unimplemented!() }

  /// Attempts to wait for a value on this receiver, returning an error if the corresponding Sender half of this channel has been dropped, or if deadline is reached.
  pub fn recv_deadline(self, deadline: Instant) -> Result<T, RecvTimeoutError<T>> { unimplemented!() }

  /// Attempts to wait for a value on this receiver, returning an error if the corresponding Sender half of this channel has been dropped, or if it waits more than timeout.
  pub fn recv_timeout(self, timeout: Duration) -> Result<T, RecvTimeoutError<T>> { unimplemented!() }

  /// Use `std::sync::oneshot::Receiver::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::sync::oneshot::Receiver::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Attempts to return a pending value on this receiver without blocking.
  pub fn try_recv(self) -> Result<T, TryRecvError<T>> { unimplemented!() }

  /// Use `std::sync::oneshot::Receiver::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
