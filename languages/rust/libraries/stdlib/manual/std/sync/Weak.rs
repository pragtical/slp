use std::sync::Weak;

/// Weak is a version of Arc that holds a non-owning reference to the managed allocation.
impl Weak {

  /// Returns a reference to the underlying allocator.
  pub fn allocator(&self) -> &A { unimplemented!() }

  /// Returns a raw pointer to the object T pointed to by this Weak<T>.
  pub fn as_ptr(&self) -> *const T { unimplemented!() }

  /// Use `std::sync::Weak::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::sync::Weak::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Makes a clone of the Weak pointer that points to the same allocation.
  pub fn clone(&self) -> Weak<T, A> { unimplemented!() }

  /// Use `std::sync::Weak::clone_from(&mut self, source: &Self)` to obtain `()`.
  pub fn clone_from(&mut self, source: &Self) -> () { unimplemented!() }

  /// Use `std::sync::Weak::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `std::sync::Weak::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Constructs a new Weak<T>, without allocating memory. Calling upgrade on the return value always gives None.
  pub fn default() -> Weak<T> { unimplemented!() }

  /// Drops the Weak pointer.
  pub fn drop(&mut self) -> () { unimplemented!() }

  /// Use `std::sync::Weak::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Returns the argument unchanged.
  pub fn from(t: T) -> T { unimplemented!() }

  /// Converts a raw pointer previously created by into_raw back into Weak<T>.
  pub fn from_raw(ptr: *const T) -> Weak<T> { unimplemented!() }

  /// Converts a raw pointer previously created by into_raw back into Weak<T> in the provided allocator.
  pub fn from_raw_in(ptr: *const T, alloc: A) -> Weak<T, A> { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Consumes the Weak<T> and turns it into a raw pointer.
  pub fn into_raw(self) -> *const T { unimplemented!() }

  /// Consumes the Weak<T>, returning the wrapped pointer and allocator.
  pub fn into_raw_with_allocator(self) -> (*const T, A) { unimplemented!() }

  /// Constructs a new Weak<T>, without allocating any memory. Calling upgrade on the return value always gives None.
  pub fn new() -> Weak<T> { unimplemented!() }

  /// Constructs a new Weak<T, A>, without allocating any memory, technically in the provided allocator. Calling upgrade on the return value always gives None.
  pub fn new_in(alloc: A) -> Weak<T, A> { unimplemented!() }

  /// Use `std::sync::Weak::pin_drop(self: Pin<&mut Self>)` to obtain `()`.
  pub fn pin_drop(self: Pin<&mut Self>) -> () { unimplemented!() }

  /// Returns true if the two Weaks point to the same allocation similar to ptr::eq, or if both don’t point to any allocation (because they were created with Weak::new()). However, this function ignores the metadata of dyn Trait pointers.
  pub fn ptr_eq(&self, other: &Weak<T, A>) -> bool { unimplemented!() }

  /// Gets the number of strong (Arc) pointers pointing to this allocation.
  pub fn strong_count(&self) -> usize { unimplemented!() }

  /// Use `std::sync::Weak::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Use `std::sync::Weak::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::sync::Weak::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::sync::Weak::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

  /// Attempts to upgrade the Weak pointer to an Arc, delaying dropping of the inner value if successful.
  pub fn upgrade(&self) -> Option<Arc<T, A>>where A: AllocatorClone, { unimplemented!() }

  /// Gets an approximation of the number of Weak pointers pointing to this allocation.
  pub fn weak_count(&self) -> usize { unimplemented!() }

}
