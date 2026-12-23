use std::sync::mpsc::Sender;

/// The sending-half of Rust’s asynchronous channel type.
impl Sender {

  /// Use `std::sync::mpsc::Sender::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::sync::mpsc::Sender::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Clone a sender to send to other threads.
  pub fn clone(&self) -> Sender<T> { unimplemented!() }

  /// Use `std::sync::mpsc::Sender::clone_from(&mut self, source: &Self)` to obtain `()`.
  pub fn clone_from(&mut self, source: &Self) -> () { unimplemented!() }

  /// Use `std::sync::mpsc::Sender::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `std::sync::mpsc::Sender::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Use `std::sync::mpsc::Sender::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result { unimplemented!() }

  /// Returns the argument unchanged.
  pub fn from(t: T) -> T { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Returns true if the channel is disconnected.
  pub fn is_disconnected(&self) -> bool { unimplemented!() }

  /// Attempts to send a value on this channel, returning it back if it could not be sent.
  pub fn send(&self, t: T) -> Result<(), SendError<T>> { unimplemented!() }

  /// Use `std::sync::mpsc::Sender::share(&self)` to obtain `Self`.
  pub fn share(&self) -> Self { unimplemented!() }

  /// Use `std::sync::mpsc::Sender::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Use `std::sync::mpsc::Sender::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::sync::mpsc::Sender::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::sync::mpsc::Sender::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
