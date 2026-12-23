/// A value that may be absent. Match `Some(value)` and `None`, or choose a fallback with
/// `unwrap_or`.
impl Option {

  /// Returns `true` if the option is a [`Some`] value.
  pub fn is_some(&self) -> bool { unimplemented!() }

  /// Returns `true` if the option is a [`Some`] and the value inside of it matches a predicate.
  pub fn is_some_and(self, f: impl [const] FnOnce(T) -> bool + [const] Destruct) -> bool { unimplemented!() }
  /// Test whether the optional is empty. Use `if let Some(value)` to borrow or extract an
  /// existing value.
  pub fn is_none(&self) -> bool { unimplemented!() }

  /// Returns `true` if the option is a [`None`] or the value inside of it matches a predicate.
  pub fn is_none_or(self, f: impl [const] FnOnce(T) -> bool + [const] Destruct) -> bool { unimplemented!() }

  /// Converts from `&Option<T>` to `Option<&T>`.
  pub fn as_ref(&self) -> Option<&T> { unimplemented!() }

  /// Converts from `&mut Option<T>` to `Option<&mut T>`.
  pub fn as_mut(&mut self) -> Option<&mut T> { unimplemented!() }

  /// Converts from <code>[Pin]<[&]Option\<T>></code> to <code>Option<[Pin]<[&]T>></code>.
  pub fn as_pin_ref(self: Pin<&Self>) -> Option<Pin<&T>> { unimplemented!() }

  /// Converts from <code>[Pin]<[&mut] Option\<T>></code> to <code>Option<[Pin]<[&mut] T>></code>.
  pub fn as_pin_mut(self: Pin<&mut Self>) -> Option<Pin<&mut T>> { unimplemented!() }

  /// Returns a slice of the contained value, if any. If this is `None`, an empty slice is returned. This can be useful to have a single type of iterator over an `Option` or slice.
  pub fn as_slice(&self) -> &[T] { unimplemented!() }

  /// Returns a mutable slice of the contained value, if any. If this is `None`, an empty slice is returned. This can be useful to have a single type of iterator over an `Option` or slice.
  pub fn as_mut_slice(&mut self) -> &mut [T] { unimplemented!() }

  /// Returns the contained [`Some`] value, consuming the `self` value.
  pub fn expect(self, msg: &str) -> T { unimplemented!() }

  /// Returns the contained [`Some`] value, consuming the `self` value.
  pub fn unwrap(self) -> T { unimplemented!() }

  /// Returns the contained [`Some`] value or a provided default.
  pub fn unwrap_or(self, default: T) -> T { unimplemented!() }

  /// Returns the contained [`Some`] value or computes it from a closure.
  pub fn unwrap_or_else(self, f: F) -> T { unimplemented!() }

  /// Returns the contained [`Some`] value or a default.
  pub fn unwrap_or_default(self) -> T { unimplemented!() }

  /// Maps an `Option<T>` to `Option<U>` by applying a function to a contained value (if `Some`) or returns `None` (if `None`).
  pub fn map(self, f: F) -> Option<U> { unimplemented!() }

  /// Calls a function with a reference to the contained value if [`Some`].
  pub fn inspect(self, f: F) -> Option { unimplemented!() }

  /// Returns the provided default result (if none), or applies a function to the contained value (if any).
  pub fn map_or(self, default: U, f: F) -> U { unimplemented!() }

  /// Computes a default function result (if none), or applies a different function to the contained value (if any).
  pub fn map_or_else(self, default: D, f: F) -> U { unimplemented!() }

  /// Maps an `Option<T>` to a `U` by applying function `f` to the contained value if the option is [`Some`], otherwise if [`None`], returns the [default value] for the type `U`.
  pub fn map_or_default(self, f: F) -> U { unimplemented!() }

  /// Transforms the `Option<T>` into a [`Result<T, E>`], mapping [`Some(v)`] to [`Ok(v)`] and [`None`] to [`Err(err)`].
  pub fn ok_or(self, err: E) -> Result<T, E> { unimplemented!() }

  /// Transforms the `Option<T>` into a [`Result<T, E>`], mapping [`Some(v)`] to [`Ok(v)`] and [`None`] to [`Err(err())`].
  pub fn ok_or_else(self, err: F) -> Result<T, E> { unimplemented!() }

