use std::any::Any;

/// A trait to emulate dynamic typing.
impl Any {

  /// Attempts to downcast the box to a concrete type.
  pub fn downcast(self) -> Result<Box<T, A>, Box<dyn Any, A>>where T: Any, { unimplemented!() }

  /// Returns some mutable reference to the inner value if it is of type T, or None if it isn’t.
  pub fn downcast_mut(&mut self) -> Option<&mut T>where T: Any, { unimplemented!() }

  /// Returns some reference to the inner value if it is of type T, or None if it isn’t.
  pub fn downcast_ref(&self) -> Option<&T>where T: Any, { unimplemented!() }

  /// Downcasts the box to a concrete type.
  pub fn downcast_unchecked(self) -> Box<T, A>where T: Any, { unimplemented!() }

  /// Returns a mutable reference to the inner value as type dyn T.
  pub fn downcast_unchecked_mut(&mut self) -> &mut Twhere T: Any, { unimplemented!() }

  /// Returns a reference to the inner value as type dyn T.
  pub fn downcast_unchecked_ref(&self) -> &Twhere T: Any, { unimplemented!() }

  /// Use `std::any::Any::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Returns true if the inner type is the same as T.
  pub fn is(&self) -> boolwhere T: Any, { unimplemented!() }

  /// Gets the TypeId of self.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
