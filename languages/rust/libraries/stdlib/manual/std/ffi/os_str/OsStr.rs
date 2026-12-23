use std::ffi::os_str::OsStr;

/// Borrowed reference to an OS string (see OsString).
impl OsStr {

  /// Use `std::ffi::os_str::OsStr::as_bytes(&self)` to obtain `&[u8] ⓘ`.
  pub fn as_bytes(&self) -> &[u8] ⓘ { unimplemented!() }

  /// Converts an OS string slice to a byte slice. To convert the byte slice back into an OS string slice, use the OsStr::from_encoded_bytes_unchecked function.
  pub fn as_encoded_bytes(&self) -> &[u8] ⓘ { unimplemented!() }

  /// Returns the same string as a string slice &OsStr.
  pub fn as_os_str(&self) -> &OsStr { unimplemented!() }

  /// Use `std::ffi::os_str::OsStr::as_ref(&self)` to obtain `&OsStr`.
  pub fn as_ref(&self) -> &OsStr { unimplemented!() }

  /// Use `std::ffi::os_str::OsStr::borrow(&self)` to obtain `&OsStr`.
  pub fn borrow(&self) -> &OsStr { unimplemented!() }

  /// Use `std::ffi::os_str::OsStr::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::ffi::os_str::OsStr::clone(&self)` to obtain `Self`.
  pub fn clone(&self) -> Self { unimplemented!() }

  /// Use `std::ffi::os_str::OsStr::clone_from(&mut self, source: &Self)` to obtain `()`.
  pub fn clone_from(&mut self, source: &Self) -> () { unimplemented!() }

  /// Use `std::ffi::os_str::OsStr::clone_into(&self, target: &mut OsString)` to obtain `()`.
  pub fn clone_into(&self, target: &mut OsString) -> () { unimplemented!() }

  /// Use `std::ffi::os_str::OsStr::clone_to_uninit(&self, dst: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dst: *mut u8) -> () { unimplemented!() }

  /// Use `std::ffi::os_str::OsStr::cmp(&self, other: &OsStr)` to obtain `Ordering`.
  pub fn cmp(&self, other: &OsStr) -> Ordering { unimplemented!() }

  /// Use `std::ffi::os_str::OsStr::default()` to obtain `Box<OsStr>`.
  pub fn default() -> Box<OsStr> { unimplemented!() }

  /// Returns an object that implements Display for safely printing an OsStr that may contain non-Unicode data. This may perform lossy conversion, depending on the platform. If you would like an implementation which escapes the OsStr please use Debug instead.
  pub fn display(&self) -> Display<'_> { unimplemented!() }

  /// Use `std::ffi::os_str::OsStr::encode_wide(&self)` to obtain `EncodeWide<'_> ⓘ`.
  pub fn encode_wide(&self) -> EncodeWide<'_> ⓘ { unimplemented!() }

  /// Use `std::ffi::os_str::OsStr::eq(&self, other: &OsStr)` to obtain `bool`.
  pub fn eq(&self, other: &OsStr) -> bool { unimplemented!() }

  /// Checks that two strings are an ASCII case-insensitive match.
  pub fn eq_ignore_ascii_case(&self, other: S) -> bool { unimplemented!() }

  /// Use `std::ffi::os_str::OsStr::extend(&mut self, iter: I)` to obtain `()`.
  pub fn extend(&mut self, iter: I) -> () { unimplemented!() }

  /// Use `std::ffi::os_str::OsStr::extend_one(&mut self, item: T)` to obtain `()`.
  pub fn extend_one(&mut self, item: T) -> () { unimplemented!() }

  /// Use `std::ffi::os_str::OsStr::extend_reserve(&mut self, additional: usize)` to obtain `()`.
  pub fn extend_reserve(&mut self, additional: usize) -> () { unimplemented!() }

