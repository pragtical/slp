use std::convert::TryFrom;

/// Simple and safe type conversions that may fail in a controlled way under some circumstances. It is the reciprocal of TryInto.
impl TryFrom {

  /// Performs the conversion.
  pub fn try_from(value: T) -> Result<Self, Self::Error> { unimplemented!() }

}
