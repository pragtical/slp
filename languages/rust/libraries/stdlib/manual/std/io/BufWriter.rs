use std::io::BufWriter;

/// Wraps a writer and buffers its output.
impl BufWriter {

  /// Use `std::io::BufWriter::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::io::BufWriter::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Returns a reference to the internally buffered data.
  pub fn buffer(&self) -> &[u8] ⓘ { unimplemented!() }

  /// Use `std::io::BufWriter::by_ref(&mut self)` to obtain `&mut Selfwhere Self: Sized,`.
  pub fn by_ref(&mut self) -> &mut Selfwhere Self: Sized, { unimplemented!() }

  /// Returns the number of bytes the internal buffer can hold without flushing.
  pub fn capacity(&self) -> usize { unimplemented!() }

  /// Use `std::io::BufWriter::drop(&mut self)` to obtain `()`.
  pub fn drop(&mut self) -> () { unimplemented!() }

  /// Use `std::io::BufWriter::flush(&mut self)` to obtain `Result<(), Error>`.
  pub fn flush(&mut self) -> Result<(), Error> { unimplemented!() }

  /// Use `std::io::BufWriter::fmt(&self, fmt: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, fmt: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Returns the argument unchanged.
  pub fn from(t: T) -> T { unimplemented!() }

  /// Gets a mutable reference to the underlying writer.
  pub fn get_mut(&mut self) -> &mut W { unimplemented!() }

  /// Gets a reference to the underlying writer.
  pub fn get_ref(&self) -> &W { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Unwraps this BufWriter<W>, returning the underlying writer.
  pub fn into_inner(self) -> Result<W, IntoInnerError<BufWriter<W>>> { unimplemented!() }

  /// Disassembles this BufWriter<W>, returning the underlying writer, and any buffered but unwritten data.
  pub fn into_parts(self) -> (W, Result<Vec<u8>, WriterPanicked>) { unimplemented!() }

  /// Use `std::io::BufWriter::is_write_vectored(&self)` to obtain `bool`.
  pub fn is_write_vectored(&self) -> bool { unimplemented!() }

  /// Creates a new BufWriter<W> with a default buffer capacity. The default is currently 8 KiB, but may change in the future.
  pub fn new(inner: W) -> BufWriter<W> ⓘ { unimplemented!() }

  /// Use `std::io::BufWriter::pin_drop(self: Pin<&mut Self>)` to obtain `()`.
  pub fn pin_drop(self: Pin<&mut Self>) -> () { unimplemented!() }

  /// Use `std::io::BufWriter::rewind(&mut self)` to obtain `Result<(), Error>`.
  pub fn rewind(&mut self) -> Result<(), Error> { unimplemented!() }

  /// Seek to the offset, in bytes, in the underlying writer.
  pub fn seek(&mut self, pos: SeekFrom) -> Result<u64, Error> { unimplemented!() }

  /// Use `std::io::BufWriter::seek_relative(&mut self, offset: i64)` to obtain `Result<(), Error>`.
  pub fn seek_relative(&mut self, offset: i64) -> Result<(), Error> { unimplemented!() }

  /// Use `std::io::BufWriter::stream_len(&mut self)` to obtain `Result<u64, Error>`.
  pub fn stream_len(&mut self) -> Result<u64, Error> { unimplemented!() }

  /// Use `std::io::BufWriter::stream_position(&mut self)` to obtain `Result<u64, Error>`.
  pub fn stream_position(&mut self) -> Result<u64, Error> { unimplemented!() }

  /// Use `std::io::BufWriter::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::io::BufWriter::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::io::BufWriter::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

  /// Creates a new BufWriter<W> with at least the specified buffer capacity.
  pub fn with_capacity(capacity: usize, inner: W) -> BufWriter<W> ⓘ { unimplemented!() }

  /// Use `std::io::BufWriter::write(&mut self, buf: &[u8])` to obtain `Result<usize, Error>`.
  pub fn write(&mut self, buf: &[u8]) -> Result<usize, Error> { unimplemented!() }

  /// Use `std::io::BufWriter::write_all(&mut self, buf: &[u8])` to obtain `Result<(), Error>`.
  pub fn write_all(&mut self, buf: &[u8]) -> Result<(), Error> { unimplemented!() }

  /// Use `std::io::BufWriter::write_all_vectored(&mut self, bufs: &mut [IoSlice<'_>])` to obtain `Result<(), Error>`.
  pub fn write_all_vectored(&mut self, bufs: &mut [IoSlice<'_>]) -> Result<(), Error> { unimplemented!() }

  /// Use `std::io::BufWriter::write_fmt(&mut self, args: Arguments<'_>)` to obtain `Result<(), Error>`.
  pub fn write_fmt(&mut self, args: Arguments<'_>) -> Result<(), Error> { unimplemented!() }

  /// Use `std::io::BufWriter::write_vectored(&mut self, bufs: &[IoSlice<'_>])` to obtain `Result<usize, Error>`.
  pub fn write_vectored(&mut self, bufs: &[IoSlice<'_>]) -> Result<usize, Error> { unimplemented!() }

}
