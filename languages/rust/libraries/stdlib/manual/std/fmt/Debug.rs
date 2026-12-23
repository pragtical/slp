use std::fmt::Debug;

/// Derive macro generating an impl of the trait Debug.
impl Debug {

  /// Formats the value using the given formatter.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

}
