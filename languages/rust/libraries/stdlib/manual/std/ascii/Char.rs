use std::ascii::Char;

/// One of the 128 Unicode characters from U+0000 through U+007F, often known as the ASCII subset.
impl Char {

  /// Views this ASCII character as a one-code-unit UTF-8 str.
  pub fn as_str(&self) -> &str { unimplemented!() }

  /// Use `std::ascii::Char::backward(start: Self, count: usize)` to obtain `Self`.
  pub fn backward(start: Self, count: usize) -> Self { unimplemented!() }

  /// Use `std::ascii::Char::backward_checked(start: AsciiChar, count: usize)` to obtain `Option<AsciiChar>`.
  pub fn backward_checked(start: AsciiChar, count: usize) -> Option<AsciiChar> { unimplemented!() }

  /// Use `std::ascii::Char::backward_overflowing(start: AsciiChar, count: usize)` to obtain `(AsciiChar, bool)`.
  pub fn backward_overflowing(start: AsciiChar, count: usize) -> (AsciiChar, bool) { unimplemented!() }

  /// Use `std::ascii::Char::backward_unchecked(start: AsciiChar, count: usize)` to obtain `AsciiChar`.
  pub fn backward_unchecked(start: AsciiChar, count: usize) -> AsciiChar { unimplemented!() }

  /// Use `std::ascii::Char::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::ascii::Char::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::ascii::Char::clamp(self, min: Self, max: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn clamp(self, min: Self, max: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::ascii::Char::clamp_to(self, range: R)` to obtain `Selfwhere Self: Sized, R: ClampBounds<Self>,`.
  pub fn clamp_to(self, range: R) -> Selfwhere Self: Sized, R: ClampBounds<Self>, { unimplemented!() }

  /// Use `std::ascii::Char::clone(&self)` to obtain `AsciiChar`.
  pub fn clone(&self) -> AsciiChar { unimplemented!() }

  /// Use `std::ascii::Char::clone_from(&mut self, source: &Self)` to obtain `()`.
  pub fn clone_from(&mut self, source: &Self) -> () { unimplemented!() }

  /// Use `std::ascii::Char::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `std::ascii::Char::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Use `std::ascii::Char::cmp(&self, other: &AsciiChar)` to obtain `Ordering`.
  pub fn cmp(&self, other: &AsciiChar) -> Ordering { unimplemented!() }

  /// Returns the default value of Null
  pub fn default() -> AsciiChar { unimplemented!() }

  /// When passed the number 0, 1, …, 9, returns the character '0', '1', …, '9' respectively.
  pub fn digit(d: u8) -> Option<AsciiChar> { unimplemented!() }

  /// When passed the number 0, 1, …, 9, returns the character '0', '1', …, '9' respectively, without checking that it’s in-range.
  pub fn digit_unchecked(d: u8) -> AsciiChar { unimplemented!() }

  /// Use `std::ascii::Char::eq(&self, other: &AsciiChar)` to obtain `bool`.
  pub fn eq(&self, other: &AsciiChar) -> bool { unimplemented!() }

  /// Checks that two values are a case-insensitive match.
  pub fn eq_ignore_case(self, other: AsciiChar) -> bool { unimplemented!() }

  /// Returns an iterator that produces an escaped version of a character.
  pub fn escape_ascii(self) -> EscapeDefault ⓘ { unimplemented!() }

  /// Use `std::ascii::Char::extend(&mut self, iter: I)` to obtain `()`.
  pub fn extend(&mut self, iter: I) -> () { unimplemented!() }

