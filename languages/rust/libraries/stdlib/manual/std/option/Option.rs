use std::option::Option;

/// The Option type. See the module level documentation for more.
impl Option {

  /// Returns None if the option is None, otherwise returns optb.
  pub fn and(self, optb: Option<U>) -> Option<U> { unimplemented!() }

  /// Returns None if the option is None, otherwise calls f with the wrapped value and returns the result.
  pub fn and_then(self, f: F) -> Option<U>where F: FnOnce(T) -> Option<U>, { unimplemented!() }

  /// Converts from Option<T> (or &Option<T>) to Option<&T::Target>.
  pub fn as_deref(&self) -> Option<&<T as Deref>::Target>where T: Deref, { unimplemented!() }

  /// Converts from Option<T> (or &mut Option<T>) to Option<&mut T::Target>.
  pub fn as_deref_mut(&mut self) -> Option<&mut <T as Deref>::Target>where T: DerefMut, { unimplemented!() }

  /// Converts from &mut Option<T> to Option<&mut T>.
  pub fn as_mut(&mut self) -> Option<&mut T> { unimplemented!() }

  /// Returns a mutable slice of the contained value, if any. If this is None, an empty slice is returned. This can be useful to have a single type of iterator over an Option or slice.
  pub fn as_mut_slice(&mut self) -> &mut [T] { unimplemented!() }

  /// Converts from Pin<&mut Option<T>> to Option<Pin<&mut T>>.
  pub fn as_pin_mut(self: Pin<&mut Option<T>>) -> Option<Pin<&mut T>> { unimplemented!() }

  /// Converts from Pin<&Option<T>> to Option<Pin<&T>>.
  pub fn as_pin_ref(self: Pin<&Option<T>>) -> Option<Pin<&T>> { unimplemented!() }

  /// Converts from &Option<T> to Option<&T>.
  pub fn as_ref(&self) -> Option<&T> { unimplemented!() }

  /// Returns a slice of the contained value, if any. If this is None, an empty slice is returned. This can be useful to have a single type of iterator over an Option or slice.
  pub fn as_slice(&self) -> &[T] { unimplemented!() }

  /// Use `std::option::Option::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::option::Option::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::option::Option::branch( self, )` to obtain `ControlFlow<<Option<T> as Try>::Residual, <Option<T> as Try>::Output>`.
  pub fn branch( self, ) -> ControlFlow<<Option<T> as Try>::Residual, <Option<T> as Try>::Output> { unimplemented!() }

  /// Use `std::option::Option::clamp(self, min: Self, max: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn clamp(self, min: Self, max: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::option::Option::clamp_to(self, range: R)` to obtain `Selfwhere Self: Sized, R: ClampBounds<Self>,`.
  pub fn clamp_to(self, range: R) -> Selfwhere Self: Sized, R: ClampBounds<Self>, { unimplemented!() }

  /// Use `std::option::Option::clone(&self)` to obtain `Option<T>`.
  pub fn clone(&self) -> Option<T> { unimplemented!() }

  /// Use `std::option::Option::clone_from(&mut self, source: &Option<T>)` to obtain `()`.
  pub fn clone_from(&mut self, source: &Option<T>) -> () { unimplemented!() }

  /// Use `std::option::Option::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `std::option::Option::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Maps an Option<&T> to an Option<T> by cloning the contents of the option.
  pub fn cloned(self) -> Option<T>where T: Clone, { unimplemented!() }

  /// Use `std::option::Option::cmp(&self, other: &Option<T>)` to obtain `Ordering`.
  pub fn cmp(&self, other: &Option<T>) -> Ordering { unimplemented!() }

  /// Maps an Option<&T> to an Option<T> by copying the contents of the option.
  pub fn copied(self) -> Option<T>where T: Copy, { unimplemented!() }

  /// Returns None.
  pub fn default() -> Option<T> { unimplemented!() }

  /// Use `std::option::Option::eq(&self, other: &Option<T>)` to obtain `bool`.
  pub fn eq(&self, other: &Option<T>) -> bool { unimplemented!() }

  /// Returns the contained Some value, consuming the self value.
  pub fn expect(self, msg: &str) -> T { unimplemented!() }

  /// Returns None if the option is None, otherwise calls predicate with the wrapped value and returns:
  pub fn filter(self, predicate: P) -> Option<T>where P: FnOnce(&T) -> bool, { unimplemented!() }

  /// Converts from Option<Option<T>> to Option<T>.
  pub fn flatten(self) -> Option<T> { unimplemented!() }

  /// Converts from Option<&mut Option<T>> to Option<&mut T>.
  pub fn flatten_mut(self) -> Option<&'a mut T> { unimplemented!() }

