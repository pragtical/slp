use std::fmt::Formatter;

/// Configuration for formatting.
impl Formatter {

  /// Returns a flag indicating what form of alignment was requested.
  pub fn align(&self) -> Option<Alignment> { unimplemented!() }

  /// Determines if the # flag was specified.
  pub fn alternate(&self) -> bool { unimplemented!() }

  /// Use `std::fmt::Formatter::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::fmt::Formatter::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Creates a DebugList builder designed to assist with creation of fmt::Debug implementations for list-like structures.
  pub fn debug_list(&'b mut self) -> DebugList<'b, 'a> { unimplemented!() }

  /// Creates a DebugMap builder designed to assist with creation of fmt::Debug implementations for map-like structures.
  pub fn debug_map(&'b mut self) -> DebugMap<'b, 'a> { unimplemented!() }

  /// Creates a DebugSet builder designed to assist with creation of fmt::Debug implementations for set-like structures.
  pub fn debug_set(&'b mut self) -> DebugSet<'b, 'a> { unimplemented!() }

  /// Creates a DebugStruct builder designed to assist with creation of fmt::Debug implementations for structs.
  pub fn debug_struct(&'b mut self, name: &str) -> DebugStruct<'b, 'a> { unimplemented!() }

  /// Creates a DebugTuple builder designed to assist with creation of fmt::Debug implementations for tuple structs.
  pub fn debug_tuple(&'b mut self, name: &str) -> DebugTuple<'b, 'a> { unimplemented!() }

  /// Returns the character used as ‘fill’ whenever there is alignment.
  pub fn fill(&self) -> char { unimplemented!() }

  /// Returns flags for formatting.
  pub fn flags(&self) -> u32 { unimplemented!() }

  /// Returns the argument unchanged.
  pub fn from(t: T) -> T { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Creates a new formatter with given FormattingOptions.
  pub fn new( write: &'a mut dyn Write, options: FormattingOptions, ) -> Formatter<'a> { unimplemented!() }

  /// Returns the formatting options this formatter corresponds to.
  pub fn options(&self) -> FormattingOptions { unimplemented!() }

  /// Takes a string slice and emits it to the internal buffer after applying the relevant formatting flags specified.
  pub fn pad(&mut self, s: &str) -> Result<(), Error> { unimplemented!() }

  /// Performs the correct padding for an integer which has already been emitted into a str. The str should not contain the sign for the integer, that will be added by this method.
  pub fn pad_integral( &mut self, is_nonnegative: bool, prefix: &str, buf: &str, ) -> Result<(), Error> { unimplemented!() }

  /// Returns the optionally specified precision for numeric types. Alternatively, the maximum width for string types.
  pub fn precision(&self) -> Option<usize> { unimplemented!() }

  /// Returns the sign of this formatter (+ or -).
  pub fn sign(&self) -> Option<Sign> { unimplemented!() }

  /// Determines if the 0 flag was specified.
  pub fn sign_aware_zero_pad(&self) -> bool { unimplemented!() }

  /// Determines if the - flag was specified.
  pub fn sign_minus(&self) -> bool { unimplemented!() }

  /// Determines if the + flag was specified.
  pub fn sign_plus(&self) -> bool { unimplemented!() }

  /// Use `std::fmt::Formatter::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::fmt::Formatter::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::fmt::Formatter::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

  /// Returns the optionally specified integer width that the output should be.
  pub fn width(&self) -> Option<usize> { unimplemented!() }

  /// Creates a new formatter based on this one with given FormattingOptions.
  pub fn with_options( &'b mut self, options: FormattingOptions, ) -> Formatter<'b> { unimplemented!() }

  /// Use `std::fmt::Formatter::write_char(&mut self, c: char)` to obtain `Result<(), Error>`.
  pub fn write_char(&mut self, c: char) -> Result<(), Error> { unimplemented!() }

  /// Glue for usage of the write! macro with implementors of this trait.
  pub fn write_fmt(&mut self, fmt: Arguments<'_>) -> Result<(), Error> { unimplemented!() }

  /// Writes some data to the underlying buffer contained within this formatter.
  pub fn write_str(&mut self, data: &str) -> Result<(), Error> { unimplemented!() }

}
