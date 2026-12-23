use std::path::Path;

/// A slice of a path (akin to str).
impl Path {

  /// Makes the path absolute without accessing the filesystem.
  pub fn absolute(&self) -> Result<PathBuf> { unimplemented!() }

  /// Produces an iterator over Path and its ancestors.
  pub fn ancestors(&self) -> Ancestors<'_> ⓘ { unimplemented!() }

  /// Yields a mutable reference to the underlying OsStr slice.
  pub fn as_mut_os_str(&mut self) -> &mut OsStr { unimplemented!() }

  /// Yields the underlying OsStr slice.
  pub fn as_os_str(&self) -> &OsStr { unimplemented!() }

  /// Returns the same path as &Path.
  pub fn as_path(&self) -> &Path { unimplemented!() }

  /// Use `std::path::Path::as_ref(&self)` to obtain `&OsStr`.
  pub fn as_ref(&self) -> &OsStr { unimplemented!() }

  /// Use `std::path::Path::borrow(&self)` to obtain `&Path`.
  pub fn borrow(&self) -> &Path { unimplemented!() }

  /// Use `std::path::Path::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Returns the canonical, absolute form of the path with all intermediate components normalized and symbolic links resolved.
  pub fn canonicalize(&self) -> Result<PathBuf> { unimplemented!() }

  /// Use `std::path::Path::clone(&self)` to obtain `Self`.
  pub fn clone(&self) -> Self { unimplemented!() }

  /// Use `std::path::Path::clone_from(&mut self, source: &Self)` to obtain `()`.
  pub fn clone_from(&mut self, source: &Self) -> () { unimplemented!() }

  /// Use `std::path::Path::clone_into(&self, target: &mut PathBuf)` to obtain `()`.
  pub fn clone_into(&self, target: &mut PathBuf) -> () { unimplemented!() }

  /// Use `std::path::Path::clone_to_uninit(&self, dst: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dst: *mut u8) -> () { unimplemented!() }

  /// Use `std::path::Path::cmp(&self, other: &Path)` to obtain `Ordering`.
  pub fn cmp(&self, other: &Path) -> Ordering { unimplemented!() }

  /// Produces an iterator over the Components of the path.
  pub fn components(&self) -> Components<'_> ⓘ { unimplemented!() }

  /// Returns an object that implements Display for safely printing paths that may contain non-Unicode data. This may perform lossy conversion, depending on the platform. If you would like an implementation which escapes the path please use Debug instead.
  pub fn display(&self) -> Display<'_> { unimplemented!() }

  /// Determines whether child is a suffix of self.
  pub fn ends_with(&self, child: P) -> bool { unimplemented!() }

  /// Use `std::path::Path::eq(&self, other: &Path)` to obtain `bool`.
  pub fn eq(&self, other: &Path) -> bool { unimplemented!() }

  /// Returns true if the path points at an existing entity.
  pub fn exists(&self) -> bool { unimplemented!() }

  /// Extracts the extension (without the leading dot) of self.file_name, if possible.
  pub fn extension(&self) -> Option<&OsStr> { unimplemented!() }

  /// Returns the final component of the Path, if there is one.
  pub fn file_name(&self) -> Option<&OsStr> { unimplemented!() }

  /// Extracts the prefix of self.file_name.
  pub fn file_prefix(&self) -> Option<&OsStr> { unimplemented!() }

  /// Extracts the stem (non-extension) portion of self.file_name.
  pub fn file_stem(&self) -> Option<&OsStr> { unimplemented!() }