  /// Converts from Option<&Option<T>> to Option<&T>.
  pub fn flatten_ref(self) -> Option<&'a T> { unimplemented!() }

  /// Use `std::option::Option::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Converts from &Option<T> to Option<&T>.
  pub fn from(o: &'a Option<T>) -> Option<&'a T> { unimplemented!() }

  /// Takes each element in the Iterator: if it is None, no further elements are taken, and the None is returned. Should no None occur, a container of type V containing the values of each Option is returned.
  pub fn from_iter(iter: I) -> Option<V>where I: IntoIterator<Item = Option<T>>, { unimplemented!() }

  /// Use `std::option::Option::from_output(output: <Option<T> as Try>::Output)` to obtain `Option<T>`.
  pub fn from_output(output: <Option<T> as Try>::Output) -> Option<T> { unimplemented!() }

  /// Use `std::option::Option::from_residual(residual: Option<!>)` to obtain `Option<T>`.
  pub fn from_residual(residual: Option<!>) -> Option<T> { unimplemented!() }

  /// Use `std::option::Option::ge(&self, other: &Rhs)` to obtain `bool`.
  pub fn ge(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Inserts value into the option if it is None, then returns a mutable reference to the contained value.
  pub fn get_or_insert(&mut self, value: T) -> &mut T { unimplemented!() }

  /// Inserts the default value into the option if it is None, then returns a mutable reference to the contained value.
  pub fn get_or_insert_default(&mut self) -> &mut Twhere T: Default, { unimplemented!() }

  /// Inserts a value computed from f into the option if it is None, then returns a mutable reference to the contained value.
  pub fn get_or_insert_with(&mut self, f: F) -> &mut Twhere F: FnOnce() -> T, { unimplemented!() }

  /// If the option is None, calls the closure and inserts its output if successful.
  pub fn get_or_try_insert_with( &'a mut self, f: F, ) -> <<R as Try>::Residual as Residual<&'a mut T>>::TryTypewhere F: FnOnce() -> R, R: Try<Output = T>, <R as Try>::Residual: Residual<&'a mut T>, { unimplemented!() }

  /// Use `std::option::Option::gt(&self, other: &Rhs)` to obtain `bool`.
  pub fn gt(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::option::Option::hash(&self, state: &mut __H)` to obtain `()`.
  pub fn hash(&self, state: &mut __H) -> () { unimplemented!() }

  /// Use `std::option::Option::hash_slice(data: &[Self], state: &mut H)` to obtain `()`.
  pub fn hash_slice(data: &[Self], state: &mut H) -> () { unimplemented!() }

  /// Inserts value into the option, then returns a mutable reference to it.
  pub fn insert(&mut self, value: T) -> &mut T { unimplemented!() }

  /// Calls a function with a reference to the contained value if Some.
  pub fn inspect(self, f: F) -> Option<T>where F: FnOnce(&T), { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Transforms an optional iterator into an iterator.
  pub fn into_flat_iter(self) -> OptionFlatten<<T as IntoIterator>::IntoIter> ⓘ { unimplemented!() }

  /// Returns a consuming iterator over the possibly contained value.
  pub fn into_iter(self) -> IntoIter<T> ⓘ { unimplemented!() }

  /// Returns true if the option is a None value.
  pub fn is_none(&self) -> bool { unimplemented!() }

  /// Returns true if the option is a None or the value inside of it matches a predicate.
  pub fn is_none_or(self, f: impl FnOnce(T) -> bool) -> bool { unimplemented!() }

  /// Returns true if the option is a Some value.
  pub fn is_some(&self) -> bool { unimplemented!() }

  /// Returns true if the option is a Some and the value inside of it matches a predicate.
  pub fn is_some_and(self, f: impl FnOnce(T) -> bool) -> bool { unimplemented!() }

  /// Returns an iterator over the possibly contained value.
  pub fn iter(&self) -> Iter<'_, T> ⓘ { unimplemented!() }

  /// Returns a mutable iterator over the possibly contained value.
  pub fn iter_mut(&mut self) -> IterMut<'_, T> ⓘ { unimplemented!() }

  /// Use `std::option::Option::le(&self, other: &Rhs)` to obtain `bool`.
  pub fn le(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::option::Option::lt(&self, other: &Rhs)` to obtain `bool`.
  pub fn lt(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Maps an Option<T> to Option<U> by applying a function to a contained value (if Some) or returns None (if None).
  pub fn map(self, f: F) -> Option<U>where F: FnOnce(T) -> U, { unimplemented!() }

  /// Returns the provided default result (if none), or applies a function to the contained value (if any).
  pub fn map_or(self, default: U, f: F) -> Uwhere F: FnOnce(T) -> U, { unimplemented!() }

  /// Maps an Option<T> to a U by applying function f to the contained value if the option is Some, otherwise if None, returns the default value for the type U.
  pub fn map_or_default(self, f: F) -> Uwhere U: Default, F: FnOnce(T) -> U, { unimplemented!() }

  /// Computes a default function result (if none), or applies a different function to the contained value (if any).
  pub fn map_or_else(self, default: D, f: F) -> Uwhere D: FnOnce() -> U, F: FnOnce(T) -> U, { unimplemented!() }

  /// Use `std::option::Option::max(self, other: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn max(self, other: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::option::Option::min(self, other: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn min(self, other: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::option::Option::ne(&self, other: &Rhs)` to obtain `bool`.
  pub fn ne(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Transforms the Option<T> into a Result<T, E>, mapping Some(v) to Ok(v) and None to Err(err).
  pub fn ok_or(self, err: E) -> Result<T, E> { unimplemented!() }

  /// Transforms the Option<T> into a Result<T, E>, mapping Some(v) to Ok(v) and None to Err(err()).
  pub fn ok_or_else(self, err: F) -> Result<T, E>where F: FnOnce() -> E, { unimplemented!() }

  /// Returns the option if it contains a value, otherwise returns optb.
  pub fn or(self, optb: Option<T>) -> Option<T> { unimplemented!() }

  /// Returns the option if it contains a value, otherwise calls f and returns the result.
  pub fn or_else(self, f: F) -> Option<T>where F: FnOnce() -> Option<T>, { unimplemented!() }

  /// See the documentation for details. None always compares less than any Some
  pub fn partial_cmp(&self, other: &Option<T>) -> Option<Ordering> { unimplemented!() }

  /// Takes each element in the Iterator: if it is a None, no further elements are taken, and the None is returned. Should no None occur, the product of all elements is returned.
  pub fn product(iter: I) -> Option<T>where I: Iterator<Item = Option<U>>, { unimplemented!() }

  /// Reduces two options into one, using the provided function if both are Some.
  pub fn reduce(self, other: Option<U>, f: F) -> Option<R>where T: Into<R>, U: Into<R>, F: FnOnce(T, U) -> R, { unimplemented!() }

  /// Replaces the actual value in the option by the value given in parameter, returning the old value if present, leaving a Some in its place without deinitializing either one.
  pub fn replace(&mut self, value: T) -> Option<T> { unimplemented!() }

  /// Takes each element in the Iterator: if it is a None, no further elements are taken, and the None is returned. Should no None occur, the sum of all elements is returned.
  pub fn sum(iter: I) -> Option<T>where I: Iterator<Item = Option<U>>, { unimplemented!() }

  /// Takes the value out of the option, leaving a None in its place.
  pub fn take(&mut self) -> Option<T> { unimplemented!() }

  /// Takes the value out of the option, but only if the predicate evaluates to true on a mutable reference to the value.
  pub fn take_if(&mut self, predicate: P) -> Option<T>where P: FnOnce(&mut T) -> bool, { unimplemented!() }

  /// Use `std::option::Option::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Transposes an Option of a Result into a Result of an Option.
  pub fn transpose(self) -> Result<Option<T>, E> { unimplemented!() }

  /// Use `std::option::Option::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::option::Option::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::option::Option::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

  /// Returns the contained Some value, consuming the self value.
  pub fn unwrap(self) -> T { unimplemented!() }

  /// Returns the contained Some value or a provided default.
  pub fn unwrap_or(self, default: T) -> T { unimplemented!() }

  /// Returns the contained Some value or a default.
  pub fn unwrap_or_default(self) -> Twhere T: Default, { unimplemented!() }

  /// Returns the contained Some value or computes it from a closure.
  pub fn unwrap_or_else(self, f: F) -> Twhere F: FnOnce() -> T, { unimplemented!() }

  /// Returns the contained Some value, consuming the self value, without checking that the value is not None.
  pub fn unwrap_unchecked(self) -> T { unimplemented!() }

  /// Unzips an option containing a tuple of two options.
  pub fn unzip(self) -> (Option<T>, Option<U>) { unimplemented!() }

  /// Returns Some if exactly one of self, optb is Some, otherwise returns None.
  pub fn xor(self, optb: Option<T>) -> Option<T> { unimplemented!() }

  /// Makes a tuple of the value in self and the value in another Option.
  pub fn zip(self, other: Option<U>) -> Option<(T, U)> { unimplemented!() }

  /// Combines the value in self with the value in another Option, using the function f.
  pub fn zip_with(self, other: Option<U>, f: F) -> Option<R>where F: FnOnce(T, U) -> R, { unimplemented!() }

}
