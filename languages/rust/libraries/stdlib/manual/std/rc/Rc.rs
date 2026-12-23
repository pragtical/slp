use std::rc::Rc;

/// A single-threaded reference-counting pointer. ‘Rc’ stands for ‘Reference Counted’.
impl Rc {

  /// Use `std::rc::Rc::allocate(&self, layout: Layout)` to obtain `Result<NonNull<[u8]>, AllocError>`.
  pub fn allocate(&self, layout: Layout) -> Result<NonNull<[u8]>, AllocError> { unimplemented!() }

  /// Use `std::rc::Rc::allocate_zeroed(&self, layout: Layout)` to obtain `Result<NonNull<[u8]>, AllocError>`.
  pub fn allocate_zeroed(&self, layout: Layout) -> Result<NonNull<[u8]>, AllocError> { unimplemented!() }

  /// Returns a reference to the underlying allocator.
  pub fn allocator(this: &Rc<T, A>) -> &A { unimplemented!() }

  /// Use `std::rc::Rc::as_fd(&self)` to obtain `BorrowedFd<'_>`.
  pub fn as_fd(&self) -> BorrowedFd<'_> { unimplemented!() }

  /// Use `std::rc::Rc::as_handle(&self)` to obtain `BorrowedHandle<'_>`.
  pub fn as_handle(&self) -> BorrowedHandle<'_> { unimplemented!() }

  /// Provides a raw pointer to the data.
  pub fn as_ptr(this: &Rc<T, A>) -> *const T { unimplemented!() }

  /// Use `std::rc::Rc::as_raw_fd(&self)` to obtain `RawFd`.
  pub fn as_raw_fd(&self) -> RawFd { unimplemented!() }

  /// Use `std::rc::Rc::as_ref(&self)` to obtain `&T`.
  pub fn as_ref(&self) -> &T { unimplemented!() }

  /// Use `std::rc::Rc::as_socket(&self)` to obtain `BorrowedSocket<'_>`.
  pub fn as_socket(&self) -> BorrowedSocket<'_> { unimplemented!() }

  /// Converts to Rc<T>.
  pub fn assume_init(self) -> Rc<T, A> { unimplemented!() }

  /// Use `std::rc::Rc::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::rc::Rc::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::rc::Rc::clamp(self, min: Self, max: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn clamp(self, min: Self, max: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::rc::Rc::clamp_to(self, range: R)` to obtain `Selfwhere Self: Sized, R: ClampBounds<Self>,`.
  pub fn clamp_to(self, range: R) -> Selfwhere Self: Sized, R: ClampBounds<Self>, { unimplemented!() }

  /// Makes a clone of the Rc pointer.
  pub fn clone(&self) -> Rc<T, A> { unimplemented!() }

  /// Use `std::rc::Rc::clone_from(&mut self, source: &Self)` to obtain `()`.
  pub fn clone_from(&mut self, source: &Self) -> () { unimplemented!() }

  /// Constructs a new Rc<T> with a clone of value.
  pub fn clone_from_ref(value: &T) -> Rc<T> { unimplemented!() }

  /// Constructs a new Rc<T> with a clone of value in the provided allocator.
  pub fn clone_from_ref_in(value: &T, alloc: A) -> Rc<T, A> { unimplemented!() }

  /// Use `std::rc::Rc::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `std::rc::Rc::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Comparison for two Rcs.
  pub fn cmp(&self, other: &Rc<T, A>) -> Ordering { unimplemented!() }

  /// Use `std::rc::Rc::deallocate(&self, ptr: NonNull<u8>, layout: Layout)` to obtain `()`.
  pub fn deallocate(&self, ptr: NonNull<u8>, layout: Layout) -> () { unimplemented!() }

  /// Decrements the strong reference count on the Rc<T> associated with the provided pointer by one.
  pub fn decrement_strong_count(ptr: *const T) -> () { unimplemented!() }

  /// Decrements the strong reference count on the Rc<T> associated with the provided pointer by one.
  pub fn decrement_strong_count_in(ptr: *const T, alloc: A) -> () { unimplemented!() }

  /// Creates an empty CStr inside an Rc
  pub fn default() -> Rc<CStr> { unimplemented!() }

  /// Use `std::rc::Rc::deref(&self)` to obtain `&T`.
  pub fn deref(&self) -> &T { unimplemented!() }

