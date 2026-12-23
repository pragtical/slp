use std::ffi::c_str::CStr;

/// A dynamically-sized view of a C string.
impl CStr {

  /// Returns the same string as a string slice &CStr.
  pub fn as_c_str(&self) -> &CStr { unimplemented!() }

  /// Returns the inner pointer to this C string.
  pub fn as_ptr(&self) -> *const i8 { unimplemented!() }

  /// Use `std::ffi::c_str::CStr::as_ref(&self)` to obtain `&CStr`.
  pub fn as_ref(&self) -> &CStr { unimplemented!() }

  /// Use `std::ffi::c_str::CStr::borrow(&self)` to obtain `&CStr`.
  pub fn borrow(&self) -> &CStr { unimplemented!() }

  /// Use `std::ffi::c_str::CStr::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Iterates over the bytes in this C string.
  pub fn bytes(&self) -> Bytes<'_> ⓘ { unimplemented!() }

  /// Use `std::ffi::c_str::CStr::clone(&self)` to obtain `Box<CStr, A>`.
  pub fn clone(&self) -> Box<CStr, A> { unimplemented!() }

  /// Use `std::ffi::c_str::CStr::clone_from(&mut self, source: &Self)` to obtain `()`.
  pub fn clone_from(&mut self, source: &Self) -> () { unimplemented!() }

  /// Use `std::ffi::c_str::CStr::clone_into(&self, target: &mut CString)` to obtain `()`.
  pub fn clone_into(&self, target: &mut CString) -> () { unimplemented!() }

  /// Use `std::ffi::c_str::CStr::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Use `std::ffi::c_str::CStr::cmp(&self, other: &CStr)` to obtain `Ordering`.
  pub fn cmp(&self, other: &CStr) -> Ordering { unimplemented!() }

  /// Returns the length of self. Like C’s strlen, this does not include the nul terminator.
  pub fn count_bytes(&self) -> usize { unimplemented!() }

  /// Use `std::ffi::c_str::CStr::default()` to obtain `&CStr`.
  pub fn default() -> &CStr { unimplemented!() }

  /// Returns an object that implements Display for safely printing a CStr that may contain non-Unicode data.
  pub fn display(&self) -> Display<'_> { unimplemented!() }

  /// Use `std::ffi::c_str::CStr::eq(&self, other: &CStr)` to obtain `bool`.
  pub fn eq(&self, other: &CStr) -> bool { unimplemented!() }

  /// Use `std::ffi::c_str::CStr::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Converts a CStr into a borrowed Cow without copying or allocating.
  pub fn from(s: &'a CStr) -> Cow<'a, CStr> { unimplemented!() }

  /// Creates a C string wrapper from a byte slice with any number of nuls.
  pub fn from_bytes_until_nul( bytes: &[u8], ) -> Result<&CStr, FromBytesUntilNulError> { unimplemented!() }

  /// Creates a C string wrapper from a byte slice with exactly one nul terminator.
  pub fn from_bytes_with_nul( bytes: &[u8], ) -> Result<&CStr, FromBytesWithNulError> { unimplemented!() }

  /// Unsafely creates a C string wrapper from a byte slice.
  pub fn from_bytes_with_nul_unchecked(bytes: &[u8]) -> &CStr { unimplemented!() }

  /// Wraps a raw C string with a safe C string wrapper.
  pub fn from_ptr(ptr: *const i8) -> &'a CStr { unimplemented!() }

  /// Use `std::ffi::c_str::CStr::ge(&self, other: &Rhs)` to obtain `bool`.
  pub fn ge(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::ffi::c_str::CStr::gt(&self, other: &Rhs)` to obtain `bool`.
  pub fn gt(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::ffi::c_str::CStr::hash(&self, state: &mut __H)` to obtain `()`.
  pub fn hash(&self, state: &mut __H) -> () { unimplemented!() }

  /// Use `std::ffi::c_str::CStr::index(&self, index: RangeFrom<usize>)` to obtain `&CStr`.
  pub fn index(&self, index: RangeFrom<usize>) -> &CStr { unimplemented!() }

  /// Converts a Box<CStr> into a CString without copying or allocating.
  pub fn into_c_string(self: Box<CStr>) -> CString { unimplemented!() }

  /// Returns true if self.to_bytes() has a length of 0.
  pub fn is_empty(&self) -> bool { unimplemented!() }

  /// Use `std::ffi::c_str::CStr::le(&self, other: &Rhs)` to obtain `bool`.
  pub fn le(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::ffi::c_str::CStr::lt(&self, other: &Rhs)` to obtain `bool`.
  pub fn lt(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::ffi::c_str::CStr::ne(&self, other: &Rhs)` to obtain `bool`.
  pub fn ne(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::ffi::c_str::CStr::partial_cmp(&self, other: &CStr)` to obtain `Option<Ordering>`.
  pub fn partial_cmp(&self, other: &CStr) -> Option<Ordering> { unimplemented!() }

  /// Converts this C string to a byte slice.
  pub fn to_bytes(&self) -> &[u8] ⓘ { unimplemented!() }

  /// Converts this C string to a byte slice containing the trailing 0 byte.
  pub fn to_bytes_with_nul(&self) -> &[u8] ⓘ { unimplemented!() }

  /// Use `std::ffi::c_str::CStr::to_owned(&self)` to obtain `CString`.
  pub fn to_owned(&self) -> CString { unimplemented!() }

  /// Yields a &str slice if the CStr contains valid UTF-8.
  pub fn to_str(&self) -> Result<&str, Utf8Error> { unimplemented!() }

  /// Converts a CStr into a Cow<str>.
  pub fn to_string_lossy(&self) -> Cow<'_, str> { unimplemented!() }

  /// Use `std::ffi::c_str::CStr::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
