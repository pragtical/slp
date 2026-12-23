use std::path::Path;

/// Borrowed filesystem path. Use `PathBuf` when the path needs independent ownership.
impl Path {

  /// Allocates an empty `PathBuf`.
  pub fn new(s: &S) -> &Path { unimplemented!() }

  /// Returns the raw [`OsStr`] slice for this prefix.
  pub fn as_os_str(&self) -> &OsStr { unimplemented!() }

  /// Yields a mutable reference to the underlying [`OsStr`] slice.
  pub fn as_mut_os_str(&mut self) -> &mut OsStr { unimplemented!() }
  /// Borrow a UTF-8 representation if the path is valid Unicode. Invalid input gives `None`.
  pub fn to_str(&self) -> Option<&str> { unimplemented!() }
  /// Render the path as Unicode, using replacement characters for invalid sequences.
  pub fn to_string_lossy(&self) -> Cow<'_, str> { unimplemented!() }
  /// Copy this path into an owned `PathBuf`.
  pub fn to_path_buf(&self) -> PathBuf { unimplemented!() }

  /// Returns `true` if the `Path` is absolute, i.e., if it is independent of the current directory.
  pub fn is_absolute(&self) -> bool { unimplemented!() }

  /// Returns `true` if the `Path` is relative, i.e., not absolute.
  pub fn is_relative(&self) -> bool { unimplemented!() }

  /// Returns `true` if the `Path` has a root.
  pub fn has_root(&self) -> bool { unimplemented!() }

  /// Returns the `Path` without its final component, if there is one.
  pub fn parent(&self) -> Option<&Path> { unimplemented!() }

  /// Produces an iterator over `Path` and its ancestors.
  pub fn ancestors(&self) -> Ancestors<'_> { unimplemented!() }

  /// Returns the final component of the `Path`, if there is one.
  pub fn file_name(&self) -> Option<&OsStr> { unimplemented!() }

  /// Returns a path that, when joined onto `base`, yields `self`.
  pub fn strip_prefix(&self, base: P) -> Result<&Path, StripPrefixError> { unimplemented!() }

  /// Returns a path with the optional prefix removed.
  pub fn trim_prefix(&self, base: P) -> &Path { unimplemented!() }

  /// Determines whether `base` is a prefix of `self`.
  pub fn starts_with(&self, base: P) -> bool { unimplemented!() }

  /// Determines whether `child` is a suffix of `self`.
  pub fn ends_with(&self, child: P) -> bool { unimplemented!() }

  /// Checks whether the `Path` is empty.
  pub fn is_empty(&self) -> bool { unimplemented!() }

  /// Extracts the stem (non-extension) portion of [`self.file_name`].
  pub fn file_stem(&self) -> Option<&OsStr> { unimplemented!() }

  /// Extracts the prefix of [`self.file_name`].
  pub fn file_prefix(&self) -> Option<&OsStr> { unimplemented!() }

  /// Extracts the extension (without the leading dot) of [`self.file_name`], if possible.
  pub fn extension(&self) -> Option<&OsStr> { unimplemented!() }

  /// Creates an owned [`PathBuf`] with `path` adjoined to `self`.
  pub fn join(&self, path: P) -> PathBuf { unimplemented!() }

  /// Creates an owned [`PathBuf`] like `self` but with the given file name.
  pub fn with_file_name(&self, file_name: S) -> PathBuf { unimplemented!() }

  /// Creates an owned [`PathBuf`] like `self` but with the given extension.
  pub fn with_extension(&self, extension: S) -> PathBuf { unimplemented!() }

  /// Creates an owned [`PathBuf`] like `self` but with the extension added.
  pub fn with_added_extension(&self, extension: S) -> PathBuf { unimplemented!() }

  /// Produces an iterator over the [`Component`]s of the path.
  pub fn components(&self) -> Components<'_> { unimplemented!() }

  /// Produces an iterator over the path's components viewed as [`OsStr`] slices.
  pub fn iter(&self) -> Iter<'_> { unimplemented!() }
  /// Adapt the path for display using `{}`. This conversion can lose non-Unicode data.
  pub fn display(&self) -> Display<'_> { unimplemented!() }

  /// Queries the file system to get information about a file, directory, etc.
  pub fn metadata(&self) -> io::Result<fs::Metadata> { unimplemented!() }

  /// Queries the metadata about a file without following symlinks.
  pub fn symlink_metadata(&self) -> io::Result<fs::Metadata> { unimplemented!() }

  /// Returns the canonical, absolute form of the path with all intermediate components normalized and symbolic links resolved.
  pub fn canonicalize(&self) -> io::Result<PathBuf> { unimplemented!() }

  /// Reads a symbolic link, returning the file that the link points to.
  pub fn read_link(&self) -> io::Result<PathBuf> { unimplemented!() }

  /// Returns an iterator over the entries within a directory.
  pub fn read_dir(&self) -> io::Result<fs::ReadDir> { unimplemented!() }

  /// Returns `true` if the path points at an existing entity.
  pub fn exists(&self) -> bool { unimplemented!() }

  /// Returns `Ok(true)` if the path points at an existing entity.
  pub fn try_exists(&self) -> io::Result<bool> { unimplemented!() }

  /// Returns `true` if the path exists on disk and is pointing at a regular file.
  pub fn is_file(&self) -> bool { unimplemented!() }

  /// Returns `true` if the path exists on disk and is pointing at a directory.
  pub fn is_dir(&self) -> bool { unimplemented!() }

  /// Returns `true` if the path exists on disk and is pointing at a symbolic link.
  pub fn is_symlink(&self) -> bool { unimplemented!() }

  /// Converts a [`Box<Path>`](Box) into a [`PathBuf`] without copying or allocating.
  pub fn into_path_buf(self: Box<Self>) -> PathBuf { unimplemented!() }
}