  /// Attempts to downcast the Rc<dyn Any> to a concrete type.
  pub fn downcast(self) -> Result<Rc<T, A>, Rc<dyn Any, A>>where T: Any, { unimplemented!() }

  /// Downcasts the Rc<dyn Any> to a concrete type.
  pub fn downcast_unchecked(self) -> Rc<T, A>where T: Any, { unimplemented!() }

  /// Creates a new Weak pointer to this allocation.
  pub fn downgrade(this: &Rc<T, A>) -> Weak<T, A>where A: AllocatorClone, { unimplemented!() }

  /// Drops the Rc.
  pub fn drop(&mut self) -> () { unimplemented!() }

  /// Equality for two Rcs.
  pub fn eq(&self, other: &Rc<T, A>) -> bool { unimplemented!() }

  /// Use `std::rc::Rc::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Converts a &CStr into a Rc<CStr>, by copying the contents into a newly allocated Rc.
  pub fn from(s: &CStr) -> Rc<CStr> { unimplemented!() }

  /// Takes each element in the Iterator and collects it into an Rc<[T]>.
  pub fn from_iter(iter: I) -> Rc<[T]>where I: IntoIterator<Item = T>, { unimplemented!() }

  /// Constructs an Rc<T> from a raw pointer.
  pub fn from_raw(ptr: *const T) -> Rc<T> { unimplemented!() }

  /// Constructs an Rc<T, A> from a raw pointer in the provided allocator.
  pub fn from_raw_in(ptr: *const T, alloc: A) -> Rc<T, A> { unimplemented!() }

  /// ‘Greater than or equal to’ comparison for two Rcs.
  pub fn ge(&self, other: &Rc<T, A>) -> bool { unimplemented!() }

  /// Returns a mutable reference into the given Rc, if there are no other Rc or Weak pointers to the same allocation.
  pub fn get_mut(this: &mut Rc<T, A>) -> Option<&mut T> { unimplemented!() }

  /// Returns a mutable reference into the given Rc, without any check.
  pub fn get_mut_unchecked(this: &mut Rc<T, A>) -> &mut T { unimplemented!() }

  /// Use `std::rc::Rc::grow( &self, ptr: NonNull<u8>, old_layout: Layout, new_layout: Layout, )` to obtain `Result<NonNull<[u8]>, AllocError>`.
  pub fn grow( &self, ptr: NonNull<u8>, old_layout: Layout, new_layout: Layout, ) -> Result<NonNull<[u8]>, AllocError> { unimplemented!() }

  /// Use `std::rc::Rc::grow_zeroed( &self, ptr: NonNull<u8>, old_layout: Layout, new_layout: Layout, )` to obtain `Result<NonNull<[u8]>, AllocError>`.
  pub fn grow_zeroed( &self, ptr: NonNull<u8>, old_layout: Layout, new_layout: Layout, ) -> Result<NonNull<[u8]>, AllocError> { unimplemented!() }

  /// Greater-than comparison for two Rcs.
  pub fn gt(&self, other: &Rc<T, A>) -> bool { unimplemented!() }

  /// Use `std::rc::Rc::hash(&self, state: &mut H)` to obtain `()`.
  pub fn hash(&self, state: &mut H) -> () { unimplemented!() }

  /// Use `std::rc::Rc::hash_slice(data: &[Self], state: &mut H)` to obtain `()`.
  pub fn hash_slice(data: &[Self], state: &mut H) -> () { unimplemented!() }

  /// Increments the strong reference count on the Rc<T> associated with the provided pointer by one.
  pub fn increment_strong_count(ptr: *const T) -> () { unimplemented!() }

