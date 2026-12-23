use std::fs::Dir;

/// An object providing access to a directory on the filesystem.
impl Dir {

  /// Use `std::fs::Dir::as_fd(&self)` to obtain `BorrowedFd<'_>`.
  pub fn as_fd(&self) -> BorrowedFd<'_> { unimplemented!() }

  /// Use `std::fs::Dir::as_raw_fd(&self)` to obtain `RawFd`.
  pub fn as_raw_fd(&self) -> RawFd { unimplemented!() }

  /// Use `std::fs::Dir::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::fs::Dir::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Attempts to create a directory relative to this directory.
  pub fn create_dir(&self, path: P) -> Result<()> { unimplemented!() }

  /// Use `std::fs::Dir::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result { unimplemented!() }

  /// Use `std::fs::Dir::from(value: Dir)` to obtain `Self`.
  pub fn from(value: Dir) -> Self { unimplemented!() }

  /// Use `std::fs::Dir::from_raw_fd(fd: RawFd)` to obtain `Self`.
  pub fn from_raw_fd(fd: RawFd) -> Self { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Use `std::fs::Dir::into_raw_fd(self)` to obtain `RawFd`.
  pub fn into_raw_fd(self) -> RawFd { unimplemented!() }

  /// Queries metadata about the underlying directory.
  pub fn metadata(&self) -> Result<Metadata> { unimplemented!() }

  /// Attempts to open a directory at path in read-only mode.
  pub fn open(path: P) -> Result<Self> { unimplemented!() }

  /// Attempts to open a directory in read-only mode relative to this directory.
  pub fn open_dir(&self, path: P) -> Result<Self> { unimplemented!() }

  /// Attempts to open a directory relative to this directory according to opts.
  pub fn open_dir_with( &self, path: P, opts: &OpenOptions, ) -> Result<Self> { unimplemented!() }

  /// Attempts to open a file in read-only mode relative to this directory.
  pub fn open_file(&self, path: P) -> Result<File> { unimplemented!() }

  /// Attempts to open a file according to opts relative to this directory.
  pub fn open_file_with( &self, path: P, opts: &OpenOptions, ) -> Result<File> { unimplemented!() }

  /// Attempts to open a directory at path with the minimum permissions for traversal.
  pub fn open_for_traversal(path: P) -> Result<Self> { unimplemented!() }

  /// Attempts to open a directory at path according to opts.
  pub fn open_with(path: P, opts: &OpenOptions) -> Result<Self> { unimplemented!() }

  /// Attempts to remove a directory relative to this directory.
  pub fn remove_dir(&self, path: P) -> Result<()> { unimplemented!() }

  /// Attempts to remove a file relative to this directory.
  pub fn remove_file(&self, path: P) -> Result<()> { unimplemented!() }

  /// Attempts to rename a file or directory relative to this directory to a new name, replacing the destination file if present.
  pub fn rename( &self, from: P, to_dir: &Self, to: Q, ) -> Result<()> { unimplemented!() }

  /// Creates a new Dir instance that shares the same underlying directory handle as the existing Dir instance.
  pub fn try_clone(&self) -> Result<Self> { unimplemented!() }

  /// Use `std::fs::Dir::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::fs::Dir::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::fs::Dir::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
