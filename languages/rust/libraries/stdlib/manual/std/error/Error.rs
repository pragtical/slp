use std::error::Error;

/// Error is a trait representing the basic expectations for error values, i.e., values of type E in Result<T, E>.
impl Error {

  /// Provides type-based access to context intended for error reports.
  pub fn cause(&self) -> Option<&dyn Error> { unimplemented!() }

  /// Use `std::error::Error::description(&self)` to obtain `&str`.
  pub fn description(&self) -> &str { unimplemented!() }

  /// Attempts to downcast the box to a concrete type.
  pub fn downcast(self: Box<dyn Error>) -> Result<Box<T>, Box<dyn Error>>where T: Error + 'static, { unimplemented!() }

  /// Returns some mutable reference to the inner value if it is of type T, or None if it isn’t.
  pub fn downcast_mut(&mut self) -> Option<&mut T>where T: Error + 'static, { unimplemented!() }

  /// Returns some reference to the inner value if it is of type T, or None if it isn’t.
  pub fn downcast_ref(&self) -> Option<&T>where T: Error + 'static, { unimplemented!() }

  /// Converts a str into a box of dyn Error + Send + Sync.
  pub fn from(err: &str) -> Box<dyn Error + Send + Sync + 'a> { unimplemented!() }

  /// Returns true if the inner type is the same as T.
  pub fn is(&self) -> boolwhere T: Error + 'static, { unimplemented!() }

  /// Provides type-based access to context intended for error reports.
  pub fn provide(&'a self, request: &mut Request<'a>) -> () { unimplemented!() }

  /// Returns the lower-level source of this error, if any.
  pub fn source(&self) -> Option<&(dyn Error + 'static)> { unimplemented!() }

  /// Returns an iterator starting with the current error and continuing with recursively calling Error::source.
  pub fn sources(&self) -> Source<'_> ⓘ { unimplemented!() }

}
