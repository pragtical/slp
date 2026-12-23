use std::mem::MaybeUninit;

/// A wrapper type to construct uninitialized instances of T.
impl MaybeUninit {

  /// Extracts the values from an array of MaybeUninit containers.
  pub fn array_assume_init( array: [MaybeUninit<T>; N], ) -> [T { unimplemented!() }

  /// Returns the contents of this MaybeUninit as a slice of potentially uninitialized bytes.
  pub fn as_bytes(&self) -> &[MaybeUninit<u8>] { unimplemented!() }

  /// Returns the contents of this MaybeUninit as a mutable slice of potentially uninitialized bytes.
  pub fn as_bytes_mut(&mut self) -> &mut [MaybeUninit<u8>] { unimplemented!() }

  /// Use `std::mem::MaybeUninit::as_mut(&mut self)` to obtain `&mut [MaybeUninit<T>`.
  pub fn as_mut(&mut self) -> &mut [MaybeUninit<T> { unimplemented!() }

  /// Gets a mutable pointer to the contained value. Reading from this pointer or turning it into a reference is undefined behavior unless the MaybeUninit<T> is initialized.
  pub fn as_mut_ptr(&mut self) -> *mut T { unimplemented!() }

  /// Gets a pointer to the contained value. Reading from this pointer or turning it into a reference is undefined behavior unless the MaybeUninit<T> is initialized. Writing to memory that this pointer (non-transitively) points to is undefined behavior (except inside an UnsafeCell<T>).
  pub fn as_ptr(&self) -> *const T { unimplemented!() }

  /// Use `std::mem::MaybeUninit::as_ref(&self)` to obtain `&[MaybeUninit<T>`.
  pub fn as_ref(&self) -> &[MaybeUninit<T> { unimplemented!() }

  /// Extracts the value from the MaybeUninit<T> container. This is a great way to ensure that the data will get dropped, because the resulting T is subject to the usual drop handling.
  pub fn assume_init(self) -> T { unimplemented!() }

  /// Drops the contained value in place.
  pub fn assume_init_drop(&mut self) -> () { unimplemented!() }

  /// Gets a mutable (unique) reference to the contained value.
  pub fn assume_init_mut(&mut self) -> &mut T { unimplemented!() }

  /// Reads the value from the MaybeUninit<T> container. The resulting T is subject to the usual drop handling.
  pub fn assume_init_read(&self) -> T { unimplemented!() }

  /// Gets a shared reference to the contained value.
  pub fn assume_init_ref(&self) -> &T { unimplemented!() }

  /// Use `std::mem::MaybeUninit::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::mem::MaybeUninit::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::mem::MaybeUninit::clone(&self)` to obtain `MaybeUninit<T>`.
  pub fn clone(&self) -> MaybeUninit<T> { unimplemented!() }

  /// Use `std::mem::MaybeUninit::clone_from(&mut self, source: &Self)` to obtain `()`.
  pub fn clone_from(&mut self, source: &Self) -> () { unimplemented!() }

  /// Use `std::mem::MaybeUninit::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `std::mem::MaybeUninit::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Use `std::mem::MaybeUninit::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Use `std::mem::MaybeUninit::from(arr: MaybeUninit<[T; N]>)` to obtain `[MaybeUninit<T>`.
  pub fn from(arr: MaybeUninit<[T; N]>) -> [MaybeUninit<T> { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Creates a new MaybeUninit<T> initialized with the given value. It is safe to call assume_init on the return value of this function.
  pub fn new(val: T) -> MaybeUninit<T> { unimplemented!() }

  /// Use `std::mem::MaybeUninit::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Transposes a MaybeUninit<[T; N]> into a [MaybeUninit<T>; N].
  pub fn transpose(self) -> [MaybeUninit<T> { unimplemented!() }

  /// Use `std::mem::MaybeUninit::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::mem::MaybeUninit::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::mem::MaybeUninit::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

  /// Creates a new MaybeUninit<T> in an uninitialized state.
  pub fn uninit() -> MaybeUninit<T> { unimplemented!() }

  /// Sets the value of the MaybeUninit<T>.
  pub fn write(&mut self, val: T) -> &mut T { unimplemented!() }

  /// Creates a new MaybeUninit<T> in an uninitialized state, with the memory being filled with 0 bytes. It depends on T whether that already makes for proper initialization. For example, MaybeUninit<usize>::zeroed() is initialized, but MaybeUninit<&'static i32>::zeroed() is not because references must not be null.
  pub fn zeroed() -> MaybeUninit<T> { unimplemented!() }

}
