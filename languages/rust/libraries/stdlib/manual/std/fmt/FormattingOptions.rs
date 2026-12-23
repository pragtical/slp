use std::fmt::FormattingOptions;

/// Options for formatting.
impl FormattingOptions {

  /// Sets or removes the alignment.
  pub fn align( &mut self, align: Option<Alignment>, ) -> &mut FormattingOptions { unimplemented!() }

  /// Sets or unsets the # flag.
  pub fn alternate(&mut self, alternate: bool) -> &mut FormattingOptions { unimplemented!() }

  /// Use `std::fmt::FormattingOptions::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::fmt::FormattingOptions::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::fmt::FormattingOptions::clone(&self)` to obtain `FormattingOptions`.
  pub fn clone(&self) -> FormattingOptions { unimplemented!() }

  /// Use `std::fmt::FormattingOptions::clone_from(&mut self, source: &Self)` to obtain `()`.
  pub fn clone_from(&mut self, source: &Self) -> () { unimplemented!() }

  /// Use `std::fmt::FormattingOptions::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `std::fmt::FormattingOptions::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Creates a Formatter that writes its output to the given Write trait.
  pub fn create_formatter( self, write: &'a mut dyn Write, ) -> Formatter<'a> { unimplemented!() }

  /// Specifies whether the Debug trait should use lower-/upper-case hexadecimal or normal integers
  pub fn debug_as_hex( &mut self, debug_as_hex: Option<DebugAsHex>, ) -> &mut FormattingOptions { unimplemented!() }

  /// Same as FormattingOptions::new().
  pub fn default() -> FormattingOptions { unimplemented!() }

  /// Use `std::fmt::FormattingOptions::eq(&self, other: &FormattingOptions)` to obtain `bool`.
  pub fn eq(&self, other: &FormattingOptions) -> bool { unimplemented!() }

  /// Sets the fill character.
  pub fn fill(&mut self, fill: char) -> &mut FormattingOptions { unimplemented!() }

  /// Use `std::fmt::FormattingOptions::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Returns the argument unchanged.
  pub fn from(t: T) -> T { unimplemented!() }

  /// Returns the current alignment.
  pub fn get_align(&self) -> Option<Alignment> { unimplemented!() }

  /// Returns the current # flag.
  pub fn get_alternate(&self) -> bool { unimplemented!() }

  /// Returns the current x? or X? flag.
  pub fn get_debug_as_hex(&self) -> Option<DebugAsHex> { unimplemented!() }

  /// Returns the current fill character.
  pub fn get_fill(&self) -> char { unimplemented!() }

  /// Returns the current precision.
  pub fn get_precision(&self) -> Option<u16> { unimplemented!() }

  /// Returns the current sign (the + or the - flag).
  pub fn get_sign(&self) -> Option<Sign> { unimplemented!() }

  /// Returns the current 0 flag.
  pub fn get_sign_aware_zero_pad(&self) -> bool { unimplemented!() }

  /// Returns the current width.
  pub fn get_width(&self) -> Option<u16> { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Use `std::fmt::FormattingOptions::ne(&self, other: &Rhs)` to obtain `bool`.
  pub fn ne(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Construct a new FormattingOptions representing the plain {} formatting specifier:
  pub fn new() -> FormattingOptions { unimplemented!() }

  /// Sets or removes the precision.
  pub fn precision( &mut self, precision: Option<u16>, ) -> &mut FormattingOptions { unimplemented!() }

  /// Sets or removes the sign (the + or the - flag).
  pub fn sign(&mut self, sign: Option<Sign>) -> &mut FormattingOptions { unimplemented!() }

  /// Sets or unsets the 0 flag.
  pub fn sign_aware_zero_pad( &mut self, sign_aware_zero_pad: bool, ) -> &mut FormattingOptions { unimplemented!() }

  /// Use `std::fmt::FormattingOptions::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Use `std::fmt::FormattingOptions::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::fmt::FormattingOptions::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::fmt::FormattingOptions::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

  /// Sets or removes the width.
  pub fn width(&mut self, width: Option<u16>) -> &mut FormattingOptions { unimplemented!() }

}
