use std::backtrace::Backtrace;

/// A captured OS thread stack backtrace.
impl Backtrace {

  /// Use `std::backtrace::Backtrace::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::backtrace::Backtrace::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Captures a stack backtrace of the current thread.
  pub fn capture() -> Backtrace { unimplemented!() }

  /// Forcibly captures a disabled backtrace, regardless of environment variable configuration.
  pub fn disabled() -> Backtrace { unimplemented!() }

  /// Use `std::backtrace::Backtrace::fmt(&self, fmt: &mut Formatter<'_>)` to obtain `Result`.
  pub fn fmt(&self, fmt: &mut Formatter<'_>) -> Result { unimplemented!() }

  /// Forcibly captures a full backtrace, regardless of environment variable configuration.
  pub fn force_capture() -> Backtrace { unimplemented!() }

  /// Returns an iterator over the backtrace frames.
  pub fn frames(&'a self) -> &'a [BacktraceFrame] { unimplemented!() }

  /// Returns the argument unchanged.
  pub fn from(t: T) -> T { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Returns the status of this backtrace, indicating whether this backtrace request was unsupported, disabled, or a stack trace was actually captured.
  pub fn status(&self) -> BacktraceStatus { unimplemented!() }

  /// Use `std::backtrace::Backtrace::to_string(&self)` to obtain `String`.
  pub fn to_string(&self) -> String { unimplemented!() }

  /// Use `std::backtrace::Backtrace::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::backtrace::Backtrace::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::backtrace::Backtrace::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
