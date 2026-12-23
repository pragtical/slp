use std::sync::mpsc::SyncSender;

/// The sending-half of Rust’s synchronous sync_channel type.
impl SyncSender {

  /// Use `std::sync::mpsc::SyncSender::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::sync::mpsc::SyncSender::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::sync::mpsc::SyncSender::clone(&self)` to obtain `SyncSender<T>`.
  pub fn clone(&self) -> SyncSender<T> { unimplemented!() }

  /// Use `std::sync::mpsc::SyncSender::clone_from(&mut self, source: &Self)` to obtain `()`.
  pub fn clone_from(&mut self, source: &Self) -> () { unimplemented!() }

  /// Use `std::sync::mpsc::SyncSender::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `std::sync::mpsc::SyncSender::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Use `std::sync::mpsc::SyncSender::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result { unimplemented!() }

  /// Returns the argument unchanged.
  pub fn from(t: T) -> T { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Sends a value on this synchronous channel.
  pub fn send(&self, t: T) -> Result<(), SendError<T>> { unimplemented!() }

  /// Use `std::sync::mpsc::SyncSender::share(&self)` to obtain `Self`.
  pub fn share(&self) -> Self { unimplemented!() }

  /// Use `std::sync::mpsc::SyncSender::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Use `std::sync::mpsc::SyncSender::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::sync::mpsc::SyncSender::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Attempts to send a value on this channel without blocking.
  pub fn try_send(&self, t: T) -> Result<(), TrySendError<T>> { unimplemented!() }

  /// Use `std::sync::mpsc::SyncSender::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
