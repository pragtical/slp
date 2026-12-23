use std::alloc::Global;

/// A wrapper for the global allocator.
impl Global {

  /// Use `std::alloc::Global::allocate(&self, layout: Layout)` to obtain `Result<NonNull<[u8]>, AllocError>`.
  pub fn allocate(&self, layout: Layout) -> Result<NonNull<[u8]>, AllocError> { unimplemented!() }

  /// Use `std::alloc::Global::allocate_zeroed(&self, layout: Layout)` to obtain `Result<NonNull<[u8]>, AllocError>`.
  pub fn allocate_zeroed(&self, layout: Layout) -> Result<NonNull<[u8]>, AllocError> { unimplemented!() }

  /// Use `std::alloc::Global::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::alloc::Global::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::alloc::Global::clone(&self)` to obtain `Global`.
  pub fn clone(&self) -> Global { unimplemented!() }

  /// Use `std::alloc::Global::clone_from(&mut self, source: &Self)` to obtain `()`.
  pub fn clone_from(&mut self, source: &Self) -> () { unimplemented!() }

  /// Use `std::alloc::Global::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `std::alloc::Global::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Use `std::alloc::Global::deallocate(&self, ptr: NonNull<u8>, layout: Layout)` to obtain `()`.
  pub fn deallocate(&self, ptr: NonNull<u8>, layout: Layout) -> () { unimplemented!() }

  /// Use `std::alloc::Global::default()` to obtain `Global`.
  pub fn default() -> Global { unimplemented!() }

  /// Use `std::alloc::Global::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Returns the argument unchanged.
  pub fn from(t: T) -> T { unimplemented!() }

  /// Use `std::alloc::Global::grow( &self, ptr: NonNull<u8>, old_layout: Layout, new_layout: Layout, )` to obtain `Result<NonNull<[u8]>, AllocError>`.
  pub fn grow( &self, ptr: NonNull<u8>, old_layout: Layout, new_layout: Layout, ) -> Result<NonNull<[u8]>, AllocError> { unimplemented!() }

  /// Use `std::alloc::Global::grow_zeroed( &self, ptr: NonNull<u8>, old_layout: Layout, new_layout: Layout, )` to obtain `Result<NonNull<[u8]>, AllocError>`.
  pub fn grow_zeroed( &self, ptr: NonNull<u8>, old_layout: Layout, new_layout: Layout, ) -> Result<NonNull<[u8]>, AllocError> { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Use `std::alloc::Global::shrink( &self, ptr: NonNull<u8>, old_layout: Layout, new_layout: Layout, )` to obtain `Result<NonNull<[u8]>, AllocError>`.
  pub fn shrink( &self, ptr: NonNull<u8>, old_layout: Layout, new_layout: Layout, ) -> Result<NonNull<[u8]>, AllocError> { unimplemented!() }

  /// Use `std::alloc::Global::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Use `std::alloc::Global::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::alloc::Global::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::alloc::Global::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
