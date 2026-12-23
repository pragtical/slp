use std::sync::atomic::Atomic;

/// A memory location which can be safely modified from multiple threads.
impl Atomic {

  /// Returns a mutable pointer to the underlying bool.
  pub fn as_ptr(&self) -> *mut bool { unimplemented!() }

  /// Use `std::sync::atomic::Atomic::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::sync::atomic::Atomic::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Stores a value into the bool if the current value is the same as the current value.
  pub fn compare_and_swap( &self, current: bool, new: bool, order: Ordering, ) -> bool { unimplemented!() }

  /// Stores a value into the bool if the current value is the same as the current value.
  pub fn compare_exchange( &self, current: bool, new: bool, success: Ordering, failure: Ordering, ) -> Result<bool, bool> { unimplemented!() }

  /// Stores a value into the bool if the current value is the same as the current value.
  pub fn compare_exchange_weak( &self, current: bool, new: bool, success: Ordering, failure: Ordering, ) -> Result<bool, bool> { unimplemented!() }

  /// Creates an AtomicBool initialized to false.
  pub fn default() -> Atomic<bool> { unimplemented!() }

  /// Adds to the current value, returning the previous value.
  pub fn fetch_add(&self, val: i8, order: Ordering) -> i8 { unimplemented!() }

  /// Logical “and” with a boolean value.
  pub fn fetch_and(&self, val: bool, order: Ordering) -> bool { unimplemented!() }

  /// Offsets the pointer’s address by adding val bytes, returning the previous pointer.
  pub fn fetch_byte_add(&self, val: usize, order: Ordering) -> *mut T { unimplemented!() }

  /// Offsets the pointer’s address by subtracting val bytes, returning the previous pointer.
  pub fn fetch_byte_sub(&self, val: usize, order: Ordering) -> *mut T { unimplemented!() }

  /// Maximum with the current value.
  pub fn fetch_max(&self, val: i8, order: Ordering) -> i8 { unimplemented!() }

  /// Minimum with the current value.
  pub fn fetch_min(&self, val: i8, order: Ordering) -> i8 { unimplemented!() }

  /// Logical “nand” with a boolean value.
  pub fn fetch_nand(&self, val: bool, order: Ordering) -> bool { unimplemented!() }

  /// Logical “not” with a boolean value.
  pub fn fetch_not(&self, order: Ordering) -> bool { unimplemented!() }

  /// Logical “or” with a boolean value.
  pub fn fetch_or(&self, val: bool, order: Ordering) -> bool { unimplemented!() }

  /// Offsets the pointer’s address by adding val (in units of T), returning the previous pointer.
  pub fn fetch_ptr_add(&self, val: usize, order: Ordering) -> *mut T { unimplemented!() }

  /// Offsets the pointer’s address by subtracting val (in units of T), returning the previous pointer.
  pub fn fetch_ptr_sub(&self, val: usize, order: Ordering) -> *mut T { unimplemented!() }

  /// Subtracts from the current value, returning the previous value.
  pub fn fetch_sub(&self, val: i8, order: Ordering) -> i8 { unimplemented!() }

  /// An alias for AtomicBool::try_update.
  pub fn fetch_update( &self, set_order: Ordering, fetch_order: Ordering, f: F, ) -> Result<bool, bool>where F: FnMut(bool) -> Option<bool>, { unimplemented!() }

  /// Logical “xor” with a boolean value.
  pub fn fetch_xor(&self, val: bool, order: Ordering) -> bool { unimplemented!() }

  /// Use `std::sync::atomic::Atomic::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Converts a *mut T into an AtomicPtr<T>.
  pub fn from(p: *mut T) -> Atomic<*mut T> { unimplemented!() }

  /// Gets atomic access to a &mut bool.
  pub fn from_mut(v: &mut bool) -> &mut Atomic<bool> { unimplemented!() }

  /// Gets atomic access to a &mut [bool] slice.
  pub fn from_mut_slice(v: &mut [bool]) -> &mut [Atomic<bool>] { unimplemented!() }

  /// Creates a new AtomicBool from a pointer.
  pub fn from_ptr(ptr: *mut bool) -> &'a Atomic<bool> { unimplemented!() }

  /// Creates a new pointer to AtomicBool from a pointer.
  pub fn from_ptr_raw(ptr: *mut bool) -> *const Atomic<bool> { unimplemented!() }

  /// Returns a mutable reference to the underlying bool.
  pub fn get_mut(&mut self) -> &mut bool { unimplemented!() }

  /// Gets non-atomic access to a &mut [AtomicBool] slice.
  pub fn get_mut_slice(this: &mut [Atomic<bool>]) -> &mut [bool] { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Consumes the atomic and returns the contained value.
  pub fn into_inner(self) -> bool { unimplemented!() }

  /// Loads a value from the bool.
  pub fn load(&self, order: Ordering) -> bool { unimplemented!() }

  /// Use `std::sync::atomic::Atomic::load_volatile( self: *const Atomic<bool>, order: Ordering, )` to obtain `bool`.
  pub fn load_volatile( self: *const Atomic<bool>, order: Ordering, ) -> bool { unimplemented!() }

  /// Creates a new AtomicBool.
  pub fn new(v: bool) -> Atomic<bool> { unimplemented!() }

  /// Creates a new AtomicPtr initialized with a null pointer.
  pub fn null() -> Atomic<*mut T> { unimplemented!() }

  /// Stores a value into the bool.
  pub fn store(&self, val: bool, order: Ordering) -> () { unimplemented!() }

  /// Use `std::sync::atomic::Atomic::store_volatile( self: *const Atomic<bool>, val: bool, order: Ordering, )` to obtain `()`.
  pub fn store_volatile( self: *const Atomic<bool>, val: bool, order: Ordering, ) -> () { unimplemented!() }

  /// Stores a value into the bool, returning the previous value.
  pub fn swap(&self, val: bool, order: Ordering) -> bool { unimplemented!() }

  /// Use `std::sync::atomic::Atomic::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::sync::atomic::Atomic::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Fetches the value, and applies a function to it that returns an optional new value. Returns a Result of Ok(previous_value) if the function returned Some(_), else Err(previous_value).
  pub fn try_update( &self, set_order: Ordering, fetch_order: Ordering, f: impl FnMut(bool) -> Option<bool>, ) -> Result<bool, bool> { unimplemented!() }

  /// Use `std::sync::atomic::Atomic::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

  /// Fetches the value, and applies a function to it that returns a new value. The new value is stored and the old value is returned.
  pub fn update( &self, set_order: Ordering, fetch_order: Ordering, f: impl FnMut(bool) -> bool, ) -> bool { unimplemented!() }

}
