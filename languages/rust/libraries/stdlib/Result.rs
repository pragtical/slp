/// Success or failure represented by `Ok(value)` or `Err(error)`. Use `?` to propagate
/// errors.
impl Result {

  /// Returns `true` if the result is [`Ok`].
  pub fn is_ok(&self) -> bool { unimplemented!() }

  /// Returns `true` if the result is [`Ok`] and the value inside of it matches a predicate.
  pub fn is_ok_and(self, f: F) -> bool { unimplemented!() }

  /// Returns `true` if the result is [`Err`].
  pub fn is_err(&self) -> bool { unimplemented!() }

  /// Returns `true` if the result is [`Err`] and the value inside of it matches a predicate.
  pub fn is_err_and(self, f: F) -> bool { unimplemented!() }

  /// Converts from `Result<T, E>` to [`Option<T>`].
  pub fn ok(self) -> Option<T> { unimplemented!() }

  /// Converts from `Result<T, E>` to [`Option<E>`].
  pub fn err(self) -> Option<E> { unimplemented!() }

  /// Converts from `&Result<T, E>` to `Result<&T, &E>`.
  pub fn as_ref(&self) -> Result<&T, &E> { unimplemented!() }

  /// Converts from `&mut Result<T, E>` to `Result<&mut T, &mut E>`.
  pub fn as_mut(&mut self) -> Result<&mut T, &mut E> { unimplemented!() }

  /// Maps a `Result<T, E>` to `Result<U, E>` by applying a function to a contained [`Ok`] value, leaving an [`Err`] value untouched.
  pub fn map(self, op: F) -> Result<U, E> { unimplemented!() }

  /// Returns the provided default (if [`Err`]), or applies a function to the contained value (if [`Ok`]).
  pub fn map_or(self, default: U, f: F) -> U { unimplemented!() }

  /// Maps a `Result<T, E>` to `U` by applying fallback function `default` to a contained [`Err`] value, or function `f` to a contained [`Ok`] value.
  pub fn map_or_else(self, default: D, f: F) -> U { unimplemented!() }

  /// Maps a `Result<T, E>` to a `U` by applying function `f` to the contained value if the result is [`Ok`], otherwise if [`Err`], returns the [default value] for the type `U`.
  pub fn map_or_default(self, f: F) -> U { unimplemented!() }

  /// Maps a `Result<T, E>` to `Result<T, F>` by applying a function to a contained [`Err`] value, leaving an [`Ok`] value untouched.
  pub fn map_err(self, op: O) -> Result<T, F> { unimplemented!() }

  /// Calls a function with a reference to the contained value if [`Ok`].
  pub fn inspect(self, f: F) -> Result { unimplemented!() }

  /// Calls a function with a reference to the contained value if [`Err`].
  pub fn inspect_err(self, f: F) -> Result { unimplemented!() }

  /// Converts from `Result<T, E>` (or `&Result<T, E>`) to `Result<&<T as Deref>::Target, &E>`.
  pub fn as_deref(&self) -> Result<&T::Target, &E> { unimplemented!() }

  /// Converts from `Result<T, E>` (or `&mut Result<T, E>`) to `Result<&mut <T as DerefMut>::Target, &mut E>`.
  pub fn as_deref_mut(&mut self) -> Result<&mut T::Target, &mut E> { unimplemented!() }

  /// Returns an iterator over the possibly contained value.
  pub fn iter(&self) -> Iter<'_, T> { unimplemented!() }

  /// Returns a mutable iterator over the possibly contained value.
  pub fn iter_mut(&mut self) -> IterMut<'_, T> { unimplemented!() }

  /// Returns the contained [`Ok`] value, consuming the `self` value.
  pub fn expect(self, msg: &str) -> T { unimplemented!() }

  /// Returns the contained [`Ok`] value, consuming the `self` value.
  pub fn unwrap(self) -> T { unimplemented!() }

  /// Returns the contained [`Ok`] value or a default
  pub fn unwrap_or_default(self) -> T { unimplemented!() }

  /// Returns the contained [`Err`] value, consuming the `self` value.
  pub fn expect_err(self, msg: &str) -> E { unimplemented!() }

  /// Returns the contained [`Err`] value, consuming the `self` value.
  pub fn unwrap_err(self) -> E { unimplemented!() }

  /// Returns `res` if the result is [`Ok`], otherwise returns the [`Err`] value of `self`.
  pub fn and(self, res: Result<U, E>) -> Result<U, E> { unimplemented!() }

  /// Calls `op` if the result is [`Ok`], otherwise returns the [`Err`] value of `self`.
  pub fn and_then(self, op: F) -> Result<U, E> { unimplemented!() }

  /// Returns `res` if the result is [`Err`], otherwise returns the [`Ok`] value of `self`.
  pub fn or(self, res: Result<T, F>) -> Result<T, F> { unimplemented!() }

  /// Calls `op` if the result is [`Err`], otherwise returns the [`Ok`] value of `self`.
  pub fn or_else(self, op: O) -> Result<T, F> { unimplemented!() }

  /// Returns the contained [`Ok`] value or a provided default.
  pub fn unwrap_or(self, default: T) -> T { unimplemented!() }

  /// Returns the contained [`Ok`] value or computes it from a closure.
  pub fn unwrap_or_else(self, op: F) -> T { unimplemented!() }

  /// Maps a `Result<&T, E>` to a `Result<T, E>` by copying the contents of the `Ok` part.
  pub fn copied(self) -> Result<T, E> { unimplemented!() }

  /// Maps a `Result<&T, E>` to a `Result<T, E>` by cloning the contents of the `Ok` part.
  pub fn cloned(self) -> Result<T, E> { unimplemented!() }

  /// Maps a `Result<&T, E>` to a `Result<T, E>` by copying the contents of the `Ok` part.
  pub fn copied(self) -> Result<T, E> { unimplemented!() }

  /// Maps a `Result<&T, E>` to a `Result<T, E>` by cloning the contents of the `Ok` part.
  pub fn cloned(self) -> Result<T, E> { unimplemented!() }

  /// Transposes a `Result` of an `Option` into an `Option` of a `Result`.
  pub fn transpose(self) -> Option<Result<T, E>> { unimplemented!() }

  /// Converts from `Result<Result<T, E>, E>` to `Result<T, E>`
  pub fn flatten(self) -> Result<T, E> { unimplemented!() }
}
