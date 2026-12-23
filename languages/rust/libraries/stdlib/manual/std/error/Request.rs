use std::error::Request;

/// Request supports generic, type-driven access to data. Its use is currently restricted to the standard library in cases where trait authors wish to allow trait implementors to share generic information across trait boundaries. The motivating and prototypical use case is core::error::Error which would otherwise require a method per concrete type (e.g. std::backtrace::Backtrace instance that implementors want to expose to users).
impl Request {

  /// Use `std::error::Request::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::error::Request::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::error::Request::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Provides a reference. The referee type must be bounded by 'static, but may be unsized.
  pub fn provide_ref(&mut self, value: &'a T) -> &mut Request<'a>where T: 'static + ?Sized, { unimplemented!() }

  /// Provides a reference computed using a closure. The referee type must be bounded by 'static, but may be unsized.
  pub fn provide_ref_with( &mut self, fulfil: impl FnOnce() -> &'a T, ) -> &mut Request<'a>where T: 'static + ?Sized, { unimplemented!() }

  /// Provides a value or other type with only static lifetimes.
  pub fn provide_value(&mut self, value: T) -> &mut Request<'a>where T: 'static, { unimplemented!() }

  /// Provides a value or other type with only static lifetimes computed using a closure.
  pub fn provide_value_with( &mut self, fulfil: impl FnOnce() -> T, ) -> &mut Request<'a>where T: 'static, { unimplemented!() }

  /// Use `std::error::Request::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

  /// Checks if the Request would be satisfied if provided with a reference to a value of the specified type.
  pub fn would_be_satisfied_by_ref_of(&self) -> boolwhere T: 'static + ?Sized, { unimplemented!() }

  /// Checks if the Request would be satisfied if provided with a value of the specified type. If the type does not match or has already been provided, returns false.
  pub fn would_be_satisfied_by_value_of(&self) -> boolwhere T: 'static, { unimplemented!() }

}
