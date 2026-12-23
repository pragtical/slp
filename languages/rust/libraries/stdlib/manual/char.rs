/// A character type.
impl char {

  /// Returns Some if the value is within the ASCII range, or None if it’s not.
  pub fn as_ascii(&self) -> Option<AsciiChar> { unimplemented!() }

  /// Converts this char into an ASCII character, without checking whether it is valid.
  pub fn as_ascii_unchecked(&self) -> AsciiChar { unimplemented!() }

  /// Use `char::as_utf8_pattern(&self)` to obtain `Option<Utf8Pattern<'_>>`.
  pub fn as_utf8_pattern(&self) -> Option<Utf8Pattern<'_>> { unimplemented!() }

  /// Use `char::backward(start: Self, count: usize)` to obtain `Self`.
  pub fn backward(start: Self, count: usize) -> Self { unimplemented!() }

  /// Use `char::backward_checked(start: char, count: usize)` to obtain `Option<char>`.
  pub fn backward_checked(start: char, count: usize) -> Option<char> { unimplemented!() }

  /// Use `char::backward_overflowing(start: char, count: usize)` to obtain `(char, bool)`.
  pub fn backward_overflowing(start: char, count: usize) -> (char, bool) { unimplemented!() }

  /// Use `char::backward_unchecked(start: char, count: usize)` to obtain `char`.
  pub fn backward_unchecked(start: char, count: usize) -> char { unimplemented!() }

  /// Use `char::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `char::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Returns the case of this character: Some(CharCase::Upper) if self.is_uppercase(), Some(CharCase::Lower) if self.is_lowercase(), Some(CharCase::Title) if self.is_titlecase(), and None if !self.is_cased().
  pub fn case(self) -> Option<CharCase> { unimplemented!() }

  /// Use `char::clamp(self, min: char, max: char)` to obtain `char`.
  pub fn clamp(self, min: char, max: char) -> char { unimplemented!() }

  /// Use `char::clamp_to(self, range: R)` to obtain `Selfwhere Self: Sized, R: ClampBounds<Self>,`.
  pub fn clamp_to(self, range: R) -> Selfwhere Self: Sized, R: ClampBounds<Self>, { unimplemented!() }

  /// Use `char::clone(&self)` to obtain `char`.
  pub fn clone(&self) -> char { unimplemented!() }

  /// Use `char::clone_from(&mut self, source: &Self)` to obtain `()`.
  pub fn clone_from(&mut self, source: &Self) -> () { unimplemented!() }

  /// Use `char::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `char::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Use `char::cmp(&self, other: &char)` to obtain `Ordering`.
  pub fn cmp(&self, other: &char) -> Ordering { unimplemented!() }

  /// Creates an iterator over the native endian UTF-16 encoded code points in iter, returning unpaired surrogates as Errs.
  pub fn decode_utf16(iter: I) -> DecodeUtf16<<I as IntoIterator>::IntoIter> ⓘwhere I: IntoIterator<Item = u16>, { unimplemented!() }

  /// Returns the default value of \x00
  pub fn default() -> char { unimplemented!() }

  /// Encodes this character as native endian UTF-16 into the provided u16 buffer, and then returns the subslice of the buffer that contains the encoded character.
  pub fn encode_utf16(self, dst: &mut [u16]) -> &mut [u16] { unimplemented!() }

  /// Encodes this character as UTF-8 into the provided byte buffer, and then returns the subslice of the buffer that contains the encoded character.
  pub fn encode_utf8(self, dst: &mut [u8]) -> &mut str { unimplemented!() }

  /// Use `char::eq(&self, other: &char)` to obtain `bool`.
  pub fn eq(&self, other: &char) -> bool { unimplemented!() }

  /// Checks that two values are an ASCII case-insensitive match.
  pub fn eq_ignore_ascii_case(&self, other: &char) -> bool { unimplemented!() }

  /// Returns an iterator that yields the literal escape code of a character as chars.
  pub fn escape_debug(self) -> EscapeDebug ⓘ { unimplemented!() }

  /// Returns an iterator that yields the literal escape code of a character as chars.
  pub fn escape_default(self) -> EscapeDefault ⓘ { unimplemented!() }