  /// Use `std::ascii::Char::extend_one(&mut self, c: &'a AsciiChar)` to obtain `()`.
  pub fn extend_one(&mut self, c: &'a AsciiChar) -> () { unimplemented!() }

  /// Use `std::ascii::Char::extend_reserve(&mut self, additional: usize)` to obtain `()`.
  pub fn extend_reserve(&mut self, additional: usize) -> () { unimplemented!() }

  /// Use `std::ascii::Char::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Use `std::ascii::Char::forward(start: Self, count: usize)` to obtain `Self`.
  pub fn forward(start: Self, count: usize) -> Self { unimplemented!() }

  /// Use `std::ascii::Char::forward_checked(start: AsciiChar, count: usize)` to obtain `Option<AsciiChar>`.
  pub fn forward_checked(start: AsciiChar, count: usize) -> Option<AsciiChar> { unimplemented!() }

  /// Use `std::ascii::Char::forward_overflowing(start: AsciiChar, count: usize)` to obtain `(AsciiChar, bool)`.
  pub fn forward_overflowing(start: AsciiChar, count: usize) -> (AsciiChar, bool) { unimplemented!() }

  /// Use `std::ascii::Char::forward_unchecked(start: AsciiChar, count: usize)` to obtain `AsciiChar`.
  pub fn forward_unchecked(start: AsciiChar, count: usize) -> AsciiChar { unimplemented!() }

  /// Use `std::ascii::Char::from(chr: AsciiChar)` to obtain `u8`.
  pub fn from(chr: AsciiChar) -> u8 { unimplemented!() }

  /// Use `std::ascii::Char::from_iter(iter: I)` to obtain `Stringwhere I: IntoIterator<Item = &'a AsciiChar>,`.
  pub fn from_iter(iter: I) -> Stringwhere I: IntoIterator<Item = &'a AsciiChar>, { unimplemented!() }

  /// Creates an ASCII character from the byte b, or returns None if it’s too large.
  pub fn from_u8(b: u8) -> Option<AsciiChar> { unimplemented!() }

  /// Creates an ASCII character from the byte b, without checking whether it’s valid.
  pub fn from_u8_unchecked(b: u8) -> AsciiChar { unimplemented!() }

  /// Use `std::ascii::Char::ge(&self, other: &Rhs)` to obtain `bool`.
  pub fn ge(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::ascii::Char::gt(&self, other: &Rhs)` to obtain `bool`.
  pub fn gt(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::ascii::Char::hash(&self, state: &mut __H)` to obtain `()`.
  pub fn hash(&self, state: &mut __H) -> () { unimplemented!() }

  /// Use `std::ascii::Char::hash_slice(data: &[Self], state: &mut H)` to obtain `()`.
  pub fn hash_slice(data: &[Self], state: &mut H) -> () { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Checks if the value is an alphabetic character:
  pub fn is_alphabetic(self) -> bool { unimplemented!() }

  /// Checks if the value is an alphanumeric character:
  pub fn is_alphanumeric(self) -> bool { unimplemented!() }

  /// Checks if the value is a control character: 0x00 NUL ..= 0x1F UNIT SEPARATOR, or 0x7F DELETE. Note that most whitespace characters are control characters, but SPACE is not.
  pub fn is_control(self) -> bool { unimplemented!() }

  /// Checks if the value is a decimal digit: 0x30 ‘0’ ..= 0x39 ‘9’.
  pub fn is_digit(self) -> bool { unimplemented!() }

  /// Checks if the value is a graphic character (i.e. not whitespace or control): 0x21 ‘!’ ..= 0x7E ‘~’.
  pub fn is_graphic(self) -> bool { unimplemented!() }

  /// Checks if the value is a hexadecimal digit:
  pub fn is_hexdigit(self) -> bool { unimplemented!() }

  /// Checks if the value is a lowercase character: 0x61 ‘a’ ..= 0x7A ‘z’.
  pub fn is_lowercase(self) -> bool { unimplemented!() }

  /// Checks if the value is an octal digit: 0x30 ‘0’ ..= 0x37 ‘7’.
  pub fn is_octdigit(self) -> bool { unimplemented!() }

  /// Checks if the value is a punctuation or symbol character (i.e. not alphanumeric, whitespace, or control):
  pub fn is_punctuation(self) -> bool { unimplemented!() }

  /// Checks if the value is an uppercase character: 0x41 ‘A’ ..= 0x5A ‘Z’.
  pub fn is_uppercase(self) -> bool { unimplemented!() }

  /// Checks if the value is a whitespace character: 0x20 SPACE, 0x09 HORIZONTAL TAB, 0x0A LINE FEED, 0x0C FORM FEED, or 0x0D CARRIAGE RETURN.
  pub fn is_whitespace(self) -> bool { unimplemented!() }

  /// Use `std::ascii::Char::le(&self, other: &Rhs)` to obtain `bool`.
  pub fn le(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::ascii::Char::lt(&self, other: &Rhs)` to obtain `bool`.
  pub fn lt(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Converts this value to its lower case equivalent in-place.
  pub fn make_lowercase(&mut self) -> () { unimplemented!() }

  /// Converts this value to its upper case equivalent in-place.
  pub fn make_uppercase(&mut self) -> () { unimplemented!() }

  /// Use `std::ascii::Char::max(self, other: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn max(self, other: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::ascii::Char::min(self, other: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn min(self, other: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::ascii::Char::ne(&self, other: &Rhs)` to obtain `bool`.
  pub fn ne(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::ascii::Char::partial_cmp(&self, other: &AsciiChar)` to obtain `Option<Ordering>`.
  pub fn partial_cmp(&self, other: &AsciiChar) -> Option<Ordering> { unimplemented!() }

  /// Use `std::ascii::Char::steps_between(_: &AsciiChar, _: &AsciiChar)` to obtain `(usize, Option<usize>)`.
  pub fn steps_between(_: &AsciiChar, _: &AsciiChar) -> (usize, Option<usize>) { unimplemented!() }

  /// Gets this ASCII character as a char Unicode Scalar Value.
  pub fn to_char(self) -> char { unimplemented!() }

  /// Makes a copy of the value in its lower case equivalent.
  pub fn to_lowercase(self) -> AsciiChar { unimplemented!() }

  /// Use `std::ascii::Char::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Use `std::ascii::Char::to_string(&self)` to obtain `String`.
  pub fn to_string(&self) -> String { unimplemented!() }

  /// Gets this ASCII character as a byte.
  pub fn to_u8(self) -> u8 { unimplemented!() }

  /// Makes a copy of the value in its upper case equivalent.
  pub fn to_uppercase(self) -> AsciiChar { unimplemented!() }

  /// Use `std::ascii::Char::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::ascii::Char::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::ascii::Char::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
