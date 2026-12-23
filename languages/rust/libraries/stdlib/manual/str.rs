/// String slices.
impl str {

  /// Use `str::add(self, rhs: &'a str)` to obtain `<Cow<'a, str> as Add<&'a str>>::Output`.
  pub fn add(self, rhs: &'a str) -> <Cow<'a, str> as Add<&'a str>>::Output { unimplemented!() }

  /// Use `str::add_assign(&mut self, rhs: &'a str)` to obtain `()`.
  pub fn add_assign(&mut self, rhs: &'a str) -> () { unimplemented!() }

  /// If this string slice is_ascii, returns it as a slice of ASCII characters, otherwise returns None.
  pub fn as_ascii(&self) -> Option<&[AsciiChar]> { unimplemented!() }

  /// Converts this string slice into a slice of ASCII characters, without checking whether they are valid.
  pub fn as_ascii_unchecked(&self) -> &[AsciiChar] { unimplemented!() }

  /// Converts a string slice to a byte slice. To convert the byte slice back into a string slice, use the from_utf8 function.
  pub fn as_bytes(&self) -> &[u8] ⓘ { unimplemented!() }

  /// Converts a mutable string slice to a mutable byte slice.
  pub fn as_bytes_mut(&mut self) -> &mut [u8] ⓘ { unimplemented!() }

  /// Use `str::as_mut(&mut self)` to obtain `&mut str`.
  pub fn as_mut(&mut self) -> &mut str { unimplemented!() }

  /// Converts a mutable string slice to a raw pointer.
  pub fn as_mut_ptr(&mut self) -> *mut u8 { unimplemented!() }

  /// Converts a string slice to a raw pointer.
  pub fn as_ptr(&self) -> *const u8 { unimplemented!() }

  /// Use `str::as_ref(&self)` to obtain `&ByteStr`.
  pub fn as_ref(&self) -> &ByteStr { unimplemented!() }

  /// Returns the same string as a string slice &str.
  pub fn as_str(&self) -> &str { unimplemented!() }

  /// Use `str::as_utf8_pattern(&self)` to obtain `Option<Utf8Pattern<'_>>`.
  pub fn as_utf8_pattern(&self) -> Option<Utf8Pattern<'_>> { unimplemented!() }

  /// Use `str::borrow(&self)` to obtain `&str`.
  pub fn borrow(&self) -> &str { unimplemented!() }

  /// Use `str::borrow_mut(&mut self)` to obtain `&mut str`.
  pub fn borrow_mut(&mut self) -> &mut str { unimplemented!() }

  /// Returns an iterator over the bytes of a string slice.
  pub fn bytes(&self) -> Bytes<'_> ⓘ { unimplemented!() }

  /// Finds the closest x not below index where is_char_boundary(x) is true.
  pub fn ceil_char_boundary(&self, index: usize) -> usize { unimplemented!() }

  /// Returns an iterator over the chars of a string slice, and their positions.
  pub fn char_indices(&self) -> CharIndices<'_> ⓘ { unimplemented!() }

  /// Returns an iterator over the chars of a string slice.
  pub fn chars(&self) -> Chars<'_> ⓘ { unimplemented!() }

  /// Use `str::clone(&self)` to obtain `Box<str, A>`.
  pub fn clone(&self) -> Box<str, A> { unimplemented!() }

  /// Use `str::clone_from(&mut self, source: &Self)` to obtain `()`.
  pub fn clone_from(&mut self, source: &Self) -> () { unimplemented!() }

  /// Use `str::clone_into(&self, target: &mut String)` to obtain `()`.
  pub fn clone_into(&self, target: &mut String) -> () { unimplemented!() }

  /// Use `str::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Use `str::cmp(&self, other: &str)` to obtain `Ordering`.
  pub fn cmp(&self, other: &str) -> Ordering { unimplemented!() }

  /// Use `str::concat(slice: &[S])` to obtain `String`.
  pub fn concat(slice: &[S]) -> String { unimplemented!() }

  /// Returns true if the given pattern matches a sub-slice of this string slice.
  pub fn contains(&self, pat: P) -> boolwhere P: Pattern, { unimplemented!() }

  /// Copies the string from src into self, using a memcpy.
  pub fn copy_from_str(&mut self, src: &str) -> () { unimplemented!() }

  /// Creates an empty str
  pub fn default() -> &str { unimplemented!() }

  /// Returns an iterator of u16 over the string encoded as native endian UTF-16 (without byte-order mark).
  pub fn encode_utf16(&self) -> EncodeUtf16<'_> ⓘ { unimplemented!() }

  /// Returns true if the given pattern matches a suffix of this string slice.
  pub fn ends_with(&self, pat: P) -> boolwhere P: Pattern, <P as Pattern>::Searcher<'a>: for<'a> ReverseSearcher<'a>, { unimplemented!() }

  /// Use `str::eq(&self, other: &str)` to obtain `bool`.
  pub fn eq(&self, other: &str) -> bool { unimplemented!() }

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

  /// Use `str::extend(&mut self, iter: I)` to obtain `()`.
  pub fn extend(&mut self, iter: I) -> () { unimplemented!() }

  /// Use `str::extend_one(&mut self, s: &'a str)` to obtain `()`.
  pub fn extend_one(&mut self, s: &'a str) -> () { unimplemented!() }

  /// Use `str::extend_reserve(&mut self, additional: usize)` to obtain `()`.
  pub fn extend_reserve(&mut self, additional: usize) -> () { unimplemented!() }

  /// Returns the byte index of the first character of this string slice that matches the pattern.
  pub fn find(&self, pat: P) -> Option<usize>where P: Pattern, { unimplemented!() }

  /// Finds the closest x not exceeding index where is_char_boundary(x) is true.
  pub fn floor_char_boundary(&self, index: usize) -> usize { unimplemented!() }

  /// Use `str::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Converts a string slice into a Borrowed variant. No heap allocation is performed, and the string is not copied.
  pub fn from(s: &'a str) -> Cow<'a, str> { unimplemented!() }

  /// Use `str::from_iter(iter: I)` to obtain `Box<str>where I: IntoIterator<Item = &'a char>,`.
  pub fn from_iter(iter: I) -> Box<str>where I: IntoIterator<Item = &'a char>, { unimplemented!() }

  /// Converts a slice of bytes to a string slice.
  pub fn from_utf8(v: &[u8]) -> Result<&str, Utf8Error> { unimplemented!() }

  /// Converts a mutable slice of bytes to a mutable string slice.
  pub fn from_utf8_mut(v: &mut [u8]) -> Result<&mut str, Utf8Error> { unimplemented!() }

  /// Converts a slice of bytes to a string slice without checking that the string contains valid UTF-8.
  pub fn from_utf8_unchecked(v: &[u8]) -> &str { unimplemented!() }

  /// Converts a slice of bytes to a string slice without checking that the string contains valid UTF-8; mutable version.
  pub fn from_utf8_unchecked_mut(v: &mut [u8]) -> &mut str { unimplemented!() }

  /// Use `str::ge(&self, other: &Rhs)` to obtain `bool`.
  pub fn ge(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Returns a subslice of str.
  pub fn get(&self, i: I) -> Option<&<I as SliceIndex<str>>::Output>where I: SliceIndex<str>, { unimplemented!() }

  /// Returns a mutable subslice of str.
  pub fn get_mut( &mut self, i: I, ) -> Option<&mut <I as SliceIndex<str>>::Output>where I: SliceIndex<str>, { unimplemented!() }

  /// Returns an unchecked subslice of str.
  pub fn get_unchecked(&self, i: I) -> &<I as SliceIndex<str>>::Outputwhere I: SliceIndex<str>, { unimplemented!() }

  /// Returns a mutable, unchecked subslice of str.
  pub fn get_unchecked_mut( &mut self, i: I, ) -> &mut <I as SliceIndex<str>>::Outputwhere I: SliceIndex<str>, { unimplemented!() }

  /// Use `str::gt(&self, other: &Rhs)` to obtain `bool`.
  pub fn gt(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `str::hash(&self, state: &mut H)` to obtain `()`.
  pub fn hash(&self, state: &mut H) -> () { unimplemented!() }

  /// Use `str::index(&self, index: I)` to obtain `&<I as SliceIndex<str>>::Output`.
  pub fn index(&self, index: I) -> &<I as SliceIndex<str>>::Output { unimplemented!() }

  /// Use `str::index_mut(&mut self, index: I)` to obtain `&mut <I as SliceIndex<str>>::Output`.
  pub fn index_mut(&mut self, index: I) -> &mut <I as SliceIndex<str>>::Output { unimplemented!() }

  /// Converts a Box<str> into a Box<[u8]> without copying or allocating.
  pub fn into_boxed_bytes(self: Box<str>) -> Box<[u8]> { unimplemented!() }

  /// Use `str::into_searcher(self, haystack: &str)` to obtain `StrSearcher<'_, 'b>`.
  pub fn into_searcher(self, haystack: &str) -> StrSearcher<'_, 'b> { unimplemented!() }

  /// Converts a Box<str> into a String without copying or allocating.
  pub fn into_string(self: Box<str>) -> String { unimplemented!() }

  /// Checks if all characters in this string are within the ASCII range.
  pub fn is_ascii(&self) -> bool { unimplemented!() }

  /// Checks that index-th byte is the first byte in a UTF-8 code point sequence or the end of the string.
  pub fn is_char_boundary(&self, index: usize) -> bool { unimplemented!() }

  /// Checks whether the pattern matches anywhere in the haystack
  pub fn is_contained_in(self, haystack: &str) -> bool { unimplemented!() }

  /// Returns true if self has a length of zero bytes.
  pub fn is_empty(&self) -> bool { unimplemented!() }

  /// Checks whether the pattern matches at the front of the haystack.
  pub fn is_prefix_of(self, haystack: &str) -> bool { unimplemented!() }

  /// Checks whether the pattern matches at the back of the haystack.
  pub fn is_suffix_of(self, haystack: &'a str) -> boolwhere <&'b str as Pattern>::Searcher<'a>: ReverseSearcher<'a>, { unimplemented!() }

  /// Use `str::join(slice: &[S], sep: &str)` to obtain `String`.
  pub fn join(slice: &[S], sep: &str) -> String { unimplemented!() }

  /// Use `str::le(&self, other: &Rhs)` to obtain `bool`.
  pub fn le(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Returns the length of self.
  pub fn len(&self) -> usize { unimplemented!() }

  /// Returns an iterator over the lines of a string, as string slices.
  pub fn lines(&self) -> Lines<'_> ⓘ { unimplemented!() }

  /// Returns an iterator over the lines of a string.
  pub fn lines_any(&self) -> LinesAny<'_> ⓘ { unimplemented!() }

  /// Use `str::lt(&self, other: &Rhs)` to obtain `bool`.
  pub fn lt(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Converts this string to its ASCII lower case equivalent in-place.
  pub fn make_ascii_lowercase(&mut self) -> () { unimplemented!() }

  /// Converts this string to its ASCII upper case equivalent in-place.
  pub fn make_ascii_uppercase(&mut self) -> () { unimplemented!() }

  /// Returns an iterator over the disjoint matches of a pattern within this string slice as well as the index that the match starts at.
  pub fn match_indices(&self, pat: P) -> MatchIndices<'_, P> ⓘwhere P: Pattern, { unimplemented!() }

  /// Returns an iterator over the disjoint matches of a pattern within the given string slice.
  pub fn matches(&self, pat: P) -> Matches<'_, P> ⓘwhere P: Pattern, { unimplemented!() }

  /// Use `str::ne(&self, other: &Rhs)` to obtain `bool`.
  pub fn ne(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Parses this string slice into another type.
  pub fn parse(&self) -> Result<F, <F as FromStr>::Err>where F: FromStr, { unimplemented!() }

  /// Use `str::partial_cmp(&self, other: &str)` to obtain `Option<Ordering>`.
  pub fn partial_cmp(&self, other: &str) -> Option<Ordering> { unimplemented!() }

  /// Creates a new String by repeating a string n times.
  pub fn repeat(&self, n: usize) -> String { unimplemented!() }

  /// Replaces all matches of a pattern with another string.
  pub fn replace(&self, from: P, to: &str) -> Stringwhere P: Pattern, { unimplemented!() }

  /// Replaces first N matches of a pattern with another string.
  pub fn replacen(&self, pat: P, to: &str, count: usize) -> Stringwhere P: Pattern, { unimplemented!() }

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

  /// Removes the pattern from the front of haystack, if it matches.
  pub fn strip_prefix_of(self, haystack: &str) -> Option<&str> { unimplemented!() }

  /// Returns a string slice with the suffix removed.
  pub fn strip_suffix(&self, suffix: P) -> Option<&str>where P: Pattern, <P as Pattern>::Searcher<'a>: for<'a> ReverseSearcher<'a>, { unimplemented!() }

  /// Removes the pattern from the back of haystack, if it matches.
  pub fn strip_suffix_of(self, haystack: &'a str) -> Option<&'a str>where <&'b str as Pattern>::Searcher<'a>: ReverseSearcher<'a>, { unimplemented!() }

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

  /// Use `str::to_owned(&self)` to obtain `String`.
  pub fn to_owned(&self) -> String { unimplemented!() }

  /// Use `str::to_socket_addrs(&self)` to obtain `Result<IntoIter<SocketAddr>>`.
  pub fn to_socket_addrs(&self) -> Result<IntoIter<SocketAddr>> { unimplemented!() }

  /// Use `str::to_string(&self)` to obtain `String`.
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

  /// Use `str::try_from( s: &'a ByteStr, )` to obtain `Result<&'a str, <&'a str as TryFrom<&'a ByteStr>>::Error>`.
  pub fn try_from( s: &'a ByteStr, ) -> Result<&'a str, <&'a str as TryFrom<&'a ByteStr>>::Error> { unimplemented!() }

  /// Use `str::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

  /// Returns the titlecase equivalent of this string slice, which is assumed to represent a single word, as a new String.
  pub fn word_to_titlecase(&self) -> String { unimplemented!() }

}