  /// Converts from `Option<T>` (or `&Option<T>`) to `Option<&T::Target>`.
  pub fn as_deref(&self) -> Option<&T::Target> { unimplemented!() }

  /// Converts from `Option<T>` (or `&mut Option<T>`) to `Option<&mut T::Target>`.
  pub fn as_deref_mut(&mut self) -> Option<&mut T::Target> { unimplemented!() }

  /// Returns an iterator over the possibly contained value.
  pub fn iter(&self) -> Iter<'_, T> { unimplemented!() }

  /// Returns a mutable iterator over the possibly contained value.
  pub fn iter_mut(&mut self) -> IterMut<'_, T> { unimplemented!() }

  /// Returns [`None`] if the option is [`None`], otherwise returns `optb`.
  pub fn and(self, optb: Option<U>) -> Option<U> { unimplemented!() }

  /// Returns [`None`] if the option is [`None`], otherwise calls `f` with the wrapped value and returns the result.
  pub fn and_then(self, f: F) -> Option<U> { unimplemented!() }

  /// Returns [`None`] if the option is [`None`], otherwise calls `predicate` with the wrapped value and returns:
  pub fn filter(self, predicate: P) -> Option { unimplemented!() }

  /// Returns the option if it contains a value, otherwise returns `optb`.
  pub fn or(self, optb: Option<T>) -> Option<T> { unimplemented!() }

  /// Returns the option if it contains a value, otherwise calls `f` and returns the result.
  pub fn or_else(self, f: F) -> Option<T> { unimplemented!() }

  /// Returns [`Some`] if exactly one of `self`, `optb` is [`Some`], otherwise returns [`None`].
  pub fn xor(self, optb: Option<T>) -> Option<T> { unimplemented!() }

  /// Inserts `value` into the option, then returns a mutable reference to it.
  pub fn insert(&mut self, value: T) -> &mut T { unimplemented!() }

  /// Inserts `value` into the option if it is [`None`], then returns a mutable reference to the contained value.
  pub fn get_or_insert(&mut self, value: T) -> &mut T { unimplemented!() }

  /// Inserts the default value into the option if it is [`None`], then returns a mutable reference to the contained value.
  pub fn get_or_insert_default(&mut self) -> &mut T { unimplemented!() }

  /// Inserts a value computed from `f` into the option if it is [`None`], then returns a mutable reference to the contained value.
  pub fn get_or_insert_with(&mut self, f: F) -> &mut T { unimplemented!() }

  /// Takes the value out of the option, leaving a [`None`] in its place.
  pub fn take(&mut self) -> Option<T> { unimplemented!() }

  /// Takes the value out of the option, but only if the predicate evaluates to `true` on a mutable reference to the value.
  pub fn take_if(&mut self, predicate: P) -> Option<T> { unimplemented!() }

  /// Replaces the actual value in the option by the value given in parameter, returning the old value if present, leaving a [`Some`] in its place without deinitializing either one.
  pub fn replace(&mut self, value: T) -> Option<T> { unimplemented!() }

  /// Makes a tuple of the value in `self` and the value in another `Option`.
  pub fn zip(self, other: Option<U>) -> Option<(T, U)> { unimplemented!() }

  /// Unzips an option containing a tuple of two options.
  pub fn unzip(self) -> (Option<T>, Option<U>) { unimplemented!() }

  /// Maps an `Option<&T>` to an `Option<T>` by copying the contents of the option.
  pub fn copied(self) -> Option<T> { unimplemented!() }

  /// Maps an `Option<&T>` to an `Option<T>` by cloning the contents of the option.
  pub fn cloned(self) -> Option<T> { unimplemented!() }

  /// Maps an `Option<&T>` to an `Option<T>` by copying the contents of the option.
  pub fn copied(self) -> Option<T> { unimplemented!() }

  /// Maps an `Option<&T>` to an `Option<T>` by cloning the contents of the option.
  pub fn cloned(self) -> Option<T> { unimplemented!() }

  /// Transposes an `Option` of a [`Result`] into a [`Result`] of an `Option`.
  pub fn transpose(self) -> Result<Option<T>, E> { unimplemented!() }

  /// Converts from `Option<Option<T>>` to `Option<T>`.
  pub fn flatten(self) -> Option<T> { unimplemented!() }
}
