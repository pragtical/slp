use std::sync::mpmc::Receiver;

/// The receiving half of Rust’s channel (or sync_channel) type. Different threads can share this Receiver by cloning it.
impl Receiver {

  /// Use `std::sync::mpmc::Receiver::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::sync::mpmc::Receiver::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// If the channel is bounded, returns its capacity.
  pub fn capacity(&self) -> Option<usize> { unimplemented!() }

  /// Use `std::sync::mpmc::Receiver::clone(&self)` to obtain `Self`.
  pub fn clone(&self) -> Self { unimplemented!() }

  /// Use `std::sync::mpmc::Receiver::clone_from(&mut self, source: &Self)` to obtain `()`.
  pub fn clone_from(&mut self, source: &Self) -> () { unimplemented!() }

  /// Use `std::sync::mpmc::Receiver::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `std::sync::mpmc::Receiver::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Use `std::sync::mpmc::Receiver::drop(&mut self)` to obtain `()`.
  pub fn drop(&mut self) -> () { unimplemented!() }

  /// Use `std::sync::mpmc::Receiver::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result { unimplemented!() }

  /// Returns the argument unchanged.
  pub fn from(t: T) -> T { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Use `std::sync::mpmc::Receiver::into_iter(self)` to obtain `Iter<'a, T> ⓘ`.
  pub fn into_iter(self) -> Iter<'a, T> ⓘ { unimplemented!() }

  /// Returns true if the channel is disconnected.
  pub fn is_disconnected(&self) -> bool { unimplemented!() }

  /// Returns true if the channel is empty.
  pub fn is_empty(&self) -> bool { unimplemented!() }

  /// Returns true if the channel is full.
  pub fn is_full(&self) -> bool { unimplemented!() }

  /// Returns an iterator that will block waiting for messages, but never panic!. It will return None when the channel has hung up.
  pub fn iter(&self) -> Iter<'_, T> ⓘ { unimplemented!() }

  /// Returns the number of messages in the channel.
  pub fn len(&self) -> usize { unimplemented!() }

  /// Use `std::sync::mpmc::Receiver::pin_drop(self: Pin<&mut Self>)` to obtain `()`.
  pub fn pin_drop(self: Pin<&mut Self>) -> () { unimplemented!() }

  /// Attempts to wait for a value on this receiver, returning an error if the corresponding channel has hung up.
  pub fn recv(&self) -> Result<T, RecvError> { unimplemented!() }

  /// Attempts to wait for a value on this receiver, returning an error if the corresponding channel has hung up, or if deadline is reached.
  pub fn recv_deadline(&self, deadline: Instant) -> Result<T, RecvTimeoutError> { unimplemented!() }

  /// Attempts to wait for a value on this receiver, returning an error if the corresponding channel has hung up, or if it waits more than timeout.
  pub fn recv_timeout(&self, timeout: Duration) -> Result<T, RecvTimeoutError> { unimplemented!() }

  /// Returns true if receivers belong to the same channel.
  pub fn same_channel(&self, other: &Receiver<T>) -> bool { unimplemented!() }

  /// Use `std::sync::mpmc::Receiver::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Use `std::sync::mpmc::Receiver::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::sync::mpmc::Receiver::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Returns an iterator that will attempt to yield all pending values. It will return None if there are no more pending values or if the channel has hung up. The iterator will never panic! or block the user by waiting for values.
  pub fn try_iter(&self) -> TryIter<'_, T> ⓘ { unimplemented!() }

  /// Attempts to receive a message from the channel without blocking.
  pub fn try_recv(&self) -> Result<T, TryRecvError> { unimplemented!() }

  /// Use `std::sync::mpmc::Receiver::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
