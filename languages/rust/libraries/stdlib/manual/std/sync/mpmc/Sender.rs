use std::sync::mpmc::Sender;

/// The sending-half of Rust’s synchronous channel type.
impl Sender {

  /// Use `std::sync::mpmc::Sender::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::sync::mpmc::Sender::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// If the channel is bounded, returns its capacity.
  pub fn capacity(&self) -> Option<usize> { unimplemented!() }

  /// Use `std::sync::mpmc::Sender::clone(&self)` to obtain `Self`.
  pub fn clone(&self) -> Self { unimplemented!() }

  /// Use `std::sync::mpmc::Sender::clone_from(&mut self, source: &Self)` to obtain `()`.
  pub fn clone_from(&mut self, source: &Self) -> () { unimplemented!() }

  /// Use `std::sync::mpmc::Sender::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `std::sync::mpmc::Sender::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Use `std::sync::mpmc::Sender::drop(&mut self)` to obtain `()`.
  pub fn drop(&mut self) -> () { unimplemented!() }

  /// Use `std::sync::mpmc::Sender::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result { unimplemented!() }

  /// Returns the argument unchanged.
  pub fn from(t: T) -> T { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Returns true if the channel is disconnected.
  pub fn is_disconnected(&self) -> bool { unimplemented!() }

  /// Returns true if the channel is empty.
  pub fn is_empty(&self) -> bool { unimplemented!() }

  /// Returns true if the channel is full.
  pub fn is_full(&self) -> bool { unimplemented!() }

  /// Returns the number of messages in the channel.
  pub fn len(&self) -> usize { unimplemented!() }

  /// Use `std::sync::mpmc::Sender::pin_drop(self: Pin<&mut Self>)` to obtain `()`.
  pub fn pin_drop(self: Pin<&mut Self>) -> () { unimplemented!() }

  /// Returns true if senders belong to the same channel.
  pub fn same_channel(&self, other: &Sender<T>) -> bool { unimplemented!() }

  /// Attempts to send a value on this channel, returning it back if it could not be sent.
  pub fn send(&self, msg: T) -> Result<(), SendError<T>> { unimplemented!() }

  /// Waits for a message to be sent into the channel, but only until a given deadline.
  pub fn send_deadline( &self, msg: T, deadline: Instant, ) -> Result<(), SendTimeoutError<T>> { unimplemented!() }

  /// Waits for a message to be sent into the channel, but only for a limited time.
  pub fn send_timeout( &self, msg: T, timeout: Duration, ) -> Result<(), SendTimeoutError<T>> { unimplemented!() }

  /// Use `std::sync::mpmc::Sender::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Use `std::sync::mpmc::Sender::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::sync::mpmc::Sender::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Attempts to send a message into the channel without blocking.
  pub fn try_send(&self, msg: T) -> Result<(), TrySendError<T>> { unimplemented!() }

  /// Use `std::sync::mpmc::Sender::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
