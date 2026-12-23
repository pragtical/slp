use std::pin::UnsafePinned;

/// This type provides a way to entirely opt-out of typical aliasing rules; specifically, &mut UnsafePinned<T> is not guaranteed to be a unique pointer. This also subsumes the effects of UnsafeCell, i.e., &UnsafePinned<T> may point to data that is being mutated.
impl UnsafePinned {

  /// Use `std::pin::UnsafePinned::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::pin::UnsafePinned::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Creates an UnsafePinned, with the Default value for T.
  pub fn default() -> UnsafePinned<T> { unimplemented!() }

  /// Use `std::pin::UnsafePinned::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Creates a new UnsafePinned<T> containing the given value.
  pub fn from(value: T) -> UnsafePinned<T> { unimplemented!() }

  /// Get mutable access to the contents of a shared UnsafePinned.
  pub fn get(&self) -> *mut T { unimplemented!() }

  /// Get read-write access to the contents of a pinned UnsafePinned.
  pub fn get_mut_pinned(self: Pin<&mut UnsafePinned<T>>) -> *mut T { unimplemented!() }

  /// Get read-write access to the contents of an UnsafePinned.
  pub fn get_mut_unchecked(&mut self) -> *mut T { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Unwraps the value, consuming this UnsafePinned.
  pub fn into_inner(self) -> T { unimplemented!() }

  /// Constructs a new instance of UnsafePinned which will wrap the specified value.
  pub fn new(value: T) -> UnsafePinned<T> { unimplemented!() }

  /// Gets an immutable pointer to the wrapped value.
  pub fn raw_get(this: *const UnsafePinned<T>) -> *mut T { unimplemented!() }

  /// Gets a mutable pointer to the wrapped value.
  pub fn raw_get_mut(this: *mut UnsafePinned<T>) -> *mut T { unimplemented!() }

  /// Use `std::pin::UnsafePinned::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::pin::UnsafePinned::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::pin::UnsafePinned::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
