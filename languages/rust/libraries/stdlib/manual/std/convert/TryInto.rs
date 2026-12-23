use std::convert::TryInto;

/// An attempted conversion that consumes self, which may or may not be expensive.
impl TryInto {

  /// Performs the conversion.
  pub fn try_into(self) -> Result<T, Self::Error> { unimplemented!() }

}
