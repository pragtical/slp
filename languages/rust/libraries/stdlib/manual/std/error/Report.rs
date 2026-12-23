use std::error::Report;

/// An error reporter that prints an error and its sources.
impl Report {

  /// Use `std::error::Report::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::error::Report::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::error::Report::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result { unimplemented!() }

  /// Use `std::error::Report::from(error: E)` to obtain `Self`.
  pub fn from(error: E) -> Self { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Creates a new Report from an input error.
  pub fn new(error: E) -> Report<E> { unimplemented!() }

  /// Enable pretty-printing the report across multiple lines.
  pub fn pretty(self, pretty: bool) -> Self { unimplemented!() }

  /// Display backtrace if available when using pretty output format.
  pub fn show_backtrace(self, show_backtrace: bool) -> Self { unimplemented!() }

  /// Use `std::error::Report::to_string(&self)` to obtain `String`.
  pub fn to_string(&self) -> String { unimplemented!() }

  /// Use `std::error::Report::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::error::Report::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::error::Report::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
