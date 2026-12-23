use std::ffi::c_str::CString;

/// A type representing an owned, C-compatible, nul-terminated string with no nul bytes in the middle.
impl CString {

  /// Returns the contents of this CString as a slice of bytes.
  pub fn as_bytes(&self) -> &[u8] ⓘ { unimplemented!() }

  /// Equivalent to CString::as_bytes() except that the returned slice includes the trailing nul terminator.
  pub fn as_bytes_with_nul(&self) -> &[u8] ⓘ { unimplemented!() }

  /// Extracts a CStr slice containing the entire string.
  pub fn as_c_str(&self) -> &CStr { unimplemented!() }

  /// Returns the inner pointer to this C string.
  pub fn as_ptr(&self) -> *const i8 { unimplemented!() }

  /// Use `std::ffi::c_str::CString::as_ref(&self)` to obtain `&CStr`.
  pub fn as_ref(&self) -> &CStr { unimplemented!() }

  /// Use `std::ffi::c_str::CString::borrow(&self)` to obtain `&CStr`.
  pub fn borrow(&self) -> &CStr { unimplemented!() }

  /// Use `std::ffi::c_str::CString::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Iterates over the bytes in this C string.
  pub fn bytes(&self) -> Bytes<'_> ⓘ { unimplemented!() }

  /// Use `std::ffi::c_str::CString::clamp(self, min: Self, max: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn clamp(self, min: Self, max: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::ffi::c_str::CString::clamp_to(self, range: R)` to obtain `Selfwhere Self: Sized, R: ClampBounds<Self>,`.
  pub fn clamp_to(self, range: R) -> Selfwhere Self: Sized, R: ClampBounds<Self>, { unimplemented!() }

  /// Use `std::ffi::c_str::CString::clone(&self)` to obtain `CString`.
  pub fn clone(&self) -> CString { unimplemented!() }

  /// Use `std::ffi::c_str::CString::clone_from(&mut self, source: &Self)` to obtain `()`.
  pub fn clone_from(&mut self, source: &Self) -> () { unimplemented!() }

  /// Use `std::ffi::c_str::CString::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `std::ffi::c_str::CString::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Use `std::ffi::c_str::CString::cmp(&self, other: &CString)` to obtain `Ordering`.
  pub fn cmp(&self, other: &CString) -> Ordering { unimplemented!() }

  /// Returns the length of self. Like C’s strlen, this does not include the nul terminator.
  pub fn count_bytes(&self) -> usize { unimplemented!() }

  /// Creates an empty CString.
  pub fn default() -> CString { unimplemented!() }

  /// Use `std::ffi::c_str::CString::deref(&self)` to obtain `&CStr`.
  pub fn deref(&self) -> &CStr { unimplemented!() }

  /// Returns an object that implements Display for safely printing a CStr that may contain non-Unicode data.
  pub fn display(&self) -> Display<'_> { unimplemented!() }

  /// Use `std::ffi::c_str::CString::drop(&mut self)` to obtain `()`.
  pub fn drop(&mut self) -> () { unimplemented!() }

  /// Use `std::ffi::c_str::CString::eq(&self, other: &CString)` to obtain `bool`.
  pub fn eq(&self, other: &CString) -> bool { unimplemented!() }

