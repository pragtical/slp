use std::io::LineWriter;

/// Wraps a writer and buffers output to it, flushing whenever a newline (0x0a, '\n') is detected.
impl LineWriter {

  /// Use `std::io::LineWriter::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::io::LineWriter::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::io::LineWriter::by_ref(&mut self)` to obtain `&mut Selfwhere Self: Sized,`.
  pub fn by_ref(&mut self) -> &mut Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::io::LineWriter::flush(&mut self)` to obtain `Result<(), Error>`.
  pub fn flush(&mut self) -> Result<(), Error> { unimplemented!() }

  /// Use `std::io::LineWriter::fmt(&self, fmt: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, fmt: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Returns the argument unchanged.
  pub fn from(t: T) -> T { unimplemented!() }

  /// Gets a mutable reference to the underlying writer.
  pub fn get_mut(&mut self) -> &mut W { unimplemented!() }

  /// Gets a reference to the underlying writer.
  pub fn get_ref(&self) -> &W { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Unwraps this LineWriter, returning the underlying writer.
  pub fn into_inner(self) -> Result<W, IntoInnerError<LineWriter<W>>> { unimplemented!() }

  /// Use `std::io::LineWriter::is_write_vectored(&self)` to obtain `bool`.
  pub fn is_write_vectored(&self) -> bool { unimplemented!() }

  /// Creates a new LineWriter.
  pub fn new(inner: W) -> LineWriter<W> ⓘ { unimplemented!() }

  /// Use `std::io::LineWriter::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::io::LineWriter::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::io::LineWriter::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

  /// Creates a new LineWriter with at least the specified capacity for the internal buffer.
  pub fn with_capacity(capacity: usize, inner: W) -> LineWriter<W> ⓘ { unimplemented!() }

  /// Use `std::io::LineWriter::write(&mut self, buf: &[u8])` to obtain `Result<usize, Error>`.
  pub fn write(&mut self, buf: &[u8]) -> Result<usize, Error> { unimplemented!() }

  /// Use `std::io::LineWriter::write_all(&mut self, buf: &[u8])` to obtain `Result<(), Error>`.
  pub fn write_all(&mut self, buf: &[u8]) -> Result<(), Error> { unimplemented!() }

  /// Use `std::io::LineWriter::write_all_vectored(&mut self, bufs: &mut [IoSlice<'_>])` to obtain `Result<(), Error>`.
  pub fn write_all_vectored(&mut self, bufs: &mut [IoSlice<'_>]) -> Result<(), Error> { unimplemented!() }

  /// Use `std::io::LineWriter::write_fmt(&mut self, fmt: Arguments<'_>)` to obtain `Result<(), Error>`.
  pub fn write_fmt(&mut self, fmt: Arguments<'_>) -> Result<(), Error> { unimplemented!() }

  /// Use `std::io::LineWriter::write_vectored(&mut self, bufs: &[IoSlice<'_>])` to obtain `Result<usize, Error>`.
  pub fn write_vectored(&mut self, bufs: &[IoSlice<'_>]) -> Result<usize, Error> { unimplemented!() }

}