  /// Use `std::ffi::os_str::OsStr::fmt(&self, formatter: &mut Formatter<'_>)` to obtain `Result`.
  pub fn fmt(&self, formatter: &mut Formatter<'_>) -> Result { unimplemented!() }

  /// Converts the string reference into a Cow::Borrowed.
  pub fn from(s: &'a OsStr) -> Cow<'a, OsStr> { unimplemented!() }

  /// Use `std::ffi::os_str::OsStr::from_bytes(slice: &[u8])` to obtain `&OsStr`.
  pub fn from_bytes(slice: &[u8]) -> &OsStr { unimplemented!() }

  /// Converts a slice of bytes to an OS string slice without checking that the string contains valid OsStr-encoded data.
  pub fn from_encoded_bytes_unchecked(bytes: &[u8]) -> &Self { unimplemented!() }

  /// Use `std::ffi::os_str::OsStr::from_iter(iter: I)` to obtain `Self`.
  pub fn from_iter(iter: I) -> Self { unimplemented!() }

  /// Use `std::ffi::os_str::OsStr::ge(&self, other: &OsStr)` to obtain `bool`.
  pub fn ge(&self, other: &OsStr) -> bool { unimplemented!() }

  /// Use `std::ffi::os_str::OsStr::gt(&self, other: &OsStr)` to obtain `bool`.
  pub fn gt(&self, other: &OsStr) -> bool { unimplemented!() }

  /// Use `std::ffi::os_str::OsStr::hash(&self, state: &mut H)` to obtain `()`.
  pub fn hash(&self, state: &mut H) -> () { unimplemented!() }

  /// Converts a Box<OsStr> into an OsString without copying or allocating.
  pub fn into_os_string(self: Box<Self>) -> OsString { unimplemented!() }

  /// Checks if all characters in this string are within the ASCII range.
  pub fn is_ascii(&self) -> bool { unimplemented!() }

  /// Checks whether the OsStr is empty.
  pub fn is_empty(&self) -> bool { unimplemented!() }

  /// Use `std::ffi::os_str::OsStr::join(slice: &Self, sep: &OsStr)` to obtain `OsString`.
  pub fn join(slice: &Self, sep: &OsStr) -> OsString { unimplemented!() }

  /// Use `std::ffi::os_str::OsStr::le(&self, other: &OsStr)` to obtain `bool`.
  pub fn le(&self, other: &OsStr) -> bool { unimplemented!() }

  /// Returns the length of this OsStr.
  pub fn len(&self) -> usize { unimplemented!() }

  /// Use `std::ffi::os_str::OsStr::lt(&self, other: &OsStr)` to obtain `bool`.
  pub fn lt(&self, other: &OsStr) -> bool { unimplemented!() }

  /// Converts this string to its ASCII lower case equivalent in-place.
  pub fn make_ascii_lowercase(&mut self) -> () { unimplemented!() }

  /// Converts this string to its ASCII upper case equivalent in-place.
  pub fn make_ascii_uppercase(&mut self) -> () { unimplemented!() }

  /// Use `std::ffi::os_str::OsStr::ne(&self, other: &Rhs)` to obtain `bool`.
  pub fn ne(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Coerces into an OsStr slice.
  pub fn new(s: &S) -> &OsStr { unimplemented!() }

  /// Use `std::ffi::os_str::OsStr::partial_cmp(&self, other: &OsStr)` to obtain `Option<Ordering>`.
  pub fn partial_cmp(&self, other: &OsStr) -> Option<Ordering> { unimplemented!() }

  /// Takes a substring based on a range that corresponds to the return value of OsStr::as_encoded_bytes.
  pub fn slice_encoded_bytes(&self, range: R) -> &Self { unimplemented!() }

  /// Divides one string slice into two at an index.
  pub fn split_at(&self, mid: usize) -> (&OsStr, &OsStr) { unimplemented!() }

  /// Divides one string slice into two at an index.
  pub fn split_at_checked(&self, mid: usize) -> Option<(&OsStr, &OsStr)> { unimplemented!() }

  /// Returns a copy of this string where each character is mapped to its ASCII lower case equivalent.
  pub fn to_ascii_lowercase(&self) -> OsString { unimplemented!() }

  /// Returns a copy of this string where each character is mapped to its ASCII upper case equivalent.
  pub fn to_ascii_uppercase(&self) -> OsString { unimplemented!() }

  /// Copies the slice into an owned OsString.
  pub fn to_os_string(&self) -> OsString { unimplemented!() }

  /// Use `std::ffi::os_str::OsStr::to_owned(&self)` to obtain `OsString`.
  pub fn to_owned(&self) -> OsString { unimplemented!() }

  /// Yields a &str slice if the OsStr is valid Unicode.
  pub fn to_str(&self) -> Option<&str> { unimplemented!() }

  /// Converts an OsStr to a Cow<str>.
  pub fn to_string_lossy(&self) -> Cow<'_, str> { unimplemented!() }

  /// Tries to convert an &OsStr to a &str.
  pub fn try_from(value: &'a OsStr) -> Result<Self, Self::Error> { unimplemented!() }

  /// Use `std::ffi::os_str::OsStr::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
