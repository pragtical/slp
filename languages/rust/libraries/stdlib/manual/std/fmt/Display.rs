use std::fmt::Display;

/// Format trait for an empty format, {}.
impl Display {

  /// Formats the value using the given formatter.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

}
