use std::ffi::os_str::OsString;

/// A type that can represent owned, mutable platform-native strings, but is cheaply inter-convertible with Rust strings.
impl OsString {

  /// Converts an OS string slice to a byte slice. To convert the byte slice back into an OS string slice, use the OsStr::from_encoded_bytes_unchecked function.
  pub fn as_encoded_bytes(&self) -> &[u8] ⓘ { unimplemented!() }

  /// Converts to an OsStr slice.
  pub fn as_os_str(&self) -> &OsStr { unimplemented!() }

  /// Use `std::ffi::os_str::OsString::as_ref(&self)` to obtain `&OsStr`.
  pub fn as_ref(&self) -> &OsStr { unimplemented!() }

  /// Use `std::ffi::os_str::OsString::borrow(&self)` to obtain `&OsStr`.
  pub fn borrow(&self) -> &OsStr { unimplemented!() }

  /// Use `std::ffi::os_str::OsString::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Returns the capacity this OsString can hold without reallocating.
  pub fn capacity(&self) -> usize { unimplemented!() }

  /// Use `std::ffi::os_str::OsString::clamp(self, min: Self, max: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn clamp(self, min: Self, max: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::ffi::os_str::OsString::clamp_to(self, range: R)` to obtain `Selfwhere Self: Sized, R: ClampBounds<Self>,`.
  pub fn clamp_to(self, range: R) -> Selfwhere Self: Sized, R: ClampBounds<Self>, { unimplemented!() }

  /// Truncates the OsString to zero length.
  pub fn clear(&mut self) -> () { unimplemented!() }

  /// Use `std::ffi::os_str::OsString::clone(&self)` to obtain `Self`.
  pub fn clone(&self) -> Self { unimplemented!() }

  /// Clones the contents of source into self.
  pub fn clone_from(&mut self, source: &Self) -> () { unimplemented!() }

  /// Use `std::ffi::os_str::OsString::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `std::ffi::os_str::OsString::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Use `std::ffi::os_str::OsString::cmp(&self, other: &OsString)` to obtain `Ordering`.
  pub fn cmp(&self, other: &OsString) -> Ordering { unimplemented!() }

  /// Constructs an empty OsString.
  pub fn default() -> OsString { unimplemented!() }

  /// Use `std::ffi::os_str::OsString::deref(&self)` to obtain `&OsStr`.
  pub fn deref(&self) -> &OsStr { unimplemented!() }

  /// Use `std::ffi::os_str::OsString::deref_mut(&mut self)` to obtain `&mut OsStr`.
  pub fn deref_mut(&mut self) -> &mut OsStr { unimplemented!() }

  /// Returns an object that implements Display for safely printing an OsStr that may contain non-Unicode data. This may perform lossy conversion, depending on the platform. If you would like an implementation which escapes the OsStr please use Debug instead.
  pub fn display(&self) -> Display<'_> { unimplemented!() }

  /// Use `std::ffi::os_str::OsString::eq(&self, other: &OsString)` to obtain `bool`.
  pub fn eq(&self, other: &OsString) -> bool { unimplemented!() }

  /// Checks that two strings are an ASCII case-insensitive match.
  pub fn eq_ignore_ascii_case(&self, other: S) -> bool { unimplemented!() }

  /// Use `std::ffi::os_str::OsString::extend(&mut self, iter: I)` to obtain `()`.
  pub fn extend(&mut self, iter: I) -> () { unimplemented!() }

  /// Use `std::ffi::os_str::OsString::extend_one(&mut self, item: T)` to obtain `()`.
  pub fn extend_one(&mut self, item: T) -> () { unimplemented!() }

  /// Use `std::ffi::os_str::OsString::extend_reserve(&mut self, additional: usize)` to obtain `()`.
  pub fn extend_reserve(&mut self, additional: usize) -> () { unimplemented!() }