  /// Use `std::path::Path::fmt(&self, formatter: &mut Formatter<'_>)` to obtain `Result`.
  pub fn fmt(&self, formatter: &mut Formatter<'_>) -> Result { unimplemented!() }

  /// Creates a clone-on-write pointer from a reference to Path.
  pub fn from(s: &'a Path) -> Cow<'a, Path> { unimplemented!() }

  /// Use `std::path::Path::ge(&self, other: &Rhs)` to obtain `bool`.
  pub fn ge(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::path::Path::gt(&self, other: &Rhs)` to obtain `bool`.
  pub fn gt(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Returns true if the Path has a root.
  pub fn has_root(&self) -> bool { unimplemented!() }

  /// Checks whether the path ends in a trailing separator.
  pub fn has_trailing_sep(&self) -> bool { unimplemented!() }

  /// Use `std::path::Path::hash(&self, h: &mut H)` to obtain `()`.
  pub fn hash(&self, h: &mut H) -> () { unimplemented!() }

  /// Use `std::path::Path::into_iter(self)` to obtain `Iter<'a> ⓘ`.
  pub fn into_iter(self) -> Iter<'a> ⓘ { unimplemented!() }

  /// Converts a Box<Path> into a PathBuf without copying or allocating.
  pub fn into_path_buf(self: Box<Self>) -> PathBuf { unimplemented!() }

  /// Returns true if the Path is absolute, i.e., if it is independent of the current directory.
  pub fn is_absolute(&self) -> bool { unimplemented!() }

  /// Returns true if the path exists on disk and is pointing at a directory.
  pub fn is_dir(&self) -> bool { unimplemented!() }

  /// Checks whether the Path is empty.
  pub fn is_empty(&self) -> bool { unimplemented!() }

  /// Returns true if the path exists on disk and is pointing at a regular file.
  pub fn is_file(&self) -> bool { unimplemented!() }

  /// Returns true if the Path is relative, i.e., not absolute.
  pub fn is_relative(&self) -> bool { unimplemented!() }

  /// Returns true if the path exists on disk and is pointing at a symbolic link.
  pub fn is_symlink(&self) -> bool { unimplemented!() }

  /// Produces an iterator over the path’s components viewed as OsStr slices.
  pub fn iter(&self) -> Iter<'_> ⓘ { unimplemented!() }

  /// Creates an owned PathBuf with path adjoined to self.
  pub fn join(&self, path: P) -> PathBuf { unimplemented!() }

  /// Use `std::path::Path::le(&self, other: &Rhs)` to obtain `bool`.
  pub fn le(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::path::Path::lt(&self, other: &Rhs)` to obtain `bool`.
  pub fn lt(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Queries the file system to get information about a file, directory, etc.
  pub fn metadata(&self) -> Result<Metadata> { unimplemented!() }

  /// Use `std::path::Path::ne(&self, other: &Rhs)` to obtain `bool`.
  pub fn ne(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Directly wraps a string slice as a Path slice.
  pub fn new(s: &S) -> &Path { unimplemented!() }

  /// Normalize a path, including .. without traversing the filesystem.
  pub fn normalize_lexically(&self) -> Result<PathBuf, NormalizeError> { unimplemented!() }

  /// Returns the Path without its final component, if there is one.
  pub fn parent(&self) -> Option<&Path> { unimplemented!() }

  /// Use `std::path::Path::partial_cmp(&self, other: &Path)` to obtain `Option<Ordering>`.
  pub fn partial_cmp(&self, other: &Path) -> Option<Ordering> { unimplemented!() }

  /// Returns an iterator over the entries within a directory.
  pub fn read_dir(&self) -> Result<ReadDir> { unimplemented!() }

  /// Reads a symbolic link, returning the file that the link points to.
  pub fn read_link(&self) -> Result<PathBuf> { unimplemented!() }

  /// Determines whether base is a prefix of self.
  pub fn starts_with(&self, base: P) -> bool { unimplemented!() }

  /// Returns a path that, when joined onto base, yields self.
  pub fn strip_prefix(&self, base: P) -> Result<&Path, StripPrefixError>where P: AsRef<Path>, { unimplemented!() }

  /// Queries the metadata about a file without following symlinks.
  pub fn symlink_metadata(&self) -> Result<Metadata> { unimplemented!() }

  /// Use `std::path::Path::to_owned(&self)` to obtain `PathBuf`.
  pub fn to_owned(&self) -> PathBuf { unimplemented!() }

  /// Converts a Path to an owned PathBuf.
  pub fn to_path_buf(&self) -> PathBuf { unimplemented!() }

  /// Yields a &str slice if the Path is valid unicode.
  pub fn to_str(&self) -> Option<&str> { unimplemented!() }

  /// Converts a Path to a Cow<str>.
  pub fn to_string_lossy(&self) -> Cow<'_, str> { unimplemented!() }

  /// Returns a path with the optional prefix removed.
  pub fn trim_prefix(&self, base: P) -> &Pathwhere P: AsRef<Path>, { unimplemented!() }

  /// Trims a trailing separator from a path, if possible.
  pub fn trim_trailing_sep(&self) -> &Path { unimplemented!() }

  /// Returns Ok(true) if the path points at an existing entity.
  pub fn try_exists(&self) -> Result<bool> { unimplemented!() }

  /// Use `std::path::Path::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

  /// Creates an owned PathBuf like self but with the extension added.
  pub fn with_added_extension(&self, extension: S) -> PathBuf { unimplemented!() }

  /// Creates an owned PathBuf like self but with the given extension.
  pub fn with_extension(&self, extension: S) -> PathBuf { unimplemented!() }

  /// Creates an owned PathBuf like self but with the given file name.
  pub fn with_file_name(&self, file_name: S) -> PathBuf { unimplemented!() }

  /// Ensures that a path has a trailing separator, allocating a PathBuf if necessary.
  pub fn with_trailing_sep(&self) -> Cow<'_, Path> { unimplemented!() }

}
