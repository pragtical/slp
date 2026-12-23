/// A UTF-8 string slice normally borrowed as `&str`. Byte indices must fall on character
/// boundaries.
impl str {

  /// Returns the length of `self`.
  pub fn len(&self) -> usize { unimplemented!() }

  /// Returns `true` if `self` has a length of zero bytes.
  pub fn is_empty(&self) -> bool { unimplemented!() }

  /// Converts a slice of bytes to a string slice.
  pub fn from_utf8(v: &[u8]) -> Result<&str, Utf8Error> { unimplemented!() }

  /// Converts a mutable slice of bytes to a mutable string slice.
  pub fn from_utf8_mut(v: &mut [u8]) -> Result<&mut str, Utf8Error> { unimplemented!() }

  /// Checks that `index`-th byte is the first byte in a UTF-8 code point sequence or the end of the string.
  pub fn is_char_boundary(&self, index: usize) -> bool { unimplemented!() }

  /// Finds the closest `x` not exceeding `index` where [`is_char_boundary(x)`] is `true`.
  pub fn floor_char_boundary(&self, index: usize) -> usize { unimplemented!() }

  /// Finds the closest `x` not below `index` where [`is_char_boundary(x)`] is `true`.
  pub fn ceil_char_boundary(&self, index: usize) -> usize { unimplemented!() }

  /// Converts a string slice to a byte slice. To convert the byte slice back into a string slice, use the [`from_utf8`] function.
  pub fn as_bytes(&self) -> &[u8] { unimplemented!() }

  /// Converts a string slice to a raw pointer.
  pub fn as_ptr(&self) -> *const u8 { unimplemented!() }

  /// Converts a mutable string slice to a raw pointer.
  pub fn as_mut_ptr(&mut self) -> *mut u8 { unimplemented!() }

  /// Returns a subslice of `str`.
  pub fn get(&self, i: I) -> Option<&I::Output> { unimplemented!() }

  /// Returns a mutable subslice of `str`.
  pub fn get_mut(&mut self, i: I) -> Option<&mut I::Output> { unimplemented!() }

  /// Divides one string slice into two at a byte offset.
  pub fn split_at(&self, mid: usize) -> (&str, &str) { unimplemented!() }

  /// Divides one mutable string slice into two at a byte offset.
  pub fn split_at_mut(&mut self, mid: usize) -> (&mut str, &mut str) { unimplemented!() }

  /// Divides one string slice into two at a byte offset.
  pub fn split_at_checked(&self, mid: usize) -> Option<(&str, &str)> { unimplemented!() }

  /// Divides one mutable string slice into two at a byte offset.
  pub fn split_at_mut_checked(&mut self, mid: usize) -> Option<(&mut str, &mut str)> { unimplemented!() }

  /// Returns an iterator over the [`char`]s of a string slice.
  pub fn chars(&self) -> Chars<'_> { unimplemented!() }

  /// Returns an iterator over the [`char`]s of a string slice, and their positions.
  pub fn char_indices(&self) -> CharIndices<'_> { unimplemented!() }

  /// Returns an iterator over the bytes of a string slice.
  pub fn bytes(&self) -> Bytes<'_> { unimplemented!() }
  /// Yield nonempty words, ignoring leading, repeated and trailing whitespace.
  pub fn split_whitespace(&self) -> SplitWhitespace<'_> { unimplemented!() }
  /// Yield nonempty words, ignoring leading, repeated and trailing whitespace.
  pub fn split_ascii_whitespace(&self) -> SplitAsciiWhitespace<'_> { unimplemented!() }

  /// Returns an iterator over the lines of a string, as string slices.
  pub fn lines(&self) -> Lines<'_> { unimplemented!() }
  /// Iterate over UTF-16 code units. A supplementary character yields a surrogate pair.
  pub fn encode_utf16(&self) -> EncodeUtf16<'_> { unimplemented!() }

  /// Returns `true` if the given pattern matches a sub-slice of this string slice.
  pub fn contains(&self, pat: P) -> bool { unimplemented!() }

  /// Returns `true` if the given pattern matches a prefix of this string slice.
  pub fn starts_with(&self, pat: P) -> bool { unimplemented!() }

  /// Returns `true` if the given pattern matches a suffix of this string slice.
  pub fn ends_with(&self, pat: P) -> bool { unimplemented!() }

  /// Returns the byte index of the first character of this string slice that matches the pattern.
  pub fn find(&self, pat: P) -> Option<usize> { unimplemented!() }

  /// Returns the byte index for the first character of the last match of the pattern in this string slice.
  pub fn rfind(&self, pat: P) -> Option<usize> { unimplemented!() }

  /// Returns an iterator over substrings of this string slice, separated by characters matched by a pattern.
  pub fn split(&self, pat: P) -> Split<'_, P> { unimplemented!() }

  /// Returns an iterator over substrings of this string slice, separated by characters matched by a pattern.
  pub fn split_inclusive(&self, pat: P) -> SplitInclusive<'_, P> { unimplemented!() }

  /// Returns an iterator over substrings of the given string slice, separated by characters matched by a pattern and yielded in reverse order.
  pub fn rsplit(&self, pat: P) -> RSplit<'_, P> { unimplemented!() }

  /// Returns an iterator over substrings of the given string slice, separated by characters matched by a pattern.
  pub fn split_terminator(&self, pat: P) -> SplitTerminator<'_, P> { unimplemented!() }

  /// Returns an iterator over substrings of `self`, separated by characters matched by a pattern and yielded in reverse order.
  pub fn rsplit_terminator(&self, pat: P) -> RSplitTerminator<'_, P> { unimplemented!() }

