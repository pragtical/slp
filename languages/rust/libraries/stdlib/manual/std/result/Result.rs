use std::result::Result;

/// Result is a type that represents either success (Ok) or failure (Err).
impl Result {

  /// Returns res if the result is Ok, otherwise returns the Err value of self.
  pub fn and(self, res: Result<U, E>) -> Result<U, E> { unimplemented!() }

  /// Calls op if the result is Ok, otherwise returns the Err value of self.
  pub fn and_then(self, op: F) -> Result<U, E>where F: FnOnce(T) -> Result<U, E>, { unimplemented!() }

  /// Converts from Result<T, E> (or &Result<T, E>) to Result<&<T as Deref>::Target, &E>.
  pub fn as_deref(&self) -> Result<&<T as Deref>::Target, &E>where T: Deref, { unimplemented!() }

  /// Converts from Result<T, E> (or &mut Result<T, E>) to Result<&mut <T as DerefMut>::Target, &mut E>.
  pub fn as_deref_mut(&mut self) -> Result<&mut <T as Deref>::Target, &mut E>where T: DerefMut, { unimplemented!() }

  /// Converts from &mut Result<T, E> to Result<&mut T, &mut E>.
  pub fn as_mut(&mut self) -> Result<&mut T, &mut E> { unimplemented!() }

  /// Converts from &Result<T, E> to Result<&T, &E>.
  pub fn as_ref(&self) -> Result<&T, &E> { unimplemented!() }

  /// Use `std::result::Result::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::result::Result::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::result::Result::branch( self, )` to obtain `ControlFlow<<Result<T, E> as Try>::Residual, <Result<T, E> as Try>::Output>`.
  pub fn branch( self, ) -> ControlFlow<<Result<T, E> as Try>::Residual, <Result<T, E> as Try>::Output> { unimplemented!() }

  /// Use `std::result::Result::clamp(self, min: Self, max: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn clamp(self, min: Self, max: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::result::Result::clamp_to(self, range: R)` to obtain `Selfwhere Self: Sized, R: ClampBounds<Self>,`.
  pub fn clamp_to(self, range: R) -> Selfwhere Self: Sized, R: ClampBounds<Self>, { unimplemented!() }

  /// Use `std::result::Result::clone(&self)` to obtain `Result<T, E>`.
  pub fn clone(&self) -> Result<T, E> { unimplemented!() }

  /// Use `std::result::Result::clone_from(&mut self, source: &Result<T, E>)` to obtain `()`.
  pub fn clone_from(&mut self, source: &Result<T, E>) -> () { unimplemented!() }

  /// Use `std::result::Result::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `std::result::Result::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Maps a Result<&T, E> to a Result<T, E> by cloning the contents of the Ok part.
  pub fn cloned(self) -> Result<T, E>where T: Clone, { unimplemented!() }

  /// Use `std::result::Result::cmp(&self, other: &Result<T, E>)` to obtain `Ordering`.
  pub fn cmp(&self, other: &Result<T, E>) -> Ordering { unimplemented!() }

  /// Maps a Result<&T, E> to a Result<T, E> by copying the contents of the Ok part.
  pub fn copied(self) -> Result<T, E>where T: Copy, { unimplemented!() }

  /// Use `std::result::Result::eq(&self, other: &Result<T, E>)` to obtain `bool`.
  pub fn eq(&self, other: &Result<T, E>) -> bool { unimplemented!() }

  /// Converts from Result<T, E> to Option<E>.
  pub fn err(self) -> Option<E> { unimplemented!() }

  /// Returns the contained Ok value, consuming the self value.
  pub fn expect(self, msg: &str) -> Twhere E: Debug, { unimplemented!() }

  /// Returns the contained Err value, consuming the self value.
  pub fn expect_err(self, msg: &str) -> Ewhere T: Debug, { unimplemented!() }

  /// Converts from Result<Result<T, E>, E> to Result<T, E>
  pub fn flatten(self) -> Result<T, E> { unimplemented!() }

  /// Use `std::result::Result::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Returns the argument unchanged.
  pub fn from(t: T) -> T { unimplemented!() }

  /// Takes each element in the Iterator: if it is an Err, no further elements are taken, and the Err is returned. Should no Err occur, a container with the values of each Result is returned.
  pub fn from_iter(iter: I) -> Result<V, E>where I: IntoIterator<Item = Result<T, E>>, { unimplemented!() }

  /// Use `std::result::Result::from_output(output: <Result<T, E> as Try>::Output)` to obtain `Result<T, E>`.
  pub fn from_output(output: <Result<T, E> as Try>::Output) -> Result<T, E> { unimplemented!() }

  /// Use `std::result::Result::from_residual(residual: Result<!, E>)` to obtain `Result<T, F>`.
  pub fn from_residual(residual: Result<!, E>) -> Result<T, F> { unimplemented!() }

