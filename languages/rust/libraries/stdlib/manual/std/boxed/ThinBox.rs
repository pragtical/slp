use std::boxed::ThinBox;

/// Use `std::boxed::ThinBox` to access this standard library type.
impl ThinBox {

  /// Use `std::boxed::ThinBox::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::boxed::ThinBox::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::boxed::ThinBox::cause(&self)` to obtain `Option<&dyn Error>`.
  pub fn cause(&self) -> Option<&dyn Error> { unimplemented!() }

  /// Use `std::boxed::ThinBox::deref(&self)` to obtain `&T`.
  pub fn deref(&self) -> &T { unimplemented!() }

  /// Use `std::boxed::ThinBox::deref_mut(&mut self)` to obtain `&mut T`.
  pub fn deref_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::boxed::ThinBox::description(&self)` to obtain `&str`.
  pub fn description(&self) -> &str { unimplemented!() }

  /// Use `std::boxed::ThinBox::drop(&mut self)` to obtain `()`.
  pub fn drop(&mut self) -> () { unimplemented!() }

  /// Use `std::boxed::ThinBox::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Use `std::boxed::ThinBox::from(value: T)` to obtain `ThinBox<T>`.
  pub fn from(value: T) -> ThinBox<T> { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Moves a type to the heap with its Metadata stored in the heap allocation instead of on the stack.
  pub fn new(value: T) -> ThinBox<T> { unimplemented!() }

  /// Moves a type to the heap with its Metadata stored in the heap allocation instead of on the stack.
  pub fn new_unsize(value: T) -> ThinBox<Dyn>where T: Unsize<Dyn>, { unimplemented!() }

  /// Use `std::boxed::ThinBox::pin_drop(self: Pin<&mut Self>)` to obtain `()`.
  pub fn pin_drop(self: Pin<&mut Self>) -> () { unimplemented!() }

  /// Use `std::boxed::ThinBox::provide(&'a self, request: &mut Request<'a>)` to obtain `()`.
  pub fn provide(&'a self, request: &mut Request<'a>) -> () { unimplemented!() }

  /// Use `std::boxed::ThinBox::source(&self)` to obtain `Option<&(dyn Error + 'static)>`.
  pub fn source(&self) -> Option<&(dyn Error + 'static)> { unimplemented!() }

  /// Use `std::boxed::ThinBox::to_string(&self)` to obtain `String`.
  pub fn to_string(&self) -> String { unimplemented!() }

  /// Use `std::boxed::ThinBox::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::boxed::ThinBox::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Moves a type to the heap with its Metadata stored in the heap allocation instead of on the stack. Returns an error if allocation fails, instead of aborting.
  pub fn try_new(value: T) -> Result<ThinBox<T>, AllocError> { unimplemented!() }

  /// Use `std::boxed::ThinBox::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
