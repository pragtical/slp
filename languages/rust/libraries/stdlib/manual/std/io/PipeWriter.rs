use std::io::PipeWriter;

/// Write end of an anonymous pipe.
impl PipeWriter {

  /// Use `std::io::PipeWriter::as_fd(&self)` to obtain `BorrowedFd<'_>`.
  pub fn as_fd(&self) -> BorrowedFd<'_> { unimplemented!() }

  /// Use `std::io::PipeWriter::as_handle(&self)` to obtain `BorrowedHandle<'_>`.
  pub fn as_handle(&self) -> BorrowedHandle<'_> { unimplemented!() }

  /// Use `std::io::PipeWriter::as_raw_fd(&self)` to obtain `RawFd`.
  pub fn as_raw_fd(&self) -> RawFd { unimplemented!() }

  /// Use `std::io::PipeWriter::as_raw_handle(&self)` to obtain `RawHandle`.
  pub fn as_raw_handle(&self) -> RawHandle { unimplemented!() }

  /// Use `std::io::PipeWriter::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::io::PipeWriter::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::io::PipeWriter::by_ref(&mut self)` to obtain `&mut Selfwhere Self: Sized,`.
  pub fn by_ref(&mut self) -> &mut Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::io::PipeWriter::flush(&mut self)` to obtain `Result<()>`.
  pub fn flush(&mut self) -> Result<()> { unimplemented!() }

  /// Use `std::io::PipeWriter::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result { unimplemented!() }

  /// Use `std::io::PipeWriter::from(owned_fd: OwnedFd)` to obtain `Self`.
  pub fn from(owned_fd: OwnedFd) -> Self { unimplemented!() }

  /// Use `std::io::PipeWriter::from_raw_fd(raw_fd: RawFd)` to obtain `Self`.
  pub fn from_raw_fd(raw_fd: RawFd) -> Self { unimplemented!() }

  /// Use `std::io::PipeWriter::from_raw_handle(raw_handle: RawHandle)` to obtain `Self`.
  pub fn from_raw_handle(raw_handle: RawHandle) -> Self { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Use `std::io::PipeWriter::into_raw_fd(self)` to obtain `RawFd`.
  pub fn into_raw_fd(self) -> RawFd { unimplemented!() }

  /// Use `std::io::PipeWriter::into_raw_handle(self)` to obtain `RawHandle`.
  pub fn into_raw_handle(self) -> RawHandle { unimplemented!() }

  /// Use `std::io::PipeWriter::is_write_vectored(&self)` to obtain `bool`.
  pub fn is_write_vectored(&self) -> bool { unimplemented!() }

  /// Creates a new PipeWriter instance that shares the same underlying file description.
  pub fn try_clone(&self) -> Result<Self> { unimplemented!() }

  /// Use `std::io::PipeWriter::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::io::PipeWriter::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::io::PipeWriter::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

  /// Use `std::io::PipeWriter::write(&mut self, buf: &[u8])` to obtain `Result<usize>`.
  pub fn write(&mut self, buf: &[u8]) -> Result<usize> { unimplemented!() }

  /// Use `std::io::PipeWriter::write_all(&mut self, buf: &[u8])` to obtain `Result<(), Error>`.
  pub fn write_all(&mut self, buf: &[u8]) -> Result<(), Error> { unimplemented!() }

  /// Use `std::io::PipeWriter::write_all_vectored(&mut self, bufs: &mut [IoSlice<'_>])` to obtain `Result<(), Error>`.
  pub fn write_all_vectored(&mut self, bufs: &mut [IoSlice<'_>]) -> Result<(), Error> { unimplemented!() }

  /// Use `std::io::PipeWriter::write_fmt(&mut self, args: Arguments<'_>)` to obtain `Result<(), Error>`.
  pub fn write_fmt(&mut self, args: Arguments<'_>) -> Result<(), Error> { unimplemented!() }

  /// Use `std::io::PipeWriter::write_vectored(&mut self, bufs: &[IoSlice<'_>])` to obtain `Result<usize>`.
  pub fn write_vectored(&mut self, bufs: &[IoSlice<'_>]) -> Result<usize> { unimplemented!() }

}
