/// Owned, growable UTF-8 text. Borrow as `&str` to pass it without copying.
impl String {

  /// Creates a new empty `String`.
  pub fn new() -> String { unimplemented!() }

  /// Creates a new empty `String` with at least the specified capacity.
  pub fn with_capacity(capacity: usize) -> String { unimplemented!() }

  /// Converts a vector of bytes to a `String`.
  pub fn from_utf8(vec: Vec<u8>) -> Result<String, FromUtf8Error> { unimplemented!() }

  /// Converts a slice of bytes to a string, including invalid characters.
  pub fn from_utf8_lossy(v: &[u8]) -> Cow<'_, str> { unimplemented!() }

  /// Converts a [`Vec<u8>`] to a `String`, substituting invalid UTF-8 sequences with replacement characters.
  pub fn from_utf8_lossy_owned(v: Vec<u8>) -> String { unimplemented!() }

  /// Decode a native endian UTF-16–encoded vector `v` into a `String`, returning [`Err`] if `v` contains any invalid data.
  pub fn from_utf16(v: &[u16]) -> Result<String, FromUtf16Error> { unimplemented!() }

  /// Decode a native endian UTF-16–encoded slice `v` into a `String`, replacing invalid data with [the replacement character (`U+FFFD`)][U+FFFD].
  pub fn from_utf16_lossy(v: &[u16]) -> String { unimplemented!() }

  /// Decode a UTF-16LE–encoded vector `v` into a `String`, returning [`Err`] if `v` contains any invalid data.
  pub fn from_utf16le(v: &[u8]) -> Result<String, FromUtf16Error> { unimplemented!() }

  /// Decode a UTF-16LE–encoded slice `v` into a `String`, replacing invalid data with [the replacement character (`U+FFFD`)][U+FFFD].
  pub fn from_utf16le_lossy(v: &[u8]) -> String { unimplemented!() }

  /// Decode a UTF-16BE–encoded vector `v` into a `String`, returning [`Err`] if `v` contains any invalid data.
  pub fn from_utf16be(v: &[u8]) -> Result<String, FromUtf16Error> { unimplemented!() }

  /// Decode a UTF-16BE–encoded slice `v` into a `String`, replacing invalid data with [the replacement character (`U+FFFD`)][U+FFFD].
  pub fn from_utf16be_lossy(v: &[u8]) -> String { unimplemented!() }

  /// Decomposes a `String` into its raw components: `(pointer, length, capacity)`.
  pub fn into_raw_parts(self) -> (*mut u8, usize, usize) { unimplemented!() }

  /// Converts a `String` into a byte vector.
  pub fn into_bytes(self) -> Vec<u8> { unimplemented!() }

  /// Extracts a string slice containing the entire `String`.
  pub fn as_str(&self) -> &str { unimplemented!() }

  /// Converts a `String` into a mutable string slice.
  pub fn as_mut_str(&mut self) -> &mut str { unimplemented!() }

  /// Appends a given string slice onto the end of this `String`.
  pub fn push_str(&mut self, string: &str) -> () { unimplemented!() }

  /// Copies elements from `src` range to the end of the string.
  pub fn extend_from_within(&mut self, src: R) -> () { unimplemented!() }

  /// Returns this `String`'s capacity, in bytes.
  pub fn capacity(&self) -> usize { unimplemented!() }

  /// Reserves capacity for at least `additional` bytes more than the current length. The allocator may reserve more space to speculatively avoid frequent allocations. After calling `reserve`, capacity will be greater than or equal to `self.len() + additional`. Does nothing if capacity is already sufficient.
  pub fn reserve(&mut self, additional: usize) -> () { unimplemented!() }

  /// Reserves the minimum capacity for at least `additional` bytes more than the current length. Unlike [`reserve`], this will not deliberately over-allocate to speculatively avoid frequent allocations. After calling `reserve_exact`, capacity will be greater than or equal to `self.len() + additional`. Does nothing if the capacity is already sufficient.
  pub fn reserve_exact(&mut self, additional: usize) -> () { unimplemented!() }

  /// Tries to reserve capacity for at least `additional` bytes more than the current length. The allocator may reserve more space to speculatively avoid frequent allocations. After calling `try_reserve`, capacity will be greater than or equal to `self.len() + additional` if it returns `Ok(())`. Does nothing if capacity is already sufficient. This method preserves the contents even if an error occurs.
  pub fn try_reserve(&mut self, additional: usize) -> Result<(), TryReserveError> { unimplemented!() }

  /// Tries to reserve the minimum capacity for at least `additional` bytes more than the current length. Unlike [`try_reserve`], this will not deliberately over-allocate to speculatively avoid frequent allocations. After calling `try_reserve_exact`, capacity will be greater than or equal to `self.len() + additional` if it returns `Ok(())`. Does nothing if the capacity is already sufficient.
  pub fn try_reserve_exact(&mut self, additional: usize) -> Result<(), TryReserveError> { unimplemented!() }

  /// Shrinks the capacity of this `String` to match its length.
  pub fn shrink_to_fit(&mut self) -> () { unimplemented!() }

  /// Shrinks the capacity of this `String` with a lower bound.
  pub fn shrink_to(&mut self, min_capacity: usize) -> () { unimplemented!() }

  /// Appends the given [`char`] to the end of this `String`.
  pub fn push(&mut self, ch: char) -> () { unimplemented!() }

  /// Returns a byte slice of this `String`'s contents.
  pub fn as_bytes(&self) -> &[u8] { unimplemented!() }

  /// Shortens this `String` to the specified length.
  pub fn truncate(&mut self, new_len: usize) -> () { unimplemented!() }

  /// Removes the last character from the string buffer and returns it.
  pub fn pop(&mut self) -> Option<char> { unimplemented!() }

  /// Removes a [`char`] from this `String` at byte position `idx` and returns it.
  pub fn remove(&mut self, idx: usize) -> char { unimplemented!() }

  /// Retains only the characters specified by the predicate.
  pub fn retain(&mut self, mut f: F) -> () { unimplemented!() }

  /// Inserts a character into this `String` at byte position `idx`.
  pub fn insert(&mut self, idx: usize, ch: char) -> () { unimplemented!() }

  /// Inserts a string slice into this `String` at byte position `idx`.
  pub fn insert_str(&mut self, idx: usize, string: &str) -> () { unimplemented!() }

  /// Returns the length of this `String`, in bytes, not [`char`]s or graphemes. In other words, it might not be what a human considers the length of the string.
  pub fn len(&self) -> usize { unimplemented!() }

  /// Returns `true` if this `String` has a length of zero, and `false` otherwise.
  pub fn is_empty(&self) -> bool { unimplemented!() }

  /// Splits the string into two at the given byte index.
  pub fn split_off(&mut self, at: usize) -> String { unimplemented!() }

  /// Truncates this `String`, removing all contents.
  pub fn clear(&mut self) -> () { unimplemented!() }

  /// Removes the specified range from the string in bulk, returning all removed characters as an iterator.
  pub fn drain(&mut self, range: R) -> Drain<'_> { unimplemented!() }

  /// Removes the specified range in the string, and replaces it with the given string. The given string doesn't need to be the same length as the range.
  pub fn replace_range(&mut self, range: R, replace_with: &str) -> () { unimplemented!() }

  /// Converts this `String` into a <code>[Box]<[str]></code>.
  pub fn into_boxed_str(self) -> Box<str> { unimplemented!() }

  /// Consumes and leaks the `String`, returning a mutable reference to the contents, `&'a mut str`.
  pub fn leak(self) -> &'a mut str { unimplemented!() }
}
