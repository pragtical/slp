use std::string::String;

/// A UTF-8–encoded, growable string.
impl String {

  /// Use `std::string::String::add(self, other: &str)` to obtain `String`.
  pub fn add(self, other: &str) -> String { unimplemented!() }

  /// Use `std::string::String::add_assign(&mut self, other: &str)` to obtain `()`.
  pub fn add_assign(&mut self, other: &str) -> () { unimplemented!() }

  /// If this string slice is_ascii, returns it as a slice of ASCII characters, otherwise returns None.
  pub fn as_ascii(&self) -> Option<&[AsciiChar]> { unimplemented!() }

  /// Converts this string slice into a slice of ASCII characters, without checking whether they are valid.
  pub fn as_ascii_unchecked(&self) -> &[AsciiChar] { unimplemented!() }

  /// Returns a byte slice of this String’s contents.
  pub fn as_bytes(&self) -> &[u8] ⓘ { unimplemented!() }

  /// Converts a mutable string slice to a mutable byte slice.
  pub fn as_bytes_mut(&mut self) -> &mut [u8] ⓘ { unimplemented!() }

  /// Use `std::string::String::as_mut(&mut self)` to obtain `&mut str`.
  pub fn as_mut(&mut self) -> &mut str { unimplemented!() }

  /// Converts a mutable string slice to a raw pointer.
  pub fn as_mut_ptr(&mut self) -> *mut u8 { unimplemented!() }

  /// Converts a String into a mutable string slice.
  pub fn as_mut_str(&mut self) -> &mut str { unimplemented!() }

  /// Returns a mutable reference to the contents of this String.
  pub fn as_mut_vec(&mut self) -> &mut Vec<u8> ⓘ { unimplemented!() }

  /// Converts a string slice to a raw pointer.
  pub fn as_ptr(&self) -> *const u8 { unimplemented!() }

  /// Use `std::string::String::as_ref(&self)` to obtain `&OsStr`.
  pub fn as_ref(&self) -> &OsStr { unimplemented!() }

  /// Extracts a string slice containing the entire String.
  pub fn as_str(&self) -> &str { unimplemented!() }

  /// Use `std::string::String::as_utf8_pattern(&self)` to obtain `Option<Utf8Pattern<'_>>`.
  pub fn as_utf8_pattern(&self) -> Option<Utf8Pattern<'_>> { unimplemented!() }

  /// Use `std::string::String::borrow(&self)` to obtain `&str`.
  pub fn borrow(&self) -> &str { unimplemented!() }

  /// Use `std::string::String::borrow_mut(&mut self)` to obtain `&mut str`.
  pub fn borrow_mut(&mut self) -> &mut str { unimplemented!() }

  /// Returns an iterator over the bytes of a string slice.
  pub fn bytes(&self) -> Bytes<'_> ⓘ { unimplemented!() }

  /// Returns this String’s capacity, in bytes.
  pub fn capacity(&self) -> usize { unimplemented!() }

  /// Finds the closest x not below index where is_char_boundary(x) is true.
  pub fn ceil_char_boundary(&self, index: usize) -> usize { unimplemented!() }

  /// Returns an iterator over the chars of a string slice, and their positions.
  pub fn char_indices(&self) -> CharIndices<'_> ⓘ { unimplemented!() }

  /// Returns an iterator over the chars of a string slice.
  pub fn chars(&self) -> Chars<'_> ⓘ { unimplemented!() }

  /// Use `std::string::String::clamp(self, min: Self, max: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn clamp(self, min: Self, max: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::string::String::clamp_to(self, range: R)` to obtain `Selfwhere Self: Sized, R: ClampBounds<Self>,`.
  pub fn clamp_to(self, range: R) -> Selfwhere Self: Sized, R: ClampBounds<Self>, { unimplemented!() }

  /// Truncates this String, removing all contents.
  pub fn clear(&mut self) -> () { unimplemented!() }

  /// Use `std::string::String::clone(&self)` to obtain `String`.
  pub fn clone(&self) -> String { unimplemented!() }

  /// Clones the contents of source into self.
  pub fn clone_from(&mut self, source: &String) -> () { unimplemented!() }

