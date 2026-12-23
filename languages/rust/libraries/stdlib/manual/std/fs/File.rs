use std::fs::File;

/// An object providing access to an open file on the filesystem.
impl File {

  /// Use `std::fs::File::as_fd(&self)` to obtain `BorrowedFd<'_>`.
  pub fn as_fd(&self) -> BorrowedFd<'_> { unimplemented!() }

  /// Use `std::fs::File::as_handle(&self)` to obtain `BorrowedHandle<'_>`.
  pub fn as_handle(&self) -> BorrowedHandle<'_> { unimplemented!() }

  /// Use `std::fs::File::as_raw_fd(&self)` to obtain `RawFd`.
  pub fn as_raw_fd(&self) -> RawFd { unimplemented!() }

  /// Use `std::fs::File::as_raw_handle(&self)` to obtain `RawHandle`.
  pub fn as_raw_handle(&self) -> RawHandle { unimplemented!() }

  /// Use `std::fs::File::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::fs::File::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::fs::File::by_ref(&mut self)` to obtain `&mut Selfwhere Self: Sized,`.
  pub fn by_ref(&mut self) -> &mut Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::fs::File::bytes(self)` to obtain `Bytes<Self> ⓘwhere Self: Sized,`.
  pub fn bytes(self) -> Bytes<Self> ⓘwhere Self: Sized, { unimplemented!() }

  /// Use `std::fs::File::chain(self, next: R)` to obtain `Chain<Self, R> ⓘwhere R: Read, Self: Sized,`.
  pub fn chain(self, next: R) -> Chain<Self, R> ⓘwhere R: Read, Self: Sized, { unimplemented!() }

  /// Opens a file in write-only mode.
  pub fn create(path: P) -> Result<File> { unimplemented!() }

  /// Opens a file in write-only mode with buffering.
  pub fn create_buffered(path: P) -> Result<BufWriter<File>> { unimplemented!() }

  /// Creates a new file in read-write mode; error if the file exists.
  pub fn create_new(path: P) -> Result<File> { unimplemented!() }

  /// Flushes the file, ensuring that all intermediately buffered contents reach their destination.
  pub fn flush(&mut self) -> Result<()> { unimplemented!() }

  /// Use `std::fs::File::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result { unimplemented!() }

  /// Takes ownership of a File’s underlying file handle.
  pub fn from(file: File) -> OwnedHandle { unimplemented!() }

  /// Use `std::fs::File::from_raw_fd(fd: RawFd)` to obtain `File ⓘ`.
  pub fn from_raw_fd(fd: RawFd) -> File ⓘ { unimplemented!() }

