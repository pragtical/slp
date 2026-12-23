use std::path::PathBuf;

/// Owned filesystem path. Append a component with `push` or build a new path with `join`.
impl PathBuf {

  /// Allocates an empty `PathBuf`.
  pub fn new() -> PathBuf { unimplemented!() }

  /// Creates a new `PathBuf` with a given capacity used to create the internal [`OsString`]. See [`with_capacity`] defined on [`OsString`].
  pub fn with_capacity(capacity: usize) -> PathBuf { unimplemented!() }

  /// Extracts a slice corresponding to the portion of the path remaining for iteration.
  pub fn as_path(&self) -> &Path { unimplemented!() }

  /// Consumes and leaks the `PathBuf`, returning a mutable reference to the contents, `&'a mut Path`.
  pub fn leak(self) -> &'a mut Path { unimplemented!() }

  /// Extends `self` with `path`.
  pub fn push(&mut self, path: P) -> () { unimplemented!() }

  /// Truncates `self` to [`self.parent`].
  pub fn pop(&mut self) -> bool { unimplemented!() }

  /// Updates [`self.file_name`] to `file_name`.
  pub fn set_file_name(&mut self, file_name: S) -> () { unimplemented!() }

  /// Updates [`self.extension`] to `Some(extension)` or to `None` if `extension` is empty.
  pub fn set_extension(&mut self, extension: S) -> bool { unimplemented!() }

  /// Append [`self.extension`] with `extension`.
  pub fn add_extension(&mut self, extension: S) -> bool { unimplemented!() }

  /// Yields a mutable reference to the underlying [`OsString`] instance.
  pub fn as_mut_os_string(&mut self) -> &mut OsString { unimplemented!() }

  /// Consumes the `PathBuf`, yielding its internal [`OsString`] storage.
  pub fn into_os_string(self) -> OsString { unimplemented!() }

  /// Converts the `PathBuf` into a `String` if it contains valid Unicode data.
  pub fn into_string(self) -> Result<String, PathBuf> { unimplemented!() }

  /// Converts this `PathBuf` into a [boxed](Box) [`Path`].
  pub fn into_boxed_path(self) -> Box<Path> { unimplemented!() }

  /// Invokes [`capacity`] on the underlying instance of [`OsString`].
  pub fn capacity(&self) -> usize { unimplemented!() }

  /// Invokes [`clear`] on the underlying instance of [`OsString`].
  pub fn clear(&mut self) -> () { unimplemented!() }

  /// Invokes [`reserve`] on the underlying instance of [`OsString`].
  pub fn reserve(&mut self, additional: usize) -> () { unimplemented!() }

  /// Invokes [`try_reserve`] on the underlying instance of [`OsString`].
  pub fn try_reserve(&mut self, additional: usize) -> Result<(), TryReserveError> { unimplemented!() }

  /// Invokes [`reserve_exact`] on the underlying instance of [`OsString`].
  pub fn reserve_exact(&mut self, additional: usize) -> () { unimplemented!() }

  /// Invokes [`try_reserve_exact`] on the underlying instance of [`OsString`].
  pub fn try_reserve_exact(&mut self, additional: usize) -> Result<(), TryReserveError> { unimplemented!() }

  /// Invokes [`shrink_to_fit`] on the underlying instance of [`OsString`].
  pub fn shrink_to_fit(&mut self) -> () { unimplemented!() }

  /// Invokes [`shrink_to`] on the underlying instance of [`OsString`].
  pub fn shrink_to(&mut self, min_capacity: usize) -> () { unimplemented!() }
}
