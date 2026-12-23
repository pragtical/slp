use std::fmt::Write;

/// A trait for writing or formatting into Unicode-accepting buffers or streams.
impl Write {

  /// Writes a char into this writer, returning whether the write succeeded.
  pub fn write_char(&mut self, c: char) -> Result<(), Error> { unimplemented!() }

  /// Glue for usage of the write! macro with implementors of this trait.
  pub fn write_fmt(&mut self, args: Arguments<'_>) -> Result<(), Error> { unimplemented!() }

  /// Writes a string slice into this writer, returning whether the write succeeded.
  pub fn write_str(&mut self, s: &str) -> Result<(), Error> { unimplemented!() }

}
