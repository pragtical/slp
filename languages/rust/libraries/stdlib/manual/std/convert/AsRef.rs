use std::convert::AsRef;

/// Used to do a cheap reference-to-reference conversion.
impl AsRef {

  /// Converts this type into a shared reference of the (usually inferred) input type.
  pub fn as_ref(&self) -> &T { unimplemented!() }

}