  /// Returns an iterator that yields the hexadecimal Unicode escape of a character as chars.
  pub fn escape_unicode(self) -> EscapeUnicode ⓘ { unimplemented!() }

  /// Use `char::extend(&mut self, iter: I)` to obtain `()`.
  pub fn extend(&mut self, iter: I) -> () { unimplemented!() }

  /// Use `char::extend_one(&mut self, _: &'a char)` to obtain `()`.
  pub fn extend_one(&mut self, _: &'a char) -> () { unimplemented!() }

  /// Use `char::extend_reserve(&mut self, additional: usize)` to obtain `()`.
  pub fn extend_reserve(&mut self, additional: usize) -> () { unimplemented!() }

  /// Use `char::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Use `char::forward(start: Self, count: usize)` to obtain `Self`.
  pub fn forward(start: Self, count: usize) -> Self { unimplemented!() }

  /// Use `char::forward_checked(start: char, count: usize)` to obtain `Option<char>`.
  pub fn forward_checked(start: char, count: usize) -> Option<char> { unimplemented!() }

  /// Use `char::forward_overflowing(start: char, count: usize)` to obtain `(char, bool)`.
  pub fn forward_overflowing(start: char, count: usize) -> (char, bool) { unimplemented!() }

  /// Use `char::forward_unchecked(start: char, count: usize)` to obtain `char`.
  pub fn forward_unchecked(start: char, count: usize) -> char { unimplemented!() }

  /// Use `char::from(chr: AsciiChar)` to obtain `char`.
  pub fn from(chr: AsciiChar) -> char { unimplemented!() }

  /// Converts a digit in the given radix to a char.
  pub fn from_digit(num: u32, radix: u32) -> Option<char> { unimplemented!() }

  /// Use `char::from_iter(iter: I)` to obtain `Box<str>where I: IntoIterator<Item = &'a char>,`.
  pub fn from_iter(iter: I) -> Box<str>where I: IntoIterator<Item = &'a char>, { unimplemented!() }

  /// Use `char::from_str(s: &str)` to obtain `Result<char, <char as FromStr>::Err>`.
  pub fn from_str(s: &str) -> Result<char, <char as FromStr>::Err> { unimplemented!() }

  /// Converts a u32 to a char.
  pub fn from_u32(i: u32) -> Option<char> { unimplemented!() }

  /// Converts a u32 to a char, ignoring validity.
  pub fn from_u32_unchecked(i: u32) -> char { unimplemented!() }

  /// Use `char::ge(&self, other: &char)` to obtain `bool`.
  pub fn ge(&self, other: &char) -> bool { unimplemented!() }

  /// Use `char::gt(&self, other: &char)` to obtain `bool`.
  pub fn gt(&self, other: &char) -> bool { unimplemented!() }

  /// Use `char::hash(&self, state: &mut H)` to obtain `()`.
  pub fn hash(&self, state: &mut H) -> () { unimplemented!() }

  /// Use `char::hash_slice(data: &[Self], state: &mut H)` to obtain `()`.
  pub fn hash_slice(data: &[Self], state: &mut H) -> () { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Use `char::into_searcher(self, haystack: &'a str)` to obtain `<char as Pattern>::Searcher<'a>`.
  pub fn into_searcher(self, haystack: &'a str) -> <char as Pattern>::Searcher<'a> { unimplemented!() }

  /// Returns true if this char has the Alphabetic property.
  pub fn is_alphabetic(self) -> bool { unimplemented!() }

  /// Returns true if this char satisfies either is_alphabetic() or is_numeric().
  pub fn is_alphanumeric(self) -> bool { unimplemented!() }

  /// Checks if the value is within the ASCII range.
  pub fn is_ascii(&self) -> bool { unimplemented!() }

  /// Checks if the value is an ASCII alphabetic character:
  pub fn is_ascii_alphabetic(&self) -> bool { unimplemented!() }

  /// Checks if the value is an ASCII alphanumeric character:
  pub fn is_ascii_alphanumeric(&self) -> bool { unimplemented!() }

  /// Checks if the value is an ASCII control character: U+0000 NUL ..= U+001F UNIT SEPARATOR, or U+007F DELETE. Note that most ASCII whitespace characters are control characters, but SPACE is not.
  pub fn is_ascii_control(&self) -> bool { unimplemented!() }

  /// Checks if the value is an ASCII decimal digit: U+0030 ‘0’ ..= U+0039 ‘9’.
  pub fn is_ascii_digit(&self) -> bool { unimplemented!() }

  /// Checks if the value is an ASCII graphic character (i.e. not whitespace or control): U+0021 ‘!’ ..= U+007E ‘~’.
  pub fn is_ascii_graphic(&self) -> bool { unimplemented!() }

  /// Checks if the value is an ASCII hexadecimal digit:
  pub fn is_ascii_hexdigit(&self) -> bool { unimplemented!() }

  /// Checks if the value is an ASCII lowercase character: U+0061 ‘a’ ..= U+007A ‘z’.
  pub fn is_ascii_lowercase(&self) -> bool { unimplemented!() }

  /// Checks if the value is an ASCII octal digit: U+0030 ‘0’ ..= U+0037 ‘7’.
  pub fn is_ascii_octdigit(&self) -> bool { unimplemented!() }

  /// Checks if the value is an ASCII punctuation or symbol character (i.e. not alphanumeric, whitespace, or control):
  pub fn is_ascii_punctuation(&self) -> bool { unimplemented!() }

  /// Checks if the value is an ASCII uppercase character: U+0041 ‘A’ ..= U+005A ‘Z’.
  pub fn is_ascii_uppercase(&self) -> bool { unimplemented!() }

  /// Checks if the value is an ASCII whitespace character: U+0020 SPACE, U+0009 HORIZONTAL TAB, U+000A LINE FEED, U+000C FORM FEED, or U+000D CARRIAGE RETURN.
  pub fn is_ascii_whitespace(&self) -> bool { unimplemented!() }

  /// Returns true if this char has been assigned a meaning by Unicode, as of UNICODE_VERSION.
  pub fn is_assigned(self) -> bool { unimplemented!() }

  /// Returns true if this char has the Case_Ignorable property. This narrow-use property is used to implement context-dependent casing for the Greek letter sigma (uppercase ‘Σ’), which has two lowercase forms.
  pub fn is_case_ignorable(self) -> bool { unimplemented!() }

  /// Returns true if this char has the Cased property. A character is cased if and only if it is uppercase, lowercase, or titlecase.
  pub fn is_cased(self) -> bool { unimplemented!() }

  /// Use `char::is_contained_in(self, haystack: &str)` to obtain `bool`.
  pub fn is_contained_in(self, haystack: &str) -> bool { unimplemented!() }

  /// Returns true if this char has the general category for control codes.
  pub fn is_control(self) -> bool { unimplemented!() }

  /// Returns true if this char has the Default_Ignorable_Code_Point property. These characters should be displayed as invisible in fallback rendering.
  pub fn is_default_ignorable(self) -> bool { unimplemented!() }

  /// Checks if a char is a digit in the given radix.
  pub fn is_digit(self, radix: u32) -> bool { unimplemented!() }

  /// Returns true if this char has the Lowercase property.
  pub fn is_lowercase(self) -> bool { unimplemented!() }

  /// Returns true if this char has one of the general categories for numbers.
  pub fn is_numeric(self) -> bool { unimplemented!() }

  /// Use `char::is_prefix_of(self, haystack: &str)` to obtain `bool`.
  pub fn is_prefix_of(self, haystack: &str) -> bool { unimplemented!() }

  /// Returns true if this char has the general category for private-use characters. These characters do not have an interpretation specified by Unicode; individual programs and users are free to assign them whatever meaning they like.
  pub fn is_private_use(self) -> bool { unimplemented!() }

  /// Use `char::is_suffix_of(self, haystack: &'a str)` to obtain `boolwhere <char as Pattern>::Searcher<'a>: ReverseSearcher<'a>,`.
  pub fn is_suffix_of(self, haystack: &'a str) -> boolwhere <char as Pattern>::Searcher<'a>: ReverseSearcher<'a>, { unimplemented!() }

  /// Returns true if this char is in the general category for titlecase letters. Conceptually, these characters consist of an uppercase portion followed by a lowercase portion.
  pub fn is_titlecase(self) -> bool { unimplemented!() }

  /// Returns true if this char has the Uppercase property.
  pub fn is_uppercase(self) -> bool { unimplemented!() }

  /// Returns true if this char has the White_Space property.
  pub fn is_whitespace(self) -> bool { unimplemented!() }

  /// Use `char::le(&self, other: &char)` to obtain `bool`.
  pub fn le(&self, other: &char) -> bool { unimplemented!() }

  /// Returns the number of 16-bit code units this char would need if encoded in UTF-16.
  pub fn len_utf16(self) -> usize { unimplemented!() }

  /// Returns the number of bytes this char would need if encoded in UTF-8.
  pub fn len_utf8(self) -> usize { unimplemented!() }

  /// Use `char::lt(&self, other: &char)` to obtain `bool`.
  pub fn lt(&self, other: &char) -> bool { unimplemented!() }

  /// Converts this type to its ASCII lower case equivalent in-place.
  pub fn make_ascii_lowercase(&mut self) -> () { unimplemented!() }

  /// Converts this type to its ASCII upper case equivalent in-place.
  pub fn make_ascii_uppercase(&mut self) -> () { unimplemented!() }

  /// Use `char::max(self, other: char)` to obtain `char`.
  pub fn max(self, other: char) -> char { unimplemented!() }

  /// Use `char::min(self, other: char)` to obtain `char`.
  pub fn min(self, other: char) -> char { unimplemented!() }

  /// Use `char::ne(&self, other: &char)` to obtain `bool`.
  pub fn ne(&self, other: &char) -> bool { unimplemented!() }

  /// Use `char::partial_cmp(&self, other: &char)` to obtain `Option<Ordering>`.
  pub fn partial_cmp(&self, other: &char) -> Option<Ordering> { unimplemented!() }

  /// Use `char::steps_between(_: &char, _: &char)` to obtain `(usize, Option<usize>)`.
  pub fn steps_between(_: &char, _: &char) -> (usize, Option<usize>) { unimplemented!() }

  /// Use `char::strip_prefix_of(self, haystack: &str)` to obtain `Option<&str>`.
  pub fn strip_prefix_of(self, haystack: &str) -> Option<&str> { unimplemented!() }

  /// Use `char::strip_suffix_of(self, haystack: &'a str)` to obtain `Option<&'a str>where <char as Pattern>::Searcher<'a>: ReverseSearcher<'a>,`.
  pub fn strip_suffix_of(self, haystack: &'a str) -> Option<&'a str>where <char as Pattern>::Searcher<'a>: ReverseSearcher<'a>, { unimplemented!() }

  /// Makes a copy of the value in its ASCII lower case equivalent.
  pub fn to_ascii_lowercase(&self) -> char { unimplemented!() }

  /// Makes a copy of the value in its ASCII upper case equivalent.
  pub fn to_ascii_uppercase(&self) -> char { unimplemented!() }

  /// Returns an iterator that yields the case folding of this char as one or more chars.
  pub fn to_casefold_unnormalized(self) -> ToCasefold ⓘ { unimplemented!() }

  /// Converts a char to a digit in the given radix.
  pub fn to_digit(self, radix: u32) -> Option<u32> { unimplemented!() }

  /// Returns an iterator that yields the lowercase mapping of this char as one or more chars.
  pub fn to_lowercase(self) -> ToLowercase ⓘ { unimplemented!() }

  /// Use `char::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Use `char::to_string(&self)` to obtain `String`.
  pub fn to_string(&self) -> String { unimplemented!() }

  /// Returns an iterator that yields the titlecase mapping of this char as one or more chars.
  pub fn to_titlecase(self) -> ToTitlecase ⓘ { unimplemented!() }

  /// Returns the code point value as a u32.
  pub fn to_u32(self) -> u32 { unimplemented!() }

  /// Returns an iterator that yields the uppercase mapping of this char as one or more chars.
  pub fn to_uppercase(self) -> ToUppercase ⓘ { unimplemented!() }

  /// Tries to convert a char into a u8.
  pub fn try_from(c: char) -> Result<u8, <u8 as TryFrom<char>>::Error> { unimplemented!() }

  /// Use `char::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `char::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