  /// Use `std::ffi::os_str::OsString::fmt(&self, formatter: &mut Formatter<'_>)` to obtain `Result`.
  pub fn fmt(&self, formatter: &mut Formatter<'_>) -> Result { unimplemented!() }

  /// Converts the string reference into a Cow::Borrowed.
  pub fn from(s: &'a OsString) -> Cow<'a, OsStr> { unimplemented!() }

  /// Converts bytes to an OsString without checking that the bytes contains valid OsStr-encoded data.
  pub fn from_encoded_bytes_unchecked(bytes: Vec<u8>) -> Self { unimplemented!() }

  /// Use `std::ffi::os_str::OsString::from_iter(iter: I)` to obtain `Self`.
  pub fn from_iter(iter: I) -> Self { unimplemented!() }

  /// Use `std::ffi::os_str::OsString::from_str(s: &str)` to obtain `Result<Self, !>`.
  pub fn from_str(s: &str) -> Result<Self, !> { unimplemented!() }

  /// Use `std::ffi::os_str::OsString::from_vec(vec: Vec<u8>)` to obtain `OsString`.
  pub fn from_vec(vec: Vec<u8>) -> OsString { unimplemented!() }

  /// Use `std::ffi::os_str::OsString::from_wide(wide: &[u16])` to obtain `OsString`.
  pub fn from_wide(wide: &[u16]) -> OsString { unimplemented!() }

  /// Use `std::ffi::os_str::OsString::ge(&self, other: &OsString)` to obtain `bool`.
  pub fn ge(&self, other: &OsString) -> bool { unimplemented!() }

  /// Use `std::ffi::os_str::OsString::gt(&self, other: &OsString)` to obtain `bool`.
  pub fn gt(&self, other: &OsString) -> bool { unimplemented!() }

  /// Use `std::ffi::os_str::OsString::hash(&self, state: &mut H)` to obtain `()`.
  pub fn hash(&self, state: &mut H) -> () { unimplemented!() }

  /// Use `std::ffi::os_str::OsString::hash_slice(data: &[Self], state: &mut H)` to obtain `()`.
  pub fn hash_slice(data: &[Self], state: &mut H) -> () { unimplemented!() }

  /// Use `std::ffi::os_str::OsString::index(&self, _index: RangeFull)` to obtain `&OsStr`.
  pub fn index(&self, _index: RangeFull) -> &OsStr { unimplemented!() }

  /// Use `std::ffi::os_str::OsString::index_mut(&mut self, _index: RangeFull)` to obtain `&mut OsStr`.
  pub fn index_mut(&mut self, _index: RangeFull) -> &mut OsStr { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Converts this OsString into a boxed OsStr.
  pub fn into_boxed_os_str(self) -> Box<OsStr> { unimplemented!() }

  /// Converts the OsString into a byte vector. To convert the byte vector back into an OsString, use the OsString::from_encoded_bytes_unchecked function.
  pub fn into_encoded_bytes(self) -> Vec<u8> ⓘ { unimplemented!() }

  /// Converts the OsString into a String if it contains valid Unicode data.
  pub fn into_string(self) -> Result<String, OsString> { unimplemented!() }

  /// Use `std::ffi::os_str::OsString::into_vec(self)` to obtain `Vec<u8> ⓘ`.
  pub fn into_vec(self) -> Vec<u8> ⓘ { unimplemented!() }

  /// Checks if all characters in this string are within the ASCII range.
  pub fn is_ascii(&self) -> bool { unimplemented!() }

  /// Checks whether the OsStr is empty.
  pub fn is_empty(&self) -> bool { unimplemented!() }

  /// Use `std::ffi::os_str::OsString::le(&self, other: &OsString)` to obtain `bool`.
  pub fn le(&self, other: &OsString) -> bool { unimplemented!() }

  /// Consumes and leaks the OsString, returning a mutable reference to the contents, &'a mut OsStr.
  pub fn leak(self) -> &'a mut OsStr { unimplemented!() }

  /// Returns the length of this OsStr.
  pub fn len(&self) -> usize { unimplemented!() }

  /// Use `std::ffi::os_str::OsString::lt(&self, other: &OsString)` to obtain `bool`.
  pub fn lt(&self, other: &OsString) -> bool { unimplemented!() }

  /// Converts this string to its ASCII lower case equivalent in-place.
  pub fn make_ascii_lowercase(&mut self) -> () { unimplemented!() }

  /// Converts this string to its ASCII upper case equivalent in-place.
  pub fn make_ascii_uppercase(&mut self) -> () { unimplemented!() }

  /// Use `std::ffi::os_str::OsString::max(self, other: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn max(self, other: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::ffi::os_str::OsString::min(self, other: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn min(self, other: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::ffi::os_str::OsString::ne(&self, other: &Rhs)` to obtain `bool`.
  pub fn ne(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Constructs a new empty OsString.
  pub fn new() -> OsString { unimplemented!() }

  /// Use `std::ffi::os_str::OsString::partial_cmp(&self, other: &OsString)` to obtain `Option<Ordering>`.
  pub fn partial_cmp(&self, other: &OsString) -> Option<Ordering> { unimplemented!() }

  /// Extends the string with the given &OsStr slice.
  pub fn push(&mut self, s: T) -> () { unimplemented!() }

  /// Reserves capacity for at least additional more capacity to be inserted in the given OsString. Does nothing if the capacity is already sufficient.
  pub fn reserve(&mut self, additional: usize) -> () { unimplemented!() }

  /// Reserves the minimum capacity for at least additional more capacity to be inserted in the given OsString. Does nothing if the capacity is already sufficient.
  pub fn reserve_exact(&mut self, additional: usize) -> () { unimplemented!() }

  /// Shrinks the capacity of the OsString with a lower bound.
  pub fn shrink_to(&mut self, min_capacity: usize) -> () { unimplemented!() }

  /// Shrinks the capacity of the OsString to match its length.
  pub fn shrink_to_fit(&mut self) -> () { unimplemented!() }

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

  /// Use `std::ffi::os_str::OsString::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Yields a &str slice if the OsStr is valid Unicode.
  pub fn to_str(&self) -> Option<&str> { unimplemented!() }

  /// Converts an OsStr to a Cow<str>.
  pub fn to_string_lossy(&self) -> Cow<'_, str> { unimplemented!() }

  /// Truncate the OsString to the specified length.
  pub fn truncate(&mut self, len: usize) -> () { unimplemented!() }

  /// Use `std::ffi::os_str::OsString::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::ffi::os_str::OsString::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Tries to reserve capacity for at least additional more length units in the given OsString. The string may reserve more space to speculatively avoid frequent reallocations. After calling try_reserve, capacity will be greater than or equal to self.len() + additional if it returns Ok(()). Does nothing if capacity is already sufficient. This method preserves the contents even if an error occurs.
  pub fn try_reserve(&mut self, additional: usize) -> Result<(), TryReserveError> { unimplemented!() }

  /// Tries to reserve the minimum capacity for at least additional more length units in the given OsString. After calling try_reserve_exact, capacity will be greater than or equal to self.len() + additional if it returns Ok(()). Does nothing if the capacity is already sufficient.
  pub fn try_reserve_exact( &mut self, additional: usize, ) -> Result<(), TryReserveError> { unimplemented!() }

  /// Use `std::ffi::os_str::OsString::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

  /// Creates a new OsString with at least the given capacity.
  pub fn with_capacity(capacity: usize) -> OsString { unimplemented!() }

  /// Use `std::ffi::os_str::OsString::write_char(&mut self, c: char)` to obtain `Result<(), Error>`.
  pub fn write_char(&mut self, c: char) -> Result<(), Error> { unimplemented!() }

  /// Use `std::ffi::os_str::OsString::write_fmt(&mut self, args: Arguments<'_>)` to obtain `Result<(), Error>`.
  pub fn write_fmt(&mut self, args: Arguments<'_>) -> Result<(), Error> { unimplemented!() }

  /// Use `std::ffi::os_str::OsString::write_str(&mut self, s: &str)` to obtain `Result`.
  pub fn write_str(&mut self, s: &str) -> Result { unimplemented!() }

}