  /// Use `std::ffi::c_str::CString::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Converts a &CString into a borrowed Cow without copying or allocating.
  pub fn from(s: &'a CString) -> Cow<'a, CStr> { unimplemented!() }

  /// Retakes ownership of a CString that was transferred to C via CString::into_raw.
  pub fn from_raw(ptr: *mut i8) -> CString { unimplemented!() }

  /// Converts a string s into a CString.
  pub fn from_str(s: &str) -> Result<CString, <CString as FromStr>::Err> { unimplemented!() }

  /// Creates a C-compatible string by consuming a byte vector, without checking for interior 0 bytes.
  pub fn from_vec_unchecked(v: Vec<u8>) -> CString { unimplemented!() }

  /// Attempts to convert a Vec<u8> to a CString.
  pub fn from_vec_with_nul(v: Vec<u8>) -> Result<CString, FromVecWithNulError> { unimplemented!() }

  /// Converts a Vec<u8> to a CString without checking the invariants on the given Vec.
  pub fn from_vec_with_nul_unchecked(v: Vec<u8>) -> CString { unimplemented!() }

  /// Use `std::ffi::c_str::CString::ge(&self, other: &Rhs)` to obtain `bool`.
  pub fn ge(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::ffi::c_str::CString::gt(&self, other: &Rhs)` to obtain `bool`.
  pub fn gt(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::ffi::c_str::CString::hash(&self, state: &mut __H)` to obtain `()`.
  pub fn hash(&self, state: &mut __H) -> () { unimplemented!() }

  /// Use `std::ffi::c_str::CString::hash_slice(data: &[Self], state: &mut H)` to obtain `()`.
  pub fn hash_slice(data: &[Self], state: &mut H) -> () { unimplemented!() }

  /// Use `std::ffi::c_str::CString::index(&self, _index: RangeFull)` to obtain `&CStr`.
  pub fn index(&self, _index: RangeFull) -> &CStr { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Converts this CString into a boxed CStr.
  pub fn into_boxed_c_str(self) -> Box<CStr> { unimplemented!() }

  /// Consumes the CString and returns the underlying byte buffer.
  pub fn into_bytes(self) -> Vec<u8> ⓘ { unimplemented!() }

  /// Equivalent to CString::into_bytes() except that the returned vector includes the trailing nul terminator.
  pub fn into_bytes_with_nul(self) -> Vec<u8> ⓘ { unimplemented!() }

  /// Consumes the CString and transfers ownership of the string to a C caller.
  pub fn into_raw(self) -> *mut i8 { unimplemented!() }

  /// Converts the CString into a String if it contains valid UTF-8 data.
  pub fn into_string(self) -> Result<String, IntoStringError> { unimplemented!() }

  /// Returns true if self.to_bytes() has a length of 0.
  pub fn is_empty(&self) -> bool { unimplemented!() }

  /// Use `std::ffi::c_str::CString::le(&self, other: &Rhs)` to obtain `bool`.
  pub fn le(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::ffi::c_str::CString::lt(&self, other: &Rhs)` to obtain `bool`.
  pub fn lt(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::ffi::c_str::CString::max(self, other: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn max(self, other: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::ffi::c_str::CString::min(self, other: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn min(self, other: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::ffi::c_str::CString::ne(&self, other: &Rhs)` to obtain `bool`.
  pub fn ne(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Creates a new C-compatible string from a container of bytes.
  pub fn new(t: T) -> Result<CString, NulError>where T: Into<Vec<u8>>, { unimplemented!() }

  /// Use `std::ffi::c_str::CString::partial_cmp(&self, other: &CString)` to obtain `Option<Ordering>`.
  pub fn partial_cmp(&self, other: &CString) -> Option<Ordering> { unimplemented!() }

  /// Use `std::ffi::c_str::CString::pin_drop(self: Pin<&mut Self>)` to obtain `()`.
  pub fn pin_drop(self: Pin<&mut Self>) -> () { unimplemented!() }

  /// Converts this C string to a byte slice.
  pub fn to_bytes(&self) -> &[u8] ⓘ { unimplemented!() }

  /// Converts this C string to a byte slice containing the trailing 0 byte.
  pub fn to_bytes_with_nul(&self) -> &[u8] ⓘ { unimplemented!() }

  /// Use `std::ffi::c_str::CString::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Yields a &str slice if the CStr contains valid UTF-8.
  pub fn to_str(&self) -> Result<&str, Utf8Error> { unimplemented!() }

  /// Converts a CStr into a Cow<str>.
  pub fn to_string_lossy(&self) -> Cow<'_, str> { unimplemented!() }

  /// Converts a CString into a String if it contains valid UTF-8 data.
  pub fn try_from( value: CString, ) -> Result<String, <String as TryFrom<CString>>::Error> { unimplemented!() }

  /// Use `std::ffi::c_str::CString::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::ffi::c_str::CString::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