  /// Use `std::string::String::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `std::string::String::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Use `std::string::String::cmp(&self, other: &String)` to obtain `Ordering`.
  pub fn cmp(&self, other: &String) -> Ordering { unimplemented!() }

  /// Returns true if the given pattern matches a sub-slice of this string slice.
  pub fn contains(&self, pat: P) -> boolwhere P: Pattern, { unimplemented!() }

  /// Copies the string from src into self, using a memcpy.
  pub fn copy_from_str(&mut self, src: &str) -> () { unimplemented!() }

  /// Creates an empty String.
  pub fn default() -> String { unimplemented!() }

  /// Use `std::string::String::deref(&self)` to obtain `&str`.
  pub fn deref(&self) -> &str { unimplemented!() }

  /// Use `std::string::String::deref_mut(&mut self)` to obtain `&mut str`.
  pub fn deref_mut(&mut self) -> &mut str { unimplemented!() }

  /// Removes the specified range from the string in bulk, returning all removed characters as an iterator.
  pub fn drain(&mut self, range: R) -> Drain<'_> ⓘwhere R: RangeBounds<usize>, { unimplemented!() }

  /// Returns an iterator of u16 over the string encoded as native endian UTF-16 (without byte-order mark).
  pub fn encode_utf16(&self) -> EncodeUtf16<'_> ⓘ { unimplemented!() }

  /// Returns true if the given pattern matches a suffix of this string slice.
  pub fn ends_with(&self, pat: P) -> boolwhere P: Pattern, <P as Pattern>::Searcher<'a>: for<'a> ReverseSearcher<'a>, { unimplemented!() }

  /// Use `std::string::String::eq(&self, other: &String)` to obtain `bool`.
  pub fn eq(&self, other: &String) -> bool { unimplemented!() }

  /// Checks that two strings are an ASCII case-insensitive match.
  pub fn eq_ignore_ascii_case(&self, other: &str) -> bool { unimplemented!() }

  /// Checks that two strings are a caseless match, according to Definition 144 in Chapter 3 of the Unicode Standard.
  pub fn eq_ignore_case_unnormalized(&self, other: &str) -> bool { unimplemented!() }

  /// Returns an iterator that escapes each char in self with char::escape_debug.
  pub fn escape_debug(&self) -> EscapeDebug<'_> ⓘ { unimplemented!() }

  /// Returns an iterator that escapes each char in self with char::escape_default.
  pub fn escape_default(&self) -> EscapeDefault<'_> ⓘ { unimplemented!() }

  /// Returns an iterator that escapes each char in self with char::escape_unicode.
  pub fn escape_unicode(&self) -> EscapeUnicode<'_> ⓘ { unimplemented!() }

  /// Use `std::string::String::extend(&mut self, iter: I)` to obtain `()`.
  pub fn extend(&mut self, iter: I) -> () { unimplemented!() }

  /// Copies elements from src range to the end of the string.
  pub fn extend_from_within(&mut self, src: R) -> () { unimplemented!() }

