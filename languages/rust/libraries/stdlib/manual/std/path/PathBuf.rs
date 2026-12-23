use std::path::PathBuf;

/// An owned, mutable path (akin to String).
impl PathBuf {

  /// Makes the path absolute without accessing the filesystem.
  pub fn absolute(&self) -> Result<PathBuf> { unimplemented!() }

  /// Append self.extension with extension.
  pub fn add_extension(&mut self, extension: S) -> bool { unimplemented!() }

  /// Produces an iterator over Path and its ancestors.
  pub fn ancestors(&self) -> Ancestors<'_> ⓘ { unimplemented!() }

  /// Yields a mutable reference to the underlying OsStr slice.
  pub fn as_mut_os_str(&mut self) -> &mut OsStr { unimplemented!() }

  /// Yields a mutable reference to the underlying OsString instance.
  pub fn as_mut_os_string(&mut self) -> &mut OsString { unimplemented!() }

  /// Yields the underlying OsStr slice.
  pub fn as_os_str(&self) -> &OsStr { unimplemented!() }

  /// Coerces to a Path slice.
  pub fn as_path(&self) -> &Path { unimplemented!() }

  /// Use `std::path::PathBuf::as_ref(&self)` to obtain `&OsStr`.
  pub fn as_ref(&self) -> &OsStr { unimplemented!() }

  /// Use `std::path::PathBuf::borrow(&self)` to obtain `&Path`.
  pub fn borrow(&self) -> &Path { unimplemented!() }

  /// Use `std::path::PathBuf::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Returns the canonical, absolute form of the path with all intermediate components normalized and symbolic links resolved.
  pub fn canonicalize(&self) -> Result<PathBuf> { unimplemented!() }

  /// Invokes capacity on the underlying instance of OsString.
  pub fn capacity(&self) -> usize { unimplemented!() }

  /// Use `std::path::PathBuf::clamp(self, min: Self, max: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn clamp(self, min: Self, max: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::path::PathBuf::clamp_to(self, range: R)` to obtain `Selfwhere Self: Sized, R: ClampBounds<Self>,`.
  pub fn clamp_to(self, range: R) -> Selfwhere Self: Sized, R: ClampBounds<Self>, { unimplemented!() }

  /// Invokes clear on the underlying instance of OsString.
  pub fn clear(&mut self) -> () { unimplemented!() }

  /// Use `std::path::PathBuf::clone(&self)` to obtain `Self`.
  pub fn clone(&self) -> Self { unimplemented!() }

  /// Clones the contents of source into self.
  pub fn clone_from(&mut self, source: &Self) -> () { unimplemented!() }

  /// Use `std::path::PathBuf::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `std::path::PathBuf::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Use `std::path::PathBuf::cmp(&self, other: &PathBuf)` to obtain `Ordering`.
  pub fn cmp(&self, other: &PathBuf) -> Ordering { unimplemented!() }

  /// Produces an iterator over the Components of the path.
  pub fn components(&self) -> Components<'_> ⓘ { unimplemented!() }

  /// Use `std::path::PathBuf::default()` to obtain `Self`.
  pub fn default() -> Self { unimplemented!() }

  /// Use `std::path::PathBuf::deref(&self)` to obtain `&Path`.
  pub fn deref(&self) -> &Path { unimplemented!() }

  /// Use `std::path::PathBuf::deref_mut(&mut self)` to obtain `&mut Path`.
  pub fn deref_mut(&mut self) -> &mut Path { unimplemented!() }

  /// Returns an object that implements Display for safely printing paths that may contain non-Unicode data. This may perform lossy conversion, depending on the platform. If you would like an implementation which escapes the path please use Debug instead.
  pub fn display(&self) -> Display<'_> { unimplemented!() }

  /// Determines whether child is a suffix of self.
  pub fn ends_with(&self, child: P) -> bool { unimplemented!() }

  /// Use `std::path::PathBuf::eq(&self, other: &PathBuf)` to obtain `bool`.
  pub fn eq(&self, other: &PathBuf) -> bool { unimplemented!() }

  /// Returns true if the path points at an existing entity.
  pub fn exists(&self) -> bool { unimplemented!() }

