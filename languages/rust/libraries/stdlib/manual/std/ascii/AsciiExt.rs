use std::ascii::AsciiExt;

/// use inherent methods instead
impl AsciiExt {

  /// Checks that two values are an ASCII case-insensitive match.
  pub fn eq_ignore_ascii_case(&self, other: &Self) -> bool { unimplemented!() }

  /// Checks if the value is within the ASCII range.
  pub fn is_ascii(&self) -> bool { unimplemented!() }

  /// Converts this type to its ASCII lower case equivalent in-place.
  pub fn make_ascii_lowercase(&mut self) -> () { unimplemented!() }

  /// Converts this type to its ASCII upper case equivalent in-place.
  pub fn make_ascii_uppercase(&mut self) -> () { unimplemented!() }

  /// Makes a copy of the value in its ASCII lower case equivalent.
  pub fn to_ascii_lowercase(&self) -> Self::Owned { unimplemented!() }

  /// Makes a copy of the value in its ASCII upper case equivalent.
  pub fn to_ascii_uppercase(&self) -> Self::Owned { unimplemented!() }

}