  /// Use `std::string::String::extend_one(&mut self, c: &'a AsciiChar)` to obtain `()`.
  pub fn extend_one(&mut self, c: &'a AsciiChar) -> () { unimplemented!() }

  /// Use `std::string::String::extend_reserve(&mut self, additional: usize)` to obtain `()`.
  pub fn extend_reserve(&mut self, additional: usize) -> () { unimplemented!() }

  /// Returns the byte index of the first character of this string slice that matches the pattern.
  pub fn find(&self, pat: P) -> Option<usize>where P: Pattern, { unimplemented!() }

  /// Finds the closest x not exceeding index where is_char_boundary(x) is true.
  pub fn floor_char_boundary(&self, index: usize) -> usize { unimplemented!() }

  /// Use `std::string::String::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Converts a String reference into a Borrowed variant. No heap allocation is performed, and the string is not copied.
  pub fn from(s: &'a String) -> Cow<'a, str> { unimplemented!() }

  /// Use `std::string::String::from_iter(iter: I)` to obtain `Stringwhere I: IntoIterator<Item = &'a AsciiChar>,`.
  pub fn from_iter(iter: I) -> Stringwhere I: IntoIterator<Item = &'a AsciiChar>, { unimplemented!() }

  /// Creates a new String from a pointer, a length and a capacity.
  pub fn from_raw_parts( buf: *mut u8, length: usize, capacity: usize, ) -> String { unimplemented!() }

  /// Use `std::string::String::from_str(s: &str)` to obtain `Result<String, !>`.
  pub fn from_str(s: &str) -> Result<String, !> { unimplemented!() }

  /// Decode a native endian UTF-16–encoded vector v into a String, returning Err if v contains any invalid data.
  pub fn from_utf16(v: &[u16]) -> Result<String, FromUtf16Error> { unimplemented!() }

  /// Decode a native endian UTF-16–encoded slice v into a String, replacing invalid data with the replacement character (U+FFFD).
  pub fn from_utf16_lossy(v: &[u16]) -> String { unimplemented!() }

  /// Decode a UTF-16BE–encoded vector v into a String, returning Err if v contains any invalid data.
  pub fn from_utf16be(v: &[u8]) -> Result<String, FromUtf16Error> { unimplemented!() }

  /// Decode a UTF-16BE–encoded slice v into a String, replacing invalid data with the replacement character (U+FFFD).
  pub fn from_utf16be_lossy(v: &[u8]) -> String { unimplemented!() }

  /// Decode a UTF-16LE–encoded vector v into a String, returning Err if v contains any invalid data.
  pub fn from_utf16le(v: &[u8]) -> Result<String, FromUtf16Error> { unimplemented!() }

  /// Decode a UTF-16LE–encoded slice v into a String, replacing invalid data with the replacement character (U+FFFD).
  pub fn from_utf16le_lossy(v: &[u8]) -> String { unimplemented!() }

  /// Converts a vector of bytes to a String.
  pub fn from_utf8(vec: Vec<u8>) -> Result<String, FromUtf8Error> { unimplemented!() }

  /// Converts a slice of bytes to a string, including invalid characters.
  pub fn from_utf8_lossy(v: &[u8]) -> Cow<'_, str> { unimplemented!() }

  /// Converts a Vec<u8> to a String, substituting invalid UTF-8 sequences with replacement characters.
  pub fn from_utf8_lossy_owned(v: Vec<u8>) -> String { unimplemented!() }

  /// Converts a vector of bytes to a String without checking that the string contains valid UTF-8.
  pub fn from_utf8_unchecked(bytes: Vec<u8>) -> String { unimplemented!() }

  /// Use `std::string::String::ge(&self, other: &Rhs)` to obtain `bool`.
  pub fn ge(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Returns a subslice of str.
  pub fn get(&self, i: I) -> Option<&<I as SliceIndex<str>>::Output>where I: SliceIndex<str>, { unimplemented!() }

  /// Returns a mutable subslice of str.
  pub fn get_mut( &mut self, i: I, ) -> Option<&mut <I as SliceIndex<str>>::Output>where I: SliceIndex<str>, { unimplemented!() }

  /// Returns an unchecked subslice of str.
  pub fn get_unchecked(&self, i: I) -> &<I as SliceIndex<str>>::Outputwhere I: SliceIndex<str>, { unimplemented!() }

  /// Returns a mutable, unchecked subslice of str.
  pub fn get_unchecked_mut( &mut self, i: I, ) -> &mut <I as SliceIndex<str>>::Outputwhere I: SliceIndex<str>, { unimplemented!() }

  /// Use `std::string::String::gt(&self, other: &Rhs)` to obtain `bool`.
  pub fn gt(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::string::String::hash(&self, hasher: &mut H)` to obtain `()`.
  pub fn hash(&self, hasher: &mut H) -> () { unimplemented!() }

  /// Use `std::string::String::hash_slice(data: &[Self], state: &mut H)` to obtain `()`.
  pub fn hash_slice(data: &[Self], state: &mut H) -> () { unimplemented!() }

  /// Use `std::string::String::index(&self, index: I)` to obtain `&<I as SliceIndex<str>>::Output`.
  pub fn index(&self, index: I) -> &<I as SliceIndex<str>>::Output { unimplemented!() }

  /// Use `std::string::String::index_mut(&mut self, index: I)` to obtain `&mut <I as SliceIndex<str>>::Output`.
  pub fn index_mut(&mut self, index: I) -> &mut <I as SliceIndex<str>>::Output { unimplemented!() }

  /// Inserts a character into this String at byte position idx.
  pub fn insert(&mut self, idx: usize, ch: char) -> () { unimplemented!() }

  /// Inserts a string slice into this String at byte position idx.
  pub fn insert_str(&mut self, idx: usize, string: &str) -> () { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Converts this String into a Box<str>.
  pub fn into_boxed_str(self) -> Box<str> { unimplemented!() }

  /// Converts a String into a byte vector.
  pub fn into_bytes(self) -> Vec<u8> ⓘ { unimplemented!() }

  /// Converts a String into an iterator over the chars of the string.
  pub fn into_chars(self) -> IntoChars ⓘ { unimplemented!() }

  /// Decomposes a String into its raw components: (pointer, length, capacity).
  pub fn into_raw_parts(self) -> (*mut u8, usize, usize) { unimplemented!() }

  /// Use `std::string::String::into_searcher(self, haystack: &str)` to obtain `<&'b str as Pattern>::Searcher<'_>`.
  pub fn into_searcher(self, haystack: &str) -> <&'b str as Pattern>::Searcher<'_> { unimplemented!() }

  /// Checks if all characters in this string are within the ASCII range.
  pub fn is_ascii(&self) -> bool { unimplemented!() }

  /// Checks that index-th byte is the first byte in a UTF-8 code point sequence or the end of the string.
  pub fn is_char_boundary(&self, index: usize) -> bool { unimplemented!() }

  /// Use `std::string::String::is_contained_in(self, haystack: &str)` to obtain `bool`.
  pub fn is_contained_in(self, haystack: &str) -> bool { unimplemented!() }

  /// Returns true if this String has a length of zero, and false otherwise.
  pub fn is_empty(&self) -> bool { unimplemented!() }

  /// Use `std::string::String::is_prefix_of(self, haystack: &str)` to obtain `bool`.
  pub fn is_prefix_of(self, haystack: &str) -> bool { unimplemented!() }

  /// Use `std::string::String::is_suffix_of(self, haystack: &'a str)` to obtain `boolwhere <&'b String as Pattern>::Searcher<'a>: ReverseSearcher<'a>,`.
  pub fn is_suffix_of(self, haystack: &'a str) -> boolwhere <&'b String as Pattern>::Searcher<'a>: ReverseSearcher<'a>, { unimplemented!() }

  /// Use `std::string::String::le(&self, other: &Rhs)` to obtain `bool`.
  pub fn le(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Consumes and leaks the String, returning a mutable reference to the contents, &'a mut str.
  pub fn leak(self) -> &'a mut str { unimplemented!() }

  /// Returns the length of this String, in bytes, not chars or graphemes. In other words, it might not be what a human considers the length of the string.
  pub fn len(&self) -> usize { unimplemented!() }

  /// Returns an iterator over the lines of a string, as string slices.
  pub fn lines(&self) -> Lines<'_> ⓘ { unimplemented!() }

  /// Returns an iterator over the lines of a string.
  pub fn lines_any(&self) -> LinesAny<'_> ⓘ { unimplemented!() }

  /// Use `std::string::String::lt(&self, other: &Rhs)` to obtain `bool`.
  pub fn lt(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Converts this string to its ASCII lower case equivalent in-place.
  pub fn make_ascii_lowercase(&mut self) -> () { unimplemented!() }

  /// Converts this string to its ASCII upper case equivalent in-place.
  pub fn make_ascii_uppercase(&mut self) -> () { unimplemented!() }

  /// Returns an iterator over the disjoint matches of a pattern within this string slice as well as the index that the match starts at.
  pub fn match_indices(&self, pat: P) -> MatchIndices<'_, P> ⓘwhere P: Pattern, { unimplemented!() }

  /// Returns an iterator over the disjoint matches of a pattern within the given string slice.
  pub fn matches(&self, pat: P) -> Matches<'_, P> ⓘwhere P: Pattern, { unimplemented!() }

  /// Use `std::string::String::max(self, other: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn max(self, other: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::string::String::min(self, other: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn min(self, other: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::string::String::ne(&self, other: &Rhs)` to obtain `bool`.
  pub fn ne(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Creates a new empty String.
  pub fn new() -> String { unimplemented!() }

  /// Parses this string slice into another type.
  pub fn parse(&self) -> Result<F, <F as FromStr>::Err>where F: FromStr, { unimplemented!() }

  /// Use `std::string::String::partial_cmp(&self, other: &String)` to obtain `Option<Ordering>`.
  pub fn partial_cmp(&self, other: &String) -> Option<Ordering> { unimplemented!() }

  /// Removes the last character from the string buffer and returns it.
  pub fn pop(&mut self) -> Option<char> { unimplemented!() }

  /// Appends the given char to the end of this String.
  pub fn push(&mut self, ch: char) -> () { unimplemented!() }

  /// Appends a given string slice onto the end of this String.
  pub fn push_str(&mut self, string: &str) -> () { unimplemented!() }

  /// Removes a char from this String at byte position idx and returns it.
  pub fn remove(&mut self, idx: usize) -> char { unimplemented!() }

  /// Remove all matches of pattern pat in the String.
  pub fn remove_matches(&mut self, pat: P) -> () { unimplemented!() }

  /// Creates a new String by repeating a string n times.
  pub fn repeat(&self, n: usize) -> String { unimplemented!() }

  /// Replaces all matches of a pattern with another string.
  pub fn replace(&self, from: P, to: &str) -> Stringwhere P: Pattern, { unimplemented!() }

  /// Replaces the leftmost occurrence of a pattern with another string, in-place.
  pub fn replace_first(&mut self, from: P, to: &str) -> () { unimplemented!() }

  /// Replaces the rightmost occurrence of a pattern with another string, in-place.
  pub fn replace_last(&mut self, from: P, to: &str) -> () { unimplemented!() }

  /// Removes the specified range in the string, and replaces it with the given string. The given string doesn’t need to be the same length as the range.
  pub fn replace_range(&mut self, range: R, replace_with: &str) -> () { unimplemented!() }

  /// Replaces first N matches of a pattern with another string.
  pub fn replacen(&self, pat: P, to: &str, count: usize) -> Stringwhere P: Pattern, { unimplemented!() }

  /// Reserves capacity for at least additional bytes more than the current length. The allocator may reserve more space to speculatively avoid frequent allocations. After calling reserve, capacity will be greater than or equal to self.len() + additional. Does nothing if capacity is already sufficient.
  pub fn reserve(&mut self, additional: usize) -> () { unimplemented!() }

  /// Reserves the minimum capacity for at least additional bytes more than the current length. Unlike reserve, this will not deliberately over-allocate to speculatively avoid frequent allocations. After calling reserve_exact, capacity will be greater than or equal to self.len() + additional. Does nothing if the capacity is already sufficient.
  pub fn reserve_exact(&mut self, additional: usize) -> () { unimplemented!() }

  /// Retains only the characters specified by the predicate.
  pub fn retain(&mut self, f: F) -> () { unimplemented!() }

  /// Returns the byte index for the first character of the last match of the pattern in this string slice.
  pub fn rfind(&self, pat: P) -> Option<usize>where P: Pattern, <P as Pattern>::Searcher<'a>: for<'a> ReverseSearcher<'a>, { unimplemented!() }

  /// Returns an iterator over the disjoint matches of a pattern within self, yielded in reverse order along with the index of the match.
  pub fn rmatch_indices(&self, pat: P) -> RMatchIndices<'_, P> ⓘwhere P: Pattern, <P as Pattern>::Searcher<'a>: for<'a> ReverseSearcher<'a>, { unimplemented!() }

  /// Returns an iterator over the disjoint matches of a pattern within this string slice, yielded in reverse order.
  pub fn rmatches(&self, pat: P) -> RMatches<'_, P> ⓘwhere P: Pattern, <P as Pattern>::Searcher<'a>: for<'a> ReverseSearcher<'a>, { unimplemented!() }

  /// Returns an iterator over substrings of the given string slice, separated by characters matched by a pattern and yielded in reverse order.
  pub fn rsplit(&self, pat: P) -> RSplit<'_, P> ⓘwhere P: Pattern, <P as Pattern>::Searcher<'a>: for<'a> ReverseSearcher<'a>, { unimplemented!() }

  /// Splits the string on the last occurrence of the specified delimiter and returns prefix before delimiter and suffix after delimiter.
  pub fn rsplit_once(&self, delimiter: P) -> Option<(&str, &str)>where P: Pattern, <P as Pattern>::Searcher<'a>: for<'a> ReverseSearcher<'a>, { unimplemented!() }

  /// Returns an iterator over substrings of self, separated by characters matched by a pattern and yielded in reverse order.
  pub fn rsplit_terminator(&self, pat: P) -> RSplitTerminator<'_, P> ⓘwhere P: Pattern, <P as Pattern>::Searcher<'a>: for<'a> ReverseSearcher<'a>, { unimplemented!() }

  /// Returns an iterator over substrings of this string slice, separated by a pattern, starting from the end of the string, restricted to returning at most n items.
  pub fn rsplitn(&self, n: usize, pat: P) -> RSplitN<'_, P> ⓘwhere P: Pattern, <P as Pattern>::Searcher<'a>: for<'a> ReverseSearcher<'a>, { unimplemented!() }

  /// Shrinks the capacity of this String with a lower bound.
  pub fn shrink_to(&mut self, min_capacity: usize) -> () { unimplemented!() }

  /// Shrinks the capacity of this String to match its length.
  pub fn shrink_to_fit(&mut self) -> () { unimplemented!() }

  /// Creates a string slice from another string slice, bypassing safety checks.
  pub fn slice_mut_unchecked( &mut self, begin: usize, end: usize, ) -> &mut str { unimplemented!() }

  /// Creates a string slice from another string slice, bypassing safety checks.
  pub fn slice_unchecked(&self, begin: usize, end: usize) -> &str { unimplemented!() }

  /// Returns an iterator over substrings of this string slice, separated by characters matched by a pattern.
  pub fn split(&self, pat: P) -> Split<'_, P> ⓘwhere P: Pattern, { unimplemented!() }

  /// Splits a string slice by ASCII whitespace.
  pub fn split_ascii_whitespace(&self) -> SplitAsciiWhitespace<'_> ⓘ { unimplemented!() }

  /// Divides one string slice into two at a byte offset.
  pub fn split_at(&self, mid: usize) -> (&str, &str) { unimplemented!() }

  /// Divides one string slice into two at a byte offset.
  pub fn split_at_checked(&self, mid: usize) -> Option<(&str, &str)> { unimplemented!() }

  /// Divides one mutable string slice into two at a byte offset.
  pub fn split_at_mut(&mut self, mid: usize) -> (&mut str, &mut str) { unimplemented!() }

  /// Divides one mutable string slice into two at a byte offset.
  pub fn split_at_mut_checked( &mut self, mid: usize, ) -> Option<(&mut str, &mut str)> { unimplemented!() }

  /// Returns an iterator over substrings of this string slice, separated by characters matched by a pattern.
  pub fn split_inclusive(&self, pat: P) -> SplitInclusive<'_, P> ⓘwhere P: Pattern, { unimplemented!() }

  /// Splits the string into two at the given byte index.
  pub fn split_off(&mut self, at: usize) -> String { unimplemented!() }

  /// Splits the string on the first occurrence of the specified delimiter and returns prefix before delimiter and suffix after delimiter.
  pub fn split_once(&self, delimiter: P) -> Option<(&str, &str)>where P: Pattern, { unimplemented!() }

  /// Returns an iterator over substrings of the given string slice, separated by characters matched by a pattern.
  pub fn split_terminator(&self, pat: P) -> SplitTerminator<'_, P> ⓘwhere P: Pattern, { unimplemented!() }

  /// Splits a string slice by whitespace.
  pub fn split_whitespace(&self) -> SplitWhitespace<'_> ⓘ { unimplemented!() }

  /// Returns an iterator over substrings of the given string slice, separated by a pattern, restricted to returning at most n items.
  pub fn splitn(&self, n: usize, pat: P) -> SplitN<'_, P> ⓘwhere P: Pattern, { unimplemented!() }

  /// Returns true if the given pattern matches a prefix of this string slice.
  pub fn starts_with(&self, pat: P) -> boolwhere P: Pattern, { unimplemented!() }

  /// Returns a string slice with the prefix and suffix removed.
  pub fn strip_circumfix(&self, prefix: P, suffix: S) -> Option<&str>where P: Pattern, S: Pattern, <S as Pattern>::Searcher<'a>: for<'a> ReverseSearcher<'a>, { unimplemented!() }

  /// Returns a string slice with the prefix removed.
  pub fn strip_prefix(&self, prefix: P) -> Option<&str>where P: Pattern, { unimplemented!() }

  /// Use `std::string::String::strip_prefix_of(self, haystack: &str)` to obtain `Option<&str>`.
  pub fn strip_prefix_of(self, haystack: &str) -> Option<&str> { unimplemented!() }

  /// Returns a string slice with the suffix removed.
  pub fn strip_suffix(&self, suffix: P) -> Option<&str>where P: Pattern, <P as Pattern>::Searcher<'a>: for<'a> ReverseSearcher<'a>, { unimplemented!() }

  /// Use `std::string::String::strip_suffix_of(self, haystack: &'a str)` to obtain `Option<&'a str>where <&'b String as Pattern>::Searcher<'a>: ReverseSearcher<'a>,`.
  pub fn strip_suffix_of(self, haystack: &'a str) -> Option<&'a str>where <&'b String as Pattern>::Searcher<'a>: ReverseSearcher<'a>, { unimplemented!() }

  /// Returns the range that a substring points to.
  pub fn substr_range(&self, substr: &str) -> Option<Range<usize>> { unimplemented!() }

  /// Returns a copy of this string where each character is mapped to its ASCII lower case equivalent.
  pub fn to_ascii_lowercase(&self) -> String { unimplemented!() }

  /// Returns a copy of this string where each character is mapped to its ASCII upper case equivalent.
  pub fn to_ascii_uppercase(&self) -> String { unimplemented!() }

  /// Returns the case-folded equivalent of this string slice, as a new String.
  pub fn to_casefold_unnormalized(&self) -> String { unimplemented!() }

  /// Returns the lowercase equivalent of this string slice, as a new String.
  pub fn to_lowercase(&self) -> String { unimplemented!() }

  /// Use `std::string::String::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Use `std::string::String::to_socket_addrs(&self)` to obtain `Result<IntoIter<SocketAddr>>`.
  pub fn to_socket_addrs(&self) -> Result<IntoIter<SocketAddr>> { unimplemented!() }

  /// Use `std::string::String::to_string(&self)` to obtain `String`.
  pub fn to_string(&self) -> String { unimplemented!() }

  /// Returns the uppercase equivalent of this string slice, as a new String.
  pub fn to_uppercase(&self) -> String { unimplemented!() }

  /// Returns a string slice with leading and trailing whitespace removed.
  pub fn trim(&self) -> &str { unimplemented!() }

  /// Returns a string slice with leading and trailing ASCII whitespace removed.
  pub fn trim_ascii(&self) -> &str { unimplemented!() }

  /// Returns a string slice with trailing ASCII whitespace removed.
  pub fn trim_ascii_end(&self) -> &str { unimplemented!() }

  /// Returns a string slice with leading ASCII whitespace removed.
  pub fn trim_ascii_start(&self) -> &str { unimplemented!() }

  /// Returns a string slice with trailing whitespace removed.
  pub fn trim_end(&self) -> &str { unimplemented!() }

  /// Returns a string slice with all suffixes that match a pattern repeatedly removed.
  pub fn trim_end_matches(&self, pat: P) -> &strwhere P: Pattern, <P as Pattern>::Searcher<'a>: for<'a> ReverseSearcher<'a>, { unimplemented!() }

  /// Returns a string slice with leading whitespace removed.
  pub fn trim_left(&self) -> &str { unimplemented!() }

  /// Returns a string slice with all prefixes that match a pattern repeatedly removed.
  pub fn trim_left_matches(&self, pat: P) -> &strwhere P: Pattern, { unimplemented!() }

  /// Returns a string slice with all prefixes and suffixes that match a pattern repeatedly removed.
  pub fn trim_matches(&self, pat: P) -> &strwhere P: Pattern, <P as Pattern>::Searcher<'a>: for<'a> DoubleEndedSearcher<'a>, { unimplemented!() }

  /// Returns a string slice with the optional prefix removed.
  pub fn trim_prefix(&self, prefix: P) -> &strwhere P: Pattern, { unimplemented!() }

  /// Returns a string slice with trailing whitespace removed.
  pub fn trim_right(&self) -> &str { unimplemented!() }

  /// Returns a string slice with all suffixes that match a pattern repeatedly removed.
  pub fn trim_right_matches(&self, pat: P) -> &strwhere P: Pattern, <P as Pattern>::Searcher<'a>: for<'a> ReverseSearcher<'a>, { unimplemented!() }

  /// Returns a string slice with leading whitespace removed.
  pub fn trim_start(&self) -> &str { unimplemented!() }

  /// Returns a string slice with all prefixes that match a pattern repeatedly removed.
  pub fn trim_start_matches(&self, pat: P) -> &strwhere P: Pattern, { unimplemented!() }

  /// Returns a string slice with the optional suffix removed.
  pub fn trim_suffix(&self, suffix: P) -> &strwhere P: Pattern, <P as Pattern>::Searcher<'a>: for<'a> ReverseSearcher<'a>, { unimplemented!() }

  /// Shortens this String to the specified length.
  pub fn truncate(&mut self, new_len: usize) -> () { unimplemented!() }

  /// Use `std::string::String::try_from( s: &'a ByteStr, )` to obtain `Result<String, <String as TryFrom<&'a ByteStr>>::Error>`.
  pub fn try_from( s: &'a ByteStr, ) -> Result<String, <String as TryFrom<&'a ByteStr>>::Error> { unimplemented!() }

  /// Use `std::string::String::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Tries to reserve capacity for at least additional bytes more than the current length. The allocator may reserve more space to speculatively avoid frequent allocations. After calling try_reserve, capacity will be greater than or equal to self.len() + additional if it returns Ok(()). Does nothing if capacity is already sufficient. This method preserves the contents even if an error occurs.
  pub fn try_reserve(&mut self, additional: usize) -> Result<(), TryReserveError> { unimplemented!() }

  /// Tries to reserve the minimum capacity for at least additional bytes more than the current length. Unlike try_reserve, this will not deliberately over-allocate to speculatively avoid frequent allocations. After calling try_reserve_exact, capacity will be greater than or equal to self.len() + additional if it returns Ok(()). Does nothing if the capacity is already sufficient.
  pub fn try_reserve_exact( &mut self, additional: usize, ) -> Result<(), TryReserveError> { unimplemented!() }

  /// Creates a new empty String with at least the specified capacity.
  pub fn try_with_capacity(capacity: usize) -> Result<String, TryReserveError> { unimplemented!() }

  /// Use `std::string::String::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

  /// Creates a new empty String with at least the specified capacity.
  pub fn with_capacity(capacity: usize) -> String { unimplemented!() }

  /// Returns the titlecase equivalent of this string slice, which is assumed to represent a single word, as a new String.
  pub fn word_to_titlecase(&self) -> String { unimplemented!() }

  /// Use `std::string::String::write_char(&mut self, c: char)` to obtain `Result<(), Error>`.
  pub fn write_char(&mut self, c: char) -> Result<(), Error> { unimplemented!() }

  /// Use `std::string::String::write_fmt(&mut self, args: Arguments<'_>)` to obtain `Result<(), Error>`.
  pub fn write_fmt(&mut self, args: Arguments<'_>) -> Result<(), Error> { unimplemented!() }

  /// Use `std::string::String::write_str(&mut self, s: &str)` to obtain `Result<(), Error>`.
  pub fn write_str(&mut self, s: &str) -> Result<(), Error> { unimplemented!() }

}