  /// Extends self with Path elements from iter.
  pub fn extend(&mut self, iter: I) -> () { unimplemented!() }

  /// Use `std::path::PathBuf::extend_one(&mut self, p: P)` to obtain `()`.
  pub fn extend_one(&mut self, p: P) -> () { unimplemented!() }

  /// Use `std::path::PathBuf::extend_reserve(&mut self, additional: usize)` to obtain `()`.
  pub fn extend_reserve(&mut self, additional: usize) -> () { unimplemented!() }

  /// Extracts the extension (without the leading dot) of self.file_name, if possible.
  pub fn extension(&self) -> Option<&OsStr> { unimplemented!() }

  /// Returns the final component of the Path, if there is one.
  pub fn file_name(&self) -> Option<&OsStr> { unimplemented!() }

  /// Extracts the prefix of self.file_name.
  pub fn file_prefix(&self) -> Option<&OsStr> { unimplemented!() }

  /// Extracts the stem (non-extension) portion of self.file_name.
  pub fn file_stem(&self) -> Option<&OsStr> { unimplemented!() }

  /// Use `std::path::PathBuf::fmt(&self, formatter: &mut Formatter<'_>)` to obtain `Result`.
  pub fn fmt(&self, formatter: &mut Formatter<'_>) -> Result { unimplemented!() }

  /// Creates a clone-on-write pointer from a reference to PathBuf.
  pub fn from(p: &'a PathBuf) -> Cow<'a, Path> { unimplemented!() }

  /// Creates a new PathBuf from the Path elements of an iterator.
  pub fn from_iter(iter: I) -> PathBuf { unimplemented!() }

  /// Use `std::path::PathBuf::from_str(s: &str)` to obtain `Result<Self, !>`.
  pub fn from_str(s: &str) -> Result<Self, !> { unimplemented!() }

  /// Use `std::path::PathBuf::ge(&self, other: &Rhs)` to obtain `bool`.
  pub fn ge(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::path::PathBuf::gt(&self, other: &Rhs)` to obtain `bool`.
  pub fn gt(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Returns true if the Path has a root.
  pub fn has_root(&self) -> bool { unimplemented!() }

  /// Checks whether the path ends in a trailing separator.
  pub fn has_trailing_sep(&self) -> bool { unimplemented!() }

  /// Use `std::path::PathBuf::hash(&self, h: &mut H)` to obtain `()`.
  pub fn hash(&self, h: &mut H) -> () { unimplemented!() }

  /// Use `std::path::PathBuf::hash_slice(data: &[Self], state: &mut H)` to obtain `()`.
  pub fn hash_slice(data: &[Self], state: &mut H) -> () { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Converts this PathBuf into a boxed Path.
  pub fn into_boxed_path(self) -> Box<Path> { unimplemented!() }

  /// Use `std::path::PathBuf::into_iter(self)` to obtain `Iter<'a> ⓘ`.
  pub fn into_iter(self) -> Iter<'a> ⓘ { unimplemented!() }

  /// Consumes the PathBuf, yielding its internal OsString storage.
  pub fn into_os_string(self) -> OsString { unimplemented!() }

  /// Converts the PathBuf into a String if it contains valid Unicode data.
  pub fn into_string(self) -> Result<String, PathBuf> { unimplemented!() }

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

  /// Use `std::path::PathBuf::le(&self, other: &Rhs)` to obtain `bool`.
  pub fn le(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Consumes and leaks the PathBuf, returning a mutable reference to the contents, &'a mut Path.
  pub fn leak(self) -> &'a mut Path { unimplemented!() }

  /// Use `std::path::PathBuf::lt(&self, other: &Rhs)` to obtain `bool`.
  pub fn lt(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::path::PathBuf::max(self, other: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn max(self, other: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Queries the file system to get information about a file, directory, etc.
  pub fn metadata(&self) -> Result<Metadata> { unimplemented!() }

  /// Use `std::path::PathBuf::min(self, other: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn min(self, other: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::path::PathBuf::ne(&self, other: &Rhs)` to obtain `bool`.
  pub fn ne(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Allocates an empty PathBuf.
  pub fn new() -> PathBuf { unimplemented!() }

  /// Normalize a path, including .. without traversing the filesystem.
  pub fn normalize_lexically(&self) -> Result<PathBuf, NormalizeError> { unimplemented!() }

  /// Returns the Path without its final component, if there is one.
  pub fn parent(&self) -> Option<&Path> { unimplemented!() }

  /// Use `std::path::PathBuf::partial_cmp(&self, other: &PathBuf)` to obtain `Option<Ordering>`.
  pub fn partial_cmp(&self, other: &PathBuf) -> Option<Ordering> { unimplemented!() }

  /// Truncates self to self.parent.
  pub fn pop(&mut self) -> bool { unimplemented!() }

  /// Removes a trailing separator from the path, if possible.
  pub fn pop_trailing_sep(&mut self) -> () { unimplemented!() }

  /// Extends self with path.
  pub fn push(&mut self, path: P) -> () { unimplemented!() }

  /// Adds a trailing separator to the path.
  pub fn push_trailing_sep(&mut self) -> () { unimplemented!() }

  /// Returns an iterator over the entries within a directory.
  pub fn read_dir(&self) -> Result<ReadDir> { unimplemented!() }

  /// Reads a symbolic link, returning the file that the link points to.
  pub fn read_link(&self) -> Result<PathBuf> { unimplemented!() }

  /// Invokes reserve on the underlying instance of OsString.
  pub fn reserve(&mut self, additional: usize) -> () { unimplemented!() }

  /// Invokes reserve_exact on the underlying instance of OsString.
  pub fn reserve_exact(&mut self, additional: usize) -> () { unimplemented!() }

  /// Updates self.extension to Some(extension) or to None if extension is empty.
  pub fn set_extension(&mut self, extension: S) -> bool { unimplemented!() }

  /// Updates self.file_name to file_name.
  pub fn set_file_name(&mut self, file_name: S) -> () { unimplemented!() }

  /// Sets whether the path has a trailing separator.
  pub fn set_trailing_sep(&mut self, trailing_sep: bool) -> () { unimplemented!() }

  /// Invokes shrink_to on the underlying instance of OsString.
  pub fn shrink_to(&mut self, min_capacity: usize) -> () { unimplemented!() }

  /// Invokes shrink_to_fit on the underlying instance of OsString.
  pub fn shrink_to_fit(&mut self) -> () { unimplemented!() }

  /// Determines whether base is a prefix of self.
  pub fn starts_with(&self, base: P) -> bool { unimplemented!() }

  /// Returns a path that, when joined onto base, yields self.
  pub fn strip_prefix(&self, base: P) -> Result<&Path, StripPrefixError>where P: AsRef<Path>, { unimplemented!() }

  /// Queries the metadata about a file without following symlinks.
  pub fn symlink_metadata(&self) -> Result<Metadata> { unimplemented!() }

  /// Use `std::path::PathBuf::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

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

  /// Use `std::path::PathBuf::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::path::PathBuf::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Invokes try_reserve on the underlying instance of OsString.
  pub fn try_reserve(&mut self, additional: usize) -> Result<(), TryReserveError> { unimplemented!() }

  /// Invokes try_reserve_exact on the underlying instance of OsString.
  pub fn try_reserve_exact( &mut self, additional: usize, ) -> Result<(), TryReserveError> { unimplemented!() }

  /// Use `std::path::PathBuf::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

  /// Creates an owned PathBuf like self but with the extension added.
  pub fn with_added_extension(&self, extension: S) -> PathBuf { unimplemented!() }

  /// Creates a new PathBuf with a given capacity used to create the internal OsString. See with_capacity defined on OsString.
  pub fn with_capacity(capacity: usize) -> PathBuf { unimplemented!() }

  /// Creates an owned PathBuf like self but with the given extension.
  pub fn with_extension(&self, extension: S) -> PathBuf { unimplemented!() }

  /// Creates an owned PathBuf like self but with the given file name.
  pub fn with_file_name(&self, file_name: S) -> PathBuf { unimplemented!() }

  /// Ensures that a path has a trailing separator, allocating a PathBuf if necessary.
  pub fn with_trailing_sep(&self) -> Cow<'_, Path> { unimplemented!() }

}
