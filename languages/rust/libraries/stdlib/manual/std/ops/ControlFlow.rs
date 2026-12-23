use std::ops::ControlFlow;

/// Used to tell an operation whether it should exit early or go on as usual.
impl ControlFlow {

  /// Use `std::ops::ControlFlow::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::ops::ControlFlow::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::ops::ControlFlow::branch( self, )` to obtain `ControlFlow<<ControlFlow<B, C> as Try>::Residual, <ControlFlow<B, C> as Try>::Output>`.
  pub fn branch( self, ) -> ControlFlow<<ControlFlow<B, C> as Try>::Residual, <ControlFlow<B, C> as Try>::Output> { unimplemented!() }

  /// Converts the ControlFlow into a Result which is Ok if the ControlFlow was Break and Err if otherwise.
  pub fn break_ok(self) -> Result<B, C> { unimplemented!() }

  /// Converts the ControlFlow into an Option which is Some if the ControlFlow was Break and None otherwise.
  pub fn break_value(self) -> Option<B> { unimplemented!() }

  /// Use `std::ops::ControlFlow::clone(&self)` to obtain `ControlFlow<B, C>`.
  pub fn clone(&self) -> ControlFlow<B, C> { unimplemented!() }

  /// Use `std::ops::ControlFlow::clone_from(&mut self, source: &Self)` to obtain `()`.
  pub fn clone_from(&mut self, source: &Self) -> () { unimplemented!() }

  /// Use `std::ops::ControlFlow::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `std::ops::ControlFlow::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Converts the ControlFlow into a Result which is Ok if the ControlFlow was Continue and Err if otherwise.
  pub fn continue_ok(self) -> Result<C, B> { unimplemented!() }

  /// Converts the ControlFlow into an Option which is Some if the ControlFlow was Continue and None otherwise.
  pub fn continue_value(self) -> Option<C> { unimplemented!() }

  /// Use `std::ops::ControlFlow::eq(&self, other: &ControlFlow<B, C>)` to obtain `bool`.
  pub fn eq(&self, other: &ControlFlow<B, C>) -> bool { unimplemented!() }

  /// Use `std::ops::ControlFlow::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Returns the argument unchanged.
  pub fn from(t: T) -> T { unimplemented!() }

  /// Use `std::ops::ControlFlow::from_output(output: <ControlFlow<B, C> as Try>::Output)` to obtain `ControlFlow<B, C>`.
  pub fn from_output(output: <ControlFlow<B, C> as Try>::Output) -> ControlFlow<B, C> { unimplemented!() }

  /// Use `std::ops::ControlFlow::from_residual(residual: ControlFlow<B, !>)` to obtain `ControlFlow<B, C>`.
  pub fn from_residual(residual: ControlFlow<B, !>) -> ControlFlow<B, C> { unimplemented!() }

  /// Use `std::ops::ControlFlow::hash(&self, state: &mut __H)` to obtain `()`.
  pub fn hash(&self, state: &mut __H) -> () { unimplemented!() }

  /// Use `std::ops::ControlFlow::hash_slice(data: &[Self], state: &mut H)` to obtain `()`.
  pub fn hash_slice(data: &[Self], state: &mut H) -> () { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Extracts the value T that is wrapped by ControlFlow<T, T>.
  pub fn into_value(self) -> T { unimplemented!() }

  /// Returns true if this is a Break variant.
  pub fn is_break(&self) -> bool { unimplemented!() }

  /// Returns true if this is a Continue variant.
  pub fn is_continue(&self) -> bool { unimplemented!() }

  /// Maps ControlFlow<B, C> to ControlFlow<T, C> by applying a function to the break value in case it exists.
  pub fn map_break(self, f: F) -> ControlFlow<T, C>where F: FnOnce(B) -> T, { unimplemented!() }

  /// Maps ControlFlow<B, C> to ControlFlow<B, T> by applying a function to the continue value in case it exists.
  pub fn map_continue(self, f: F) -> ControlFlow<B, T>where F: FnOnce(C) -> T, { unimplemented!() }

  /// Use `std::ops::ControlFlow::ne(&self, other: &Rhs)` to obtain `bool`.
  pub fn ne(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::ops::ControlFlow::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Use `std::ops::ControlFlow::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::ops::ControlFlow::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::ops::ControlFlow::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
