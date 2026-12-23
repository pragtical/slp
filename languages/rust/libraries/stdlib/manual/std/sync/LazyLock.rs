use std::sync::LazyLock;

/// A value which is initialized on the first access.
impl LazyLock {

  /// Use `std::sync::LazyLock::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::sync::LazyLock::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Creates a new lazy value using Default as the initializing function.
  pub fn default() -> LazyLock<T> { unimplemented!() }

  /// Dereferences the value.
  pub fn deref(&self) -> &T { unimplemented!() }

  /// If the initialization closure panics (the one that is passed to the new() method), the panic is propagated to the caller, and the lock becomes poisoned. This will cause all future accesses of the lock (via force() or a dereference) to panic.
  pub fn deref_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::sync::LazyLock::drop(&mut self)` to obtain `()`.
  pub fn drop(&mut self) -> () { unimplemented!() }

  /// Use `std::sync::LazyLock::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result { unimplemented!() }

  /// Forces the evaluation of this lazy value and returns a reference to result. This is equivalent to the Deref impl, but is explicit.
  pub fn force(this: &LazyLock<T, F>) -> &T { unimplemented!() }

  /// Forces the evaluation of this lazy value and returns a mutable reference to the result.
  pub fn force_mut(this: &mut LazyLock<T, F>) -> &mut T { unimplemented!() }

  /// Constructs a LazyLock that starts already initialized with the provided value.
  pub fn from(value: T) -> Self { unimplemented!() }

  /// Returns a reference to the value if initialized. Otherwise (if uninitialized or poisoned), returns None.
  pub fn get(this: &LazyLock<T, F>) -> Option<&T> { unimplemented!() }

  /// Returns a mutable reference to the value if initialized. Otherwise (if uninitialized or poisoned), returns None.
  pub fn get_mut(this: &mut LazyLock<T, F>) -> Option<&mut T> { unimplemented!() }

  /// Returns a shared reference to the value stored in the LazyLock without checking whether it has been initialized.
  pub fn get_unchecked(this: &LazyLock<T, F>) -> &T { unimplemented!() }

  /// Returns a mutable reference to the value stored in the LazyLock without checking whether it has been initialized.
  pub fn get_unchecked_mut(this: &mut LazyLock<T, F>) -> &mut T { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Consumes this LazyLock returning the stored value.
  pub fn into_inner(this: Self) -> Result<T, F> { unimplemented!() }

  /// Creates a new lazy value with the given initializing function.
  pub fn new(f: F) -> LazyLock<T, F> { unimplemented!() }

  /// Use `std::sync::LazyLock::pin_drop(self: Pin<&mut Self>)` to obtain `()`.
  pub fn pin_drop(self: Pin<&mut Self>) -> () { unimplemented!() }

  /// Use `std::sync::LazyLock::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::sync::LazyLock::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::sync::LazyLock::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