  /// Increments the strong reference count on the Rc<T> associated with the provided pointer by one.
  pub fn increment_strong_count_in(ptr: *const T, alloc: A) -> () { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Converts the reference-counted slice into a reference-counted array.
  pub fn into_array(self) -> Result<Rc<[T { unimplemented!() }

  /// Returns the inner value, if the Rc has exactly one strong reference.
  pub fn into_inner(this: Rc<T, A>) -> Option<T> { unimplemented!() }

  /// Consumes the Rc, returning the wrapped pointer.
  pub fn into_raw(this: Rc<T>) -> *const T { unimplemented!() }

  /// Consumes the Rc, returning the wrapped pointer and allocator.
  pub fn into_raw_with_allocator(this: Rc<T, A>) -> (*const T, A) { unimplemented!() }

  /// ‘Less than or equal to’ comparison for two Rcs.
  pub fn le(&self, other: &Rc<T, A>) -> bool { unimplemented!() }

  /// Less-than comparison for two Rcs.
  pub fn lt(&self, other: &Rc<T, A>) -> bool { unimplemented!() }

  /// Makes a mutable reference into the given Rc.
  pub fn make_mut(this: &mut Rc<T, A>) -> &mut T { unimplemented!() }

  /// Maps the value in an Rc, reusing the allocation if possible.
  pub fn map(this: Rc<T, A>, f: impl FnOnce(&T) -> U) -> Rc<U, A> { unimplemented!() }

  /// Use `std::rc::Rc::max(self, other: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn max(self, other: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::rc::Rc::min(self, other: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn min(self, other: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Inequality for two Rcs.
  pub fn ne(&self, other: &Rc<T, A>) -> bool { unimplemented!() }

  /// Constructs a new Rc<T>.
  pub fn new(value: T) -> Rc<T> { unimplemented!() }

  /// Constructs a new Rc<T> while giving you a Weak<T> to the allocation, to allow you to construct a T which holds a weak pointer to itself.
  pub fn new_cyclic(data_fn: F) -> Rc<T>where F: FnOnce(&Weak<T>) -> T, { unimplemented!() }

  /// Constructs a new Rc<T, A> in the given allocator while giving you a Weak<T, A> to the allocation, to allow you to construct a T which holds a weak pointer to itself.
  pub fn new_cyclic_in(data_fn: F, alloc: A) -> Rc<T, A>where F: FnOnce(&Weak<T, A>) -> T, { unimplemented!() }

  /// Constructs a new Rc in the provided allocator.
  pub fn new_in(value: T, alloc: A) -> Rc<T, A> { unimplemented!() }

  /// Constructs a new Rc with uninitialized contents.
  pub fn new_uninit() -> Rc<MaybeUninit<T>> { unimplemented!() }

  /// Constructs a new Rc with uninitialized contents in the provided allocator.
  pub fn new_uninit_in(alloc: A) -> Rc<MaybeUninit<T>, A> { unimplemented!() }

  /// Constructs a new reference-counted slice with uninitialized contents.
  pub fn new_uninit_slice(len: usize) -> Rc<[MaybeUninit<T>]> { unimplemented!() }

  /// Constructs a new reference-counted slice with uninitialized contents.
  pub fn new_uninit_slice_in(len: usize, alloc: A) -> Rc<[MaybeUninit<T>], A> { unimplemented!() }

  /// Constructs a new Rc with uninitialized contents, with the memory being filled with 0 bytes.
  pub fn new_zeroed() -> Rc<MaybeUninit<T>> { unimplemented!() }

  /// Constructs a new Rc with uninitialized contents, with the memory being filled with 0 bytes, in the provided allocator.
  pub fn new_zeroed_in(alloc: A) -> Rc<MaybeUninit<T>, A> { unimplemented!() }

  /// Constructs a new reference-counted slice with uninitialized contents, with the memory being filled with 0 bytes.
  pub fn new_zeroed_slice(len: usize) -> Rc<[MaybeUninit<T>]> { unimplemented!() }

  /// Constructs a new reference-counted slice with uninitialized contents, with the memory being filled with 0 bytes.
  pub fn new_zeroed_slice_in(len: usize, alloc: A) -> Rc<[MaybeUninit<T>], A> { unimplemented!() }

  /// Partial comparison for two Rcs.
  pub fn partial_cmp(&self, other: &Rc<T, A>) -> Option<Ordering> { unimplemented!() }

  /// Constructs a new Pin<Rc<T>>. If T does not implement Unpin, then value will be pinned in memory and unable to be moved.
  pub fn pin(value: T) -> Pin<Rc<T>> { unimplemented!() }

  /// Use `std::rc::Rc::pin_drop(self: Pin<&mut Self>)` to obtain `()`.
  pub fn pin_drop(self: Pin<&mut Self>) -> () { unimplemented!() }

  /// Constructs a new Pin<Rc<T>> in the provided allocator. If T does not implement Unpin, then value will be pinned in memory and unable to be moved.
  pub fn pin_in(value: T, alloc: A) -> Pin<Rc<T, A>>where A: 'static, { unimplemented!() }

  /// Returns true if the two Rcs point to the same allocation in a vein similar to ptr::eq. This function ignores the metadata of dyn Trait pointers.
  pub fn ptr_eq(this: &Rc<T, A>, other: &Rc<T, A>) -> bool { unimplemented!() }

  /// Use `std::rc::Rc::share(&self)` to obtain `Self`.
  pub fn share(&self) -> Self { unimplemented!() }

  /// Use `std::rc::Rc::shrink( &self, ptr: NonNull<u8>, old_layout: Layout, new_layout: Layout, )` to obtain `Result<NonNull<[u8]>, AllocError>`.
  pub fn shrink( &self, ptr: NonNull<u8>, old_layout: Layout, new_layout: Layout, ) -> Result<NonNull<[u8]>, AllocError> { unimplemented!() }

  /// Gets the number of strong (Rc) pointers to this allocation.
  pub fn strong_count(this: &Rc<T, A>) -> usize { unimplemented!() }

  /// Gets the number of strong (Rc) pointers to the allocation behind the given raw pointer.
  pub fn strong_count_from_raw(ptr: *const T) -> usize { unimplemented!() }

  /// Use `std::rc::Rc::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Use `std::rc::Rc::to_string(&self)` to obtain `String`.
  pub fn to_string(&self) -> String { unimplemented!() }

  /// Constructs a new Rc<T> with a clone of value, returning an error if allocation fails
  pub fn try_clone_from_ref(value: &T) -> Result<Rc<T>, AllocError> { unimplemented!() }

  /// Constructs a new Rc<T> with a clone of value in the provided allocator, returning an error if allocation fails
  pub fn try_clone_from_ref_in( value: &T, alloc: A, ) -> Result<Rc<T, A>, AllocError> { unimplemented!() }

  /// Use `std::rc::Rc::try_from( boxed_slice: Rc<[T], A>, )` to obtain `Result<Rc<[T`.
  pub fn try_from( boxed_slice: Rc<[T], A>, ) -> Result<Rc<[T { unimplemented!() }

  /// Use `std::rc::Rc::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Attempts to map the value in an Rc, reusing the allocation if possible.
  pub fn try_map( this: Rc<T, A>, f: impl FnOnce(&T) -> R, ) -> <<R as Try>::Residual as Residual<Rc<<R as Try>::Output, A>>>::TryTypewhere R: Try, <R as Try>::Residual: Residual<Rc<<R as Try>::Output, A>>, { unimplemented!() }

  /// Constructs a new Rc<T>, returning an error if the allocation fails
  pub fn try_new(value: T) -> Result<Rc<T>, AllocError> { unimplemented!() }

  /// Constructs a new Rc<T> in the provided allocator, returning an error if the allocation fails
  pub fn try_new_in(value: T, alloc: A) -> Result<Rc<T, A>, AllocError> { unimplemented!() }

  /// Constructs a new Rc with uninitialized contents, returning an error if the allocation fails
  pub fn try_new_uninit() -> Result<Rc<MaybeUninit<T>>, AllocError> { unimplemented!() }

  /// Constructs a new Rc with uninitialized contents, in the provided allocator, returning an error if the allocation fails
  pub fn try_new_uninit_in(alloc: A) -> Result<Rc<MaybeUninit<T>, A>, AllocError> { unimplemented!() }

  /// Constructs a new Rc with uninitialized contents, with the memory being filled with 0 bytes, returning an error if the allocation fails
  pub fn try_new_zeroed() -> Result<Rc<MaybeUninit<T>>, AllocError> { unimplemented!() }

  /// Constructs a new Rc with uninitialized contents, with the memory being filled with 0 bytes, in the provided allocator, returning an error if the allocation fails
  pub fn try_new_zeroed_in(alloc: A) -> Result<Rc<MaybeUninit<T>, A>, AllocError> { unimplemented!() }

  /// Returns the inner value, if the Rc has exactly one strong reference.
  pub fn try_unwrap(this: Rc<T, A>) -> Result<T, Rc<T, A>> { unimplemented!() }

  /// Use `std::rc::Rc::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

  /// If we have the only reference to T then unwrap it. Otherwise, clone T and return the clone.
  pub fn unwrap_or_clone(this: Rc<T, A>) -> T { unimplemented!() }

  /// Gets the number of Weak pointers to this allocation.
  pub fn weak_count(this: &Rc<T, A>) -> usize { unimplemented!() }

}
