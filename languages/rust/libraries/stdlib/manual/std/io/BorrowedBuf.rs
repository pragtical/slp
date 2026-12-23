use std::io::BorrowedBuf;

/// A borrowed buffer of initially uninitialized elements, which is incrementally filled.
impl BorrowedBuf {

  /// Use `std::io::BorrowedBuf::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::io::BorrowedBuf::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Returns the total capacity of the buffer.
  pub fn capacity(&self) -> usize { unimplemented!() }

  /// Clears the buffer, resetting the filled region to empty.
  pub fn clear(&mut self) -> &mut BorrowedBuf<'data, T> { unimplemented!() }

  /// Returns a shared reference to the filled portion of the buffer.
  pub fn filled(&self) -> &[T] { unimplemented!() }

  /// Returns a mutable reference to the filled portion of the buffer.
  pub fn filled_mut(&mut self) -> &mut [T] { unimplemented!() }

  /// Use `std::io::BorrowedBuf::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Use `std::io::BorrowedBuf::from(buf: &'data mut [MaybeUninit<T>])` to obtain `BorrowedBuf<'data, T>`.
  pub fn from(buf: &'data mut [MaybeUninit<T>]) -> BorrowedBuf<'data, T> { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Returns a shared reference to the filled portion of the buffer with its original lifetime.
  pub fn into_filled(self) -> &'data [T] { unimplemented!() }

  /// Returns a mutable reference to the filled portion of the buffer with its original lifetime.
  pub fn into_filled_mut(self) -> &'data mut [T] { unimplemented!() }

  /// Returns true if the buffer is initialized.
  pub fn is_init(&self) -> bool { unimplemented!() }

  /// Returns the length of the filled part of the buffer.
  pub fn len(&self) -> usize { unimplemented!() }

  /// Asserts that the unfilled part of the buffer is initialized.
  pub fn set_init(&mut self) -> &mut BorrowedBuf<'data, T> { unimplemented!() }

  /// Use `std::io::BorrowedBuf::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::io::BorrowedBuf::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::io::BorrowedBuf::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

  /// Returns a cursor over the unfilled part of the buffer.
  pub fn unfilled(&'this mut self) -> BorrowedCursor<'this, T> { unimplemented!() }

}