  /// Use `std::result::Result::ge(&self, other: &Rhs)` to obtain `bool`.
  pub fn ge(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::result::Result::gt(&self, other: &Rhs)` to obtain `bool`.
  pub fn gt(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::result::Result::hash(&self, state: &mut __H)` to obtain `()`.
  pub fn hash(&self, state: &mut __H) -> () { unimplemented!() }

  /// Use `std::result::Result::hash_slice(data: &[Self], state: &mut H)` to obtain `()`.
  pub fn hash_slice(data: &[Self], state: &mut H) -> () { unimplemented!() }

  /// Calls a function with a reference to the contained value if Ok.
  pub fn inspect(self, f: F) -> Result<T, E>where F: FnOnce(&T), { unimplemented!() }

  /// Calls a function with a reference to the contained value if Err.
  pub fn inspect_err(self, f: F) -> Result<T, E>where F: FnOnce(&E), { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Returns the contained Err value, but never panics.
  pub fn into_err(self) -> Ewhere T: Into<!>, { unimplemented!() }

  /// Returns a consuming iterator over the possibly contained value.
  pub fn into_iter(self) -> IntoIter<T> ⓘ { unimplemented!() }

  /// Returns the contained Ok value, but never panics.
  pub fn into_ok(self) -> Twhere E: Into<!>, { unimplemented!() }

  /// Returns true if the result is Err.
  pub fn is_err(&self) -> bool { unimplemented!() }

  /// Returns true if the result is Err and the value inside of it matches a predicate.
  pub fn is_err_and(self, f: F) -> boolwhere F: FnOnce(E) -> bool, { unimplemented!() }

  /// Returns true if the result is Ok.
  pub fn is_ok(&self) -> bool { unimplemented!() }

  /// Returns true if the result is Ok and the value inside of it matches a predicate.
  pub fn is_ok_and(self, f: F) -> boolwhere F: FnOnce(T) -> bool, { unimplemented!() }

  /// Returns an iterator over the possibly contained value.
  pub fn iter(&self) -> Iter<'_, T> ⓘ { unimplemented!() }

  /// Returns a mutable iterator over the possibly contained value.
  pub fn iter_mut(&mut self) -> IterMut<'_, T> ⓘ { unimplemented!() }

  /// Use `std::result::Result::le(&self, other: &Rhs)` to obtain `bool`.
  pub fn le(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::result::Result::lt(&self, other: &Rhs)` to obtain `bool`.
  pub fn lt(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Maps a Result<T, E> to Result<U, E> by applying a function to a contained Ok value, leaving an Err value untouched.
  pub fn map(self, op: F) -> Result<U, E>where F: FnOnce(T) -> U, { unimplemented!() }

  /// Maps a Result<T, E> to Result<T, F> by applying a function to a contained Err value, leaving an Ok value untouched.
  pub fn map_err(self, op: O) -> Result<T, F>where O: FnOnce(E) -> F, { unimplemented!() }

  /// Returns the provided default (if Err), or applies a function to the contained value (if Ok).
  pub fn map_or(self, default: U, f: F) -> Uwhere F: FnOnce(T) -> U, { unimplemented!() }

  /// Maps a Result<T, E> to a U by applying function f to the contained value if the result is Ok, otherwise if Err, returns the default value for the type U.
  pub fn map_or_default(self, f: F) -> Uwhere F: FnOnce(T) -> U, U: Default, { unimplemented!() }

  /// Maps a Result<T, E> to U by applying fallback function default to a contained Err value, or function f to a contained Ok value.
  pub fn map_or_else(self, default: D, f: F) -> Uwhere D: FnOnce(E) -> U, F: FnOnce(T) -> U, { unimplemented!() }

  /// Use `std::result::Result::max(self, other: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn max(self, other: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::result::Result::min(self, other: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn min(self, other: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::result::Result::ne(&self, other: &Rhs)` to obtain `bool`.
  pub fn ne(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Converts from Result<T, E> to Option<T>.
  pub fn ok(self) -> Option<T> { unimplemented!() }

  /// Returns res if the result is Err, otherwise returns the Ok value of self.
  pub fn or(self, res: Result<T, F>) -> Result<T, F> { unimplemented!() }

  /// Calls op if the result is Err, otherwise returns the Ok value of self.
  pub fn or_else(self, op: O) -> Result<T, F>where O: FnOnce(E) -> Result<T, F>, { unimplemented!() }

  /// Use `std::result::Result::partial_cmp(&self, other: &Result<T, E>)` to obtain `Option<Ordering>`.
  pub fn partial_cmp(&self, other: &Result<T, E>) -> Option<Ordering> { unimplemented!() }

  /// Takes each element in the Iterator: if it is an Err, no further elements are taken, and the Err is returned. Should no Err occur, the product of all elements is returned.
  pub fn product(iter: I) -> Result<T, E>where I: Iterator<Item = Result<U, E>>, { unimplemented!() }

  /// Use `std::result::Result::report(self)` to obtain `ExitCode`.
  pub fn report(self) -> ExitCode { unimplemented!() }

  /// Takes each element in the Iterator: if it is an Err, no further elements are taken, and the Err is returned. Should no Err occur, the sum of all elements is returned.
  pub fn sum(iter: I) -> Result<T, E>where I: Iterator<Item = Result<U, E>>, { unimplemented!() }

  /// Use `std::result::Result::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Transposes a Result of an Option into an Option of a Result.
  pub fn transpose(self) -> Option<Result<T, E>> { unimplemented!() }

  /// Use `std::result::Result::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::result::Result::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::result::Result::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

  /// Returns the contained Ok value, consuming the self value.
  pub fn unwrap(self) -> Twhere E: Debug, { unimplemented!() }

  /// Returns the contained Err value, consuming the self value.
  pub fn unwrap_err(self) -> Ewhere T: Debug, { unimplemented!() }

  /// Returns the contained Err value, consuming the self value, without checking that the value is not an Ok.
  pub fn unwrap_err_unchecked(self) -> E { unimplemented!() }

  /// Returns the contained Ok value or a provided default.
  pub fn unwrap_or(self, default: T) -> T { unimplemented!() }

  /// Returns the contained Ok value or a default
  pub fn unwrap_or_default(self) -> Twhere T: Default, { unimplemented!() }

  /// Returns the contained Ok value or computes it from a closure.
  pub fn unwrap_or_else(self, op: F) -> Twhere F: FnOnce(E) -> T, { unimplemented!() }

  /// Returns the contained Ok value, consuming the self value, without checking that the value is not an Err.
  pub fn unwrap_unchecked(self) -> T { unimplemented!() }

}
