use std::convert::CheckedCastFromInt;

/// Fallible conversion between integers.
impl CheckedCastFromInt {

  /// Converts value to this type, returning None if overflow would have occurred.
  pub fn checked_cast_from(value: T) -> Option<Self> { unimplemented!() }

  /// Converts value to this type, panicking on overflow.
  pub fn strict_cast_from(value: T) -> Self { unimplemented!() }

  /// Converts value to this type, assuming overflow cannot occur.
  pub fn unchecked_cast_from(value: T) -> Self { unimplemented!() }

}