  /// Returns an iterator over substrings of the given string slice, separated by a pattern, restricted to returning at most `n` items.
  pub fn splitn(&self, n: usize, pat: P) -> SplitN<'_, P> { unimplemented!() }

  /// Returns an iterator over substrings of this string slice, separated by a pattern, starting from the end of the string, restricted to returning at most `n` items.
  pub fn rsplitn(&self, n: usize, pat: P) -> RSplitN<'_, P> { unimplemented!() }

  /// Splits the string on the first occurrence of the specified delimiter and returns prefix before delimiter and suffix after delimiter.
  pub fn split_once(&self, delimiter: P) -> Option<(&'_ str, &'_ str)> { unimplemented!() }

  /// Splits the string on the last occurrence of the specified delimiter and returns prefix before delimiter and suffix after delimiter.
  pub fn rsplit_once(&self, delimiter: P) -> Option<(&'_ str, &'_ str)> { unimplemented!() }

  /// Returns an iterator over the disjoint matches of a pattern within the given string slice.
  pub fn matches(&self, pat: P) -> Matches<'_, P> { unimplemented!() }

  /// Returns an iterator over the disjoint matches of a pattern within this string slice, yielded in reverse order.
  pub fn rmatches(&self, pat: P) -> RMatches<'_, P> { unimplemented!() }

  /// Returns an iterator over the disjoint matches of a pattern within this string slice as well as the index that the match starts at.
  pub fn match_indices(&self, pat: P) -> MatchIndices<'_, P> { unimplemented!() }

  /// Returns an iterator over the disjoint matches of a pattern within `self`, yielded in reverse order along with the index of the match.
  pub fn rmatch_indices(&self, pat: P) -> RMatchIndices<'_, P> { unimplemented!() }
  /// Remove whitespace at the indicated boundaries by borrowing a subslice. The original
  /// bytes are unchanged.
  pub fn trim(&self) -> &str { unimplemented!() }
  /// Remove whitespace at the indicated boundaries by borrowing a subslice. The original
  /// bytes are unchanged.
  pub fn trim_start(&self) -> &str { unimplemented!() }
  /// Remove whitespace at the indicated boundaries by borrowing a subslice. The original
  /// bytes are unchanged.
  pub fn trim_end(&self) -> &str { unimplemented!() }
  /// Remove repeated pattern matches from the requested boundaries and borrow the remaining
  /// slice.
  pub fn trim_matches(&self, pat: P) -> &str { unimplemented!() }
  /// Remove repeated pattern matches from the requested boundaries and borrow the remaining
  /// slice.
  pub fn trim_start_matches(&self, pat: P) -> &str { unimplemented!() }
  /// Borrow the remaining slice when the expected boundary matches. Handle the absent case
  /// with `unwrap_or`.
  pub fn strip_prefix(&self, prefix: P) -> Option<&str> { unimplemented!() }
  /// Borrow the remaining slice when the expected boundary matches. Handle the absent case
  /// with `unwrap_or`.
  pub fn strip_suffix(&self, suffix: P) -> Option<&str> { unimplemented!() }
  /// Borrow the remaining slice when the expected boundary matches. Handle the absent case
  /// with `unwrap_or`.
  pub fn strip_circumfix(&self, prefix: P, suffix: S) -> Option<&str> { unimplemented!() }
  /// Remove one matching boundary pattern, returning the original slice if absent.
  pub fn trim_prefix(&self, prefix: P) -> &str { unimplemented!() }
  /// Remove one matching boundary pattern, returning the original slice if absent.
  pub fn trim_suffix(&self, suffix: P) -> &str { unimplemented!() }
  /// Remove repeated pattern matches from the requested boundaries and borrow the remaining
  /// slice.
  pub fn trim_end_matches(&self, pat: P) -> &str { unimplemented!() }

  /// Parses this string slice into another type.
  pub fn parse(&self) -> Result<F, F::Err> { unimplemented!() }

  /// Checks if all characters in this string are within the ASCII range.
  pub fn is_ascii(&self) -> bool { unimplemented!() }

  /// Checks that two strings are an ASCII case-insensitive match.
  pub fn eq_ignore_ascii_case(&self, other: &str) -> bool { unimplemented!() }

  /// Converts this string to its ASCII upper case equivalent in-place.
  pub fn make_ascii_uppercase(&mut self) -> () { unimplemented!() }

  /// Converts this string to its ASCII lower case equivalent in-place.
  pub fn make_ascii_lowercase(&mut self) -> () { unimplemented!() }
  /// Borrow a slice with ASCII whitespace removed from the corresponding boundaries.
  pub fn trim_ascii_start(&self) -> &str { unimplemented!() }
  /// Borrow a slice with ASCII whitespace removed from the corresponding boundaries.
  pub fn trim_ascii_end(&self) -> &str { unimplemented!() }
  /// Borrow a slice with ASCII whitespace removed from the corresponding boundaries.
  pub fn trim_ascii(&self) -> &str { unimplemented!() }
  /// Iterate over the escaped representation without allocating a new string up front.
  pub fn escape_debug(&self) -> EscapeDebug<'_> { unimplemented!() }
  /// Iterate over the escaped representation without allocating a new string up front.
  pub fn escape_default(&self) -> EscapeDefault<'_> { unimplemented!() }
  /// Iterate over the escaped representation without allocating a new string up front.
  pub fn escape_unicode(&self) -> EscapeUnicode<'_> { unimplemented!() }

  /// Returns the range that a substring points to.
  pub fn substr_range(&self, substr: &str) -> Option<Range<usize>> { unimplemented!() }
}
