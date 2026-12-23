use std::io::BorrowedCursor;

/// A writeable view of the unfilled portion of a BorrowedBuf.
impl BorrowedCursor {

  /// Advances the cursor by asserting that n elements have been filled.
  pub fn advance(&mut self, n: usize) -> &mut BorrowedCursor<'a, T> { unimplemented!() }

  /// Advances the cursor by asserting that n elements have been filled.
  pub fn advance_checked(&mut self, n: usize) -> &mut BorrowedCursor<'a, T> { unimplemented!() }

  /// Append elements to the cursor, advancing position within its buffer.
  pub fn append(&mut self, buf: &[T]) -> () { unimplemented!() }

  /// Returns a mutable reference to the whole cursor.
  pub fn as_mut(&mut self) -> &mut [MaybeUninit<T>] { unimplemented!() }

  /// Use `std::io::BorrowedCursor::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::io::BorrowedCursor::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::io::BorrowedCursor::by_ref(&mut self)` to obtain `&mut Selfwhere Self: Sized,`.
  pub fn by_ref(&mut self) -> &mut Selfwhere Self: Sized, { unimplemented!() }

  /// Returns the available space in the cursor.
  pub fn capacity(&self) -> usize { unimplemented!() }

  /// Initializes all elements in the cursor with their default value and returns them.
  pub fn ensure_init(&mut self) -> &mut [T] { unimplemented!() }

  /// Use `std::io::BorrowedCursor::flush(&mut self)` to obtain `Result<(), Error>`.
  pub fn flush(&mut self) -> Result<(), Error> { unimplemented!() }

  /// Use `std::io::BorrowedCursor::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Use `std::io::BorrowedCursor::from(buf: BorrowedCursor<'data, T>)` to obtain `BorrowedBuf<'data, T>`.
  pub fn from(buf: BorrowedCursor<'data, T>) -> BorrowedBuf<'data, T> { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Returns true if the buffer is initialized.
  pub fn is_init(&self) -> bool { unimplemented!() }

  /// Use `std::io::BorrowedCursor::is_write_vectored(&self)` to obtain `bool`.
  pub fn is_write_vectored(&self) -> bool { unimplemented!() }

  /// Reborrows this cursor by cloning it with a smaller lifetime.
  pub fn reborrow(&'this mut self) -> BorrowedCursor<'this, T> { unimplemented!() }

  /// Set the buffer as fully initialized.
  pub fn set_init(&mut self) -> () { unimplemented!() }

  /// Use `std::io::BorrowedCursor::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::io::BorrowedCursor::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::io::BorrowedCursor::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

  /// Runs the given closure with a BorrowedBuf containing the unfilled part of the cursor.
  pub fn with_unfilled_buf( &mut self, f: impl FnOnce(&mut BorrowedBuf<'_, T>) -> R, ) -> R { unimplemented!() }

  /// Use `std::io::BorrowedCursor::write(&mut self, buf: &[u8])` to obtain `Result<usize, Error>`.
  pub fn write(&mut self, buf: &[u8]) -> Result<usize, Error> { unimplemented!() }

  /// Use `std::io::BorrowedCursor::write_all(&mut self, buf: &[u8])` to obtain `Result<(), Error>`.
  pub fn write_all(&mut self, buf: &[u8]) -> Result<(), Error> { unimplemented!() }

  /// Use `std::io::BorrowedCursor::write_all_vectored(&mut self, bufs: &mut [IoSlice<'_>])` to obtain `Result<(), Error>`.
  pub fn write_all_vectored(&mut self, bufs: &mut [IoSlice<'_>]) -> Result<(), Error> { unimplemented!() }

  /// Use `std::io::BorrowedCursor::write_fmt(&mut self, args: Arguments<'_>)` to obtain `Result<(), Error>`.
  pub fn write_fmt(&mut self, args: Arguments<'_>) -> Result<(), Error> { unimplemented!() }

  /// Use `std::io::BorrowedCursor::write_vectored(&mut self, bufs: &[IoSlice<'_>])` to obtain `Result<usize, Error>`.
  pub fn write_vectored(&mut self, bufs: &[IoSlice<'_>]) -> Result<usize, Error> { unimplemented!() }

  /// Returns the number of elements written to the BorrowedBuf this cursor was created from.
  pub fn written(&self) -> usize { unimplemented!() }

}