  /// Use `std::fs::File::from_raw_handle(handle: RawHandle)` to obtain `File ⓘ`.
  pub fn from_raw_handle(handle: RawHandle) -> File ⓘ { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Use `std::fs::File::into_raw_fd(self)` to obtain `RawFd`.
  pub fn into_raw_fd(self) -> RawFd { unimplemented!() }

  /// Use `std::fs::File::into_raw_handle(self)` to obtain `RawHandle`.
  pub fn into_raw_handle(self) -> RawHandle { unimplemented!() }

  /// Determines if File has an efficient read_vectored implementation.
  pub fn is_read_vectored(&self) -> bool { unimplemented!() }

  /// Use `std::fs::File::is_terminal(&self)` to obtain `bool`.
  pub fn is_terminal(&self) -> bool { unimplemented!() }

  /// Determines if File has an efficient write_vectored implementation.
  pub fn is_write_vectored(&self) -> bool { unimplemented!() }

  /// Acquire an exclusive lock on the file. Blocks until the lock can be acquired.
  pub fn lock(&self) -> Result<()> { unimplemented!() }

  /// Acquire a shared (non-exclusive) lock on the file. Blocks until the lock can be acquired.
  pub fn lock_shared(&self) -> Result<()> { unimplemented!() }

  /// Queries metadata about the underlying file.
  pub fn metadata(&self) -> Result<Metadata> { unimplemented!() }

  /// Attempts to open a file in read-only mode.
  pub fn open(path: P) -> Result<File> { unimplemented!() }

  /// Attempts to open a file in read-only mode with buffering.
  pub fn open_buffered(path: P) -> Result<BufReader<File>> { unimplemented!() }

  /// Returns a new OpenOptions object.
  pub fn options() -> OpenOptions { unimplemented!() }

  /// Reads some bytes from the file.
  pub fn read(&mut self, buf: &mut [u8]) -> Result<usize> { unimplemented!() }

  /// Use `std::fs::File::read_array(&mut self)` to obtain `Result<[u8`.
  pub fn read_array(&mut self) -> Result<[u8 { unimplemented!() }

  /// Use `std::fs::File::read_at(&self, buf: &mut [u8], offset: u64)` to obtain `Result<usize>`.
  pub fn read_at(&self, buf: &mut [u8], offset: u64) -> Result<usize> { unimplemented!() }

  /// Use `std::fs::File::read_be(&mut self)` to obtain `Result<T, Error>where T: FromEndianBytes, Self: Sized,`.
  pub fn read_be(&mut self) -> Result<T, Error>where T: FromEndianBytes, Self: Sized, { unimplemented!() }

  /// Use `std::fs::File::read_buf(&mut self, cursor: BorrowedCursor<'_, u8>)` to obtain `Result<()>`.
  pub fn read_buf(&mut self, cursor: BorrowedCursor<'_, u8>) -> Result<()> { unimplemented!() }

  /// Use `std::fs::File::read_buf_at(&self, buf: BorrowedCursor<'_, u8>, offset: u64)` to obtain `Result<()>`.
  pub fn read_buf_at(&self, buf: BorrowedCursor<'_, u8>, offset: u64) -> Result<()> { unimplemented!() }

  /// Use `std::fs::File::read_buf_exact( &mut self, cursor: BorrowedCursor<'_, u8>, )` to obtain `Result<(), Error>`.
  pub fn read_buf_exact( &mut self, cursor: BorrowedCursor<'_, u8>, ) -> Result<(), Error> { unimplemented!() }

  /// Use `std::fs::File::read_buf_exact_at( &self, buf: BorrowedCursor<'_, u8>, offset: u64, )` to obtain `Result<()>`.
  pub fn read_buf_exact_at( &self, buf: BorrowedCursor<'_, u8>, offset: u64, ) -> Result<()> { unimplemented!() }

  /// Use `std::fs::File::read_exact(&mut self, buf: &mut [u8])` to obtain `Result<(), Error>`.
  pub fn read_exact(&mut self, buf: &mut [u8]) -> Result<(), Error> { unimplemented!() }

  /// Use `std::fs::File::read_exact_at(&self, buf: &mut [u8], offset: u64)` to obtain `Result<()>`.
  pub fn read_exact_at(&self, buf: &mut [u8], offset: u64) -> Result<()> { unimplemented!() }

  /// Use `std::fs::File::read_le(&mut self)` to obtain `Result<T, Error>where T: FromEndianBytes, Self: Sized,`.
  pub fn read_le(&mut self) -> Result<T, Error>where T: FromEndianBytes, Self: Sized, { unimplemented!() }

  /// Use `std::fs::File::read_to_end(&mut self, buf: &mut Vec<u8>)` to obtain `Result<usize>`.
  pub fn read_to_end(&mut self, buf: &mut Vec<u8>) -> Result<usize> { unimplemented!() }

  /// Use `std::fs::File::read_to_string(&mut self, buf: &mut String)` to obtain `Result<usize>`.
  pub fn read_to_string(&mut self, buf: &mut String) -> Result<usize> { unimplemented!() }

  /// Like read, except that it reads into a slice of buffers.
  pub fn read_vectored(&mut self, bufs: &mut [IoSliceMut<'_>]) -> Result<usize> { unimplemented!() }

  /// Use `std::fs::File::read_vectored_at( &self, bufs: &mut [IoSliceMut<'_>], offset: u64, )` to obtain `Result<usize>`.
  pub fn read_vectored_at( &self, bufs: &mut [IoSliceMut<'_>], offset: u64, ) -> Result<usize> { unimplemented!() }

  /// Use `std::fs::File::rewind(&mut self)` to obtain `Result<(), Error>`.
  pub fn rewind(&mut self) -> Result<(), Error> { unimplemented!() }

  /// Seek to an offset, in bytes in a file.
  pub fn seek(&mut self, pos: SeekFrom) -> Result<u64> { unimplemented!() }

  /// Use `std::fs::File::seek_read(&self, buf: &mut [u8], offset: u64)` to obtain `Result<usize>`.
  pub fn seek_read(&self, buf: &mut [u8], offset: u64) -> Result<usize> { unimplemented!() }

  /// Use `std::fs::File::seek_read_buf(&self, buf: BorrowedCursor<'_, u8>, offset: u64)` to obtain `Result<()>`.
  pub fn seek_read_buf(&self, buf: BorrowedCursor<'_, u8>, offset: u64) -> Result<()> { unimplemented!() }

  /// Use `std::fs::File::seek_read_exact(&self, buf: &mut [u8], offset: u64)` to obtain `Result<()>`.
  pub fn seek_read_exact(&self, buf: &mut [u8], offset: u64) -> Result<()> { unimplemented!() }

  /// Use `std::fs::File::seek_relative(&mut self, offset: i64)` to obtain `Result<(), Error>`.
  pub fn seek_relative(&mut self, offset: i64) -> Result<(), Error> { unimplemented!() }

  /// Use `std::fs::File::seek_write(&self, buf: &[u8], offset: u64)` to obtain `Result<usize>`.
  pub fn seek_write(&self, buf: &[u8], offset: u64) -> Result<usize> { unimplemented!() }

  /// Use `std::fs::File::seek_write_all(&self, buf: &[u8], offset: u64)` to obtain `Result<()>`.
  pub fn seek_write_all(&self, buf: &[u8], offset: u64) -> Result<()> { unimplemented!() }

  /// Truncates or extends the underlying file, updating the size of this file to become size.
  pub fn set_len(&self, size: u64) -> Result<()> { unimplemented!() }

  /// Changes the modification time of the underlying file.
  pub fn set_modified(&self, time: SystemTime) -> Result<()> { unimplemented!() }

  /// Changes the permissions on the underlying file.
  pub fn set_permissions(&self, perm: Permissions) -> Result<()> { unimplemented!() }

  /// Changes the timestamps of the underlying file.
  pub fn set_times(&self, times: FileTimes) -> Result<()> { unimplemented!() }

  /// Returns the length of this file (in bytes).
  pub fn stream_len(&mut self) -> Result<u64> { unimplemented!() }

  /// Use `std::fs::File::stream_position(&mut self)` to obtain `Result<u64>`.
  pub fn stream_position(&mut self) -> Result<u64> { unimplemented!() }

  /// Attempts to sync all OS-internal file content and metadata to disk.
  pub fn sync_all(&self) -> Result<()> { unimplemented!() }

  /// This function is similar to sync_all, except that it might not synchronize file metadata to the filesystem.
  pub fn sync_data(&self) -> Result<()> { unimplemented!() }

  /// Use `std::fs::File::take(self, limit: u64)` to obtain `Take<Self> ⓘwhere Self: Sized,`.
  pub fn take(self, limit: u64) -> Take<Self> ⓘwhere Self: Sized, { unimplemented!() }

  /// Creates a new File instance that shares the same underlying file handle as the existing File instance. Reads, writes, and seeks will affect both File instances simultaneously.
  pub fn try_clone(&self) -> Result<File> { unimplemented!() }

  /// Use `std::fs::File::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::fs::File::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Try to acquire an exclusive lock on the file.
  pub fn try_lock(&self) -> Result<(), TryLockError> { unimplemented!() }

  /// Try to acquire a shared (non-exclusive) lock on the file.
  pub fn try_lock_shared(&self) -> Result<(), TryLockError> { unimplemented!() }

  /// Use `std::fs::File::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

  /// Release all locks on the file.
  pub fn unlock(&self) -> Result<()> { unimplemented!() }

  /// Writes some bytes to the file.
  pub fn write(&mut self, buf: &[u8]) -> Result<usize> { unimplemented!() }

  /// Use `std::fs::File::write_all(&mut self, buf: &[u8])` to obtain `Result<(), Error>`.
  pub fn write_all(&mut self, buf: &[u8]) -> Result<(), Error> { unimplemented!() }

  /// Use `std::fs::File::write_all_at(&self, buf: &[u8], offset: u64)` to obtain `Result<()>`.
  pub fn write_all_at(&self, buf: &[u8], offset: u64) -> Result<()> { unimplemented!() }

  /// Use `std::fs::File::write_all_vectored(&mut self, bufs: &mut [IoSlice<'_>])` to obtain `Result<(), Error>`.
  pub fn write_all_vectored(&mut self, bufs: &mut [IoSlice<'_>]) -> Result<(), Error> { unimplemented!() }

  /// Use `std::fs::File::write_at(&self, buf: &[u8], offset: u64)` to obtain `Result<usize>`.
  pub fn write_at(&self, buf: &[u8], offset: u64) -> Result<usize> { unimplemented!() }

  /// Use `std::fs::File::write_fmt(&mut self, args: Arguments<'_>)` to obtain `Result<(), Error>`.
  pub fn write_fmt(&mut self, args: Arguments<'_>) -> Result<(), Error> { unimplemented!() }

  /// Like write, except that it writes into a slice of buffers.
  pub fn write_vectored(&mut self, bufs: &[IoSlice<'_>]) -> Result<usize> { unimplemented!() }

  /// Use `std::fs::File::write_vectored_at(&self, bufs: &[IoSlice<'_>], offset: u64)` to obtain `Result<usize>`.
  pub fn write_vectored_at(&self, bufs: &[IoSlice<'_>], offset: u64) -> Result<usize> { unimplemented!() }

}
