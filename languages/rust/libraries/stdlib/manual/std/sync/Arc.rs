use std::sync::Arc;

/// A thread-safe reference-counting pointer. ‘Arc’ stands for ‘Atomically Reference Counted’.
impl Arc {

  /// Use `std::sync::Arc::allocate(&self, layout: Layout)` to obtain `Result<NonNull<[u8]>, AllocError>`.
  pub fn allocate(&self, layout: Layout) -> Result<NonNull<[u8]>, AllocError> { unimplemented!() }

  /// Use `std::sync::Arc::allocate_zeroed(&self, layout: Layout)` to obtain `Result<NonNull<[u8]>, AllocError>`.
  pub fn allocate_zeroed(&self, layout: Layout) -> Result<NonNull<[u8]>, AllocError> { unimplemented!() }

  /// Returns a reference to the underlying allocator.
  pub fn allocator(this: &Arc<T, A>) -> &A { unimplemented!() }

  /// Use `std::sync::Arc::as_fd(&self)` to obtain `BorrowedFd<'_>`.
  pub fn as_fd(&self) -> BorrowedFd<'_> { unimplemented!() }

  /// Use `std::sync::Arc::as_handle(&self)` to obtain `BorrowedHandle<'_>`.
  pub fn as_handle(&self) -> BorrowedHandle<'_> { unimplemented!() }

  /// Provides a raw pointer to the data.
  pub fn as_ptr(this: &Arc<T, A>) -> *const T { unimplemented!() }

  /// Use `std::sync::Arc::as_raw_fd(&self)` to obtain `RawFd`.
  pub fn as_raw_fd(&self) -> RawFd { unimplemented!() }

  /// Use `std::sync::Arc::as_ref(&self)` to obtain `&T`.
  pub fn as_ref(&self) -> &T { unimplemented!() }

  /// Use `std::sync::Arc::as_socket(&self)` to obtain `BorrowedSocket<'_>`.
  pub fn as_socket(&self) -> BorrowedSocket<'_> { unimplemented!() }

  /// Converts to Arc<T>.
  pub fn assume_init(self) -> Arc<T, A> ⓘ { unimplemented!() }

  /// Use `std::sync::Arc::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::sync::Arc::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::sync::Arc::by_ref(&mut self)` to obtain `&mut Selfwhere Self: Sized,`.
  pub fn by_ref(&mut self) -> &mut Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::sync::Arc::bytes(self)` to obtain `Bytes<Self> ⓘwhere Self: Sized,`.
  pub fn bytes(self) -> Bytes<Self> ⓘwhere Self: Sized, { unimplemented!() }

  /// Use `std::sync::Arc::cause(&self)` to obtain `Option<&dyn Error>`.
  pub fn cause(&self) -> Option<&dyn Error> { unimplemented!() }

  /// Use `std::sync::Arc::chain(self, next: R)` to obtain `Chain<Self, R> ⓘwhere R: Read, Self: Sized,`.
  pub fn chain(self, next: R) -> Chain<Self, R> ⓘwhere R: Read, Self: Sized, { unimplemented!() }

  /// Use `std::sync::Arc::clamp(self, min: Self, max: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn clamp(self, min: Self, max: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::sync::Arc::clamp_to(self, range: R)` to obtain `Selfwhere Self: Sized, R: ClampBounds<Self>,`.
  pub fn clamp_to(self, range: R) -> Selfwhere Self: Sized, R: ClampBounds<Self>, { unimplemented!() }

  /// Makes a clone of the Arc pointer.
  pub fn clone(&self) -> Arc<T, A> ⓘ { unimplemented!() }

  /// Use `std::sync::Arc::clone_from(&mut self, source: &Self)` to obtain `()`.
  pub fn clone_from(&mut self, source: &Self) -> () { unimplemented!() }

  /// Constructs a new Arc<T> with a clone of value.
  pub fn clone_from_ref(value: &T) -> Arc<T> ⓘ { unimplemented!() }

  /// Constructs a new Arc<T> with a clone of value in the provided allocator.
  pub fn clone_from_ref_in(value: &T, alloc: A) -> Arc<T, A> ⓘ { unimplemented!() }

  /// Use `std::sync::Arc::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `std::sync::Arc::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Comparison for two Arcs.
  pub fn cmp(&self, other: &Arc<T, A>) -> Ordering { unimplemented!() }

  /// Use `std::sync::Arc::deallocate(&self, ptr: NonNull<u8>, layout: Layout)` to obtain `()`.
  pub fn deallocate(&self, ptr: NonNull<u8>, layout: Layout) -> () { unimplemented!() }

  /// Decrements the strong reference count on the Arc<T> associated with the provided pointer by one.
  pub fn decrement_strong_count(ptr: *const T) -> () { unimplemented!() }

  /// Decrements the strong reference count on the Arc<T> associated with the provided pointer by one.
  pub fn decrement_strong_count_in(ptr: *const T, alloc: A) -> () { unimplemented!() }

  /// Creates a new Arc<T>, with the Default value for T.
  pub fn default() -> Arc<T> ⓘ { unimplemented!() }

  /// Use `std::sync::Arc::deref(&self)` to obtain `&T`.
  pub fn deref(&self) -> &T { unimplemented!() }

  /// Use `std::sync::Arc::description(&self)` to obtain `&str`.
  pub fn description(&self) -> &str { unimplemented!() }

  /// Attempts to downcast the Arc<dyn Any + Send + Sync> to a concrete type.
  pub fn downcast(self) -> Result<Arc<T, A>, Arc<dyn Any + Send + Sync, A>>where T: Any + Send + Sync, { unimplemented!() }

  /// Downcasts the Arc<dyn Any + Send + Sync> to a concrete type.
  pub fn downcast_unchecked(self) -> Arc<T, A> ⓘwhere T: Any + Send + Sync, { unimplemented!() }

  /// Creates a new Weak pointer to this allocation.
  pub fn downgrade(this: &Arc<T, A>) -> Weak<T, A>where A: AllocatorClone, { unimplemented!() }

  /// Drops the Arc.
  pub fn drop(&mut self) -> () { unimplemented!() }

  /// Equality for two Arcs.
  pub fn eq(&self, other: &Arc<T, A>) -> bool { unimplemented!() }

  /// Use `std::sync::Arc::flush(&mut self)` to obtain `Result<(), Error>`.
  pub fn flush(&mut self) -> Result<(), Error> { unimplemented!() }

  /// Use `std::sync::Arc::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Converts a &CStr into a Arc<CStr>, by copying the contents into a newly allocated Arc.
  pub fn from(s: &CStr) -> Arc<CStr> ⓘ { unimplemented!() }

  /// Takes each element in the Iterator and collects it into an Arc<[T]>.
  pub fn from_iter(iter: I) -> Arc<[T]> ⓘwhere I: IntoIterator<Item = T>, { unimplemented!() }

  /// Constructs an Arc<T> from a raw pointer.
  pub fn from_raw(ptr: *const T) -> Arc<T> ⓘ { unimplemented!() }

  /// Constructs an Arc<T, A> from a raw pointer.
  pub fn from_raw_in(ptr: *const T, alloc: A) -> Arc<T, A> ⓘ { unimplemented!() }

  /// ‘Greater than or equal to’ comparison for two Arcs.
  pub fn ge(&self, other: &Arc<T, A>) -> bool { unimplemented!() }

  /// Returns a mutable reference into the given Arc, if there are no other Arc or Weak pointers to the same allocation.
  pub fn get_mut(this: &mut Arc<T, A>) -> Option<&mut T> { unimplemented!() }

  /// Returns a mutable reference into the given Arc, without any check.
  pub fn get_mut_unchecked(this: &mut Arc<T, A>) -> &mut T { unimplemented!() }

  /// Use `std::sync::Arc::grow( &self, ptr: NonNull<u8>, old_layout: Layout, new_layout: Layout, )` to obtain `Result<NonNull<[u8]>, AllocError>`.
  pub fn grow( &self, ptr: NonNull<u8>, old_layout: Layout, new_layout: Layout, ) -> Result<NonNull<[u8]>, AllocError> { unimplemented!() }

  /// Use `std::sync::Arc::grow_zeroed( &self, ptr: NonNull<u8>, old_layout: Layout, new_layout: Layout, )` to obtain `Result<NonNull<[u8]>, AllocError>`.
  pub fn grow_zeroed( &self, ptr: NonNull<u8>, old_layout: Layout, new_layout: Layout, ) -> Result<NonNull<[u8]>, AllocError> { unimplemented!() }

  /// Greater-than comparison for two Arcs.
  pub fn gt(&self, other: &Arc<T, A>) -> bool { unimplemented!() }

  /// Use `std::sync::Arc::hash(&self, state: &mut H)` to obtain `()`.
  pub fn hash(&self, state: &mut H) -> () { unimplemented!() }

  /// Use `std::sync::Arc::hash_slice(data: &[Self], state: &mut H)` to obtain `()`.
  pub fn hash_slice(data: &[Self], state: &mut H) -> () { unimplemented!() }

  /// Increments the strong reference count on the Arc<T> associated with the provided pointer by one.
  pub fn increment_strong_count(ptr: *const T) -> () { unimplemented!() }

  /// Increments the strong reference count on the Arc<T> associated with the provided pointer by one.
  pub fn increment_strong_count_in(ptr: *const T, alloc: A) -> () { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Converts the reference-counted slice into a reference-counted array.
  pub fn into_array(self) -> Result<Arc<[T { unimplemented!() }

  /// Returns the inner value, if the Arc has exactly one strong reference.
  pub fn into_inner(this: Arc<T, A>) -> Option<T> { unimplemented!() }

  /// Consumes the Arc, returning the wrapped pointer.
  pub fn into_raw(this: Arc<T>) -> *const T { unimplemented!() }

  /// Consumes the Arc, returning the wrapped pointer and allocator.
  pub fn into_raw_with_allocator(this: Arc<T, A>) -> (*const T, A) { unimplemented!() }

  /// Use `std::sync::Arc::is_read_vectored(&self)` to obtain `bool`.
  pub fn is_read_vectored(&self) -> bool { unimplemented!() }

  /// Determine whether this is the unique reference to the underlying data.
  pub fn is_unique(this: &Arc<T, A>) -> bool { unimplemented!() }

  /// Use `std::sync::Arc::is_write_vectored(&self)` to obtain `bool`.
  pub fn is_write_vectored(&self) -> bool { unimplemented!() }

  /// ‘Less than or equal to’ comparison for two Arcs.
  pub fn le(&self, other: &Arc<T, A>) -> bool { unimplemented!() }

  /// Less-than comparison for two Arcs.
  pub fn lt(&self, other: &Arc<T, A>) -> bool { unimplemented!() }

  /// Makes a mutable reference into the given Arc.
  pub fn make_mut(this: &mut Arc<T, A>) -> &mut T { unimplemented!() }

  /// Maps the value in an Arc, reusing the allocation if possible.
  pub fn map(this: Arc<T, A>, f: impl FnOnce(&T) -> U) -> Arc<U, A> ⓘ { unimplemented!() }

  /// Use `std::sync::Arc::max(self, other: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn max(self, other: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::sync::Arc::min(self, other: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn min(self, other: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Inequality for two Arcs.
  pub fn ne(&self, other: &Arc<T, A>) -> bool { unimplemented!() }

  /// Constructs a new Arc<T>.
  pub fn new(data: T) -> Arc<T> ⓘ { unimplemented!() }

  /// Constructs a new Arc<T> while giving you a Weak<T> to the allocation, to allow you to construct a T which holds a weak pointer to itself.
  pub fn new_cyclic(data_fn: F) -> Arc<T> ⓘwhere F: FnOnce(&Weak<T>) -> T, { unimplemented!() }

  /// Constructs a new Arc<T, A> in the given allocator while giving you a Weak<T, A> to the allocation, to allow you to construct a T which holds a weak pointer to itself.
  pub fn new_cyclic_in(data_fn: F, alloc: A) -> Arc<T, A> ⓘwhere F: FnOnce(&Weak<T, A>) -> T, { unimplemented!() }

  /// Constructs a new Arc<T> in the provided allocator.
  pub fn new_in(data: T, alloc: A) -> Arc<T, A> ⓘ { unimplemented!() }

  /// Constructs a new Arc with uninitialized contents.
  pub fn new_uninit() -> Arc<MaybeUninit<T>> ⓘ { unimplemented!() }

  /// Constructs a new Arc with uninitialized contents in the provided allocator.
  pub fn new_uninit_in(alloc: A) -> Arc<MaybeUninit<T>, A> ⓘ { unimplemented!() }

  /// Constructs a new atomically reference-counted slice with uninitialized contents.
  pub fn new_uninit_slice(len: usize) -> Arc<[MaybeUninit<T>]> ⓘ { unimplemented!() }

  /// Constructs a new atomically reference-counted slice with uninitialized contents in the provided allocator.
  pub fn new_uninit_slice_in(len: usize, alloc: A) -> Arc<[MaybeUninit<T>], A> ⓘ { unimplemented!() }

  /// Constructs a new Arc with uninitialized contents, with the memory being filled with 0 bytes.
  pub fn new_zeroed() -> Arc<MaybeUninit<T>> ⓘ { unimplemented!() }

  /// Constructs a new Arc with uninitialized contents, with the memory being filled with 0 bytes, in the provided allocator.
  pub fn new_zeroed_in(alloc: A) -> Arc<MaybeUninit<T>, A> ⓘ { unimplemented!() }

  /// Constructs a new atomically reference-counted slice with uninitialized contents, with the memory being filled with 0 bytes.
  pub fn new_zeroed_slice(len: usize) -> Arc<[MaybeUninit<T>]> ⓘ { unimplemented!() }

  /// Constructs a new atomically reference-counted slice with uninitialized contents, with the memory being filled with 0 bytes, in the provided allocator.
  pub fn new_zeroed_slice_in(len: usize, alloc: A) -> Arc<[MaybeUninit<T>], A> ⓘ { unimplemented!() }

  /// Partial comparison for two Arcs.
  pub fn partial_cmp(&self, other: &Arc<T, A>) -> Option<Ordering> { unimplemented!() }

  /// Constructs a new Pin<Arc<T>>. If T does not implement Unpin, then data will be pinned in memory and unable to be moved.
  pub fn pin(data: T) -> Pin<Arc<T>> { unimplemented!() }

  /// Use `std::sync::Arc::pin_drop(self: Pin<&mut Self>)` to obtain `()`.
  pub fn pin_drop(self: Pin<&mut Self>) -> () { unimplemented!() }

  /// Constructs a new Pin<Arc<T, A>> in the provided allocator. If T does not implement Unpin, then data will be pinned in memory and unable to be moved.
  pub fn pin_in(data: T, alloc: A) -> Pin<Arc<T, A>>where A: 'static, { unimplemented!() }

  /// Use `std::sync::Arc::provide(&'a self, req: &mut Request<'a>)` to obtain `()`.
  pub fn provide(&'a self, req: &mut Request<'a>) -> () { unimplemented!() }

  /// Returns true if the two Arcs point to the same allocation in a vein similar to ptr::eq. This function ignores the metadata of dyn Trait pointers.
  pub fn ptr_eq(this: &Arc<T, A>, other: &Arc<T, A>) -> bool { unimplemented!() }

  /// Use `std::sync::Arc::read(&mut self, buf: &mut [u8])` to obtain `Result<usize, Error>`.
  pub fn read(&mut self, buf: &mut [u8]) -> Result<usize, Error> { unimplemented!() }

  /// Use `std::sync::Arc::read_array(&mut self)` to obtain `Result<[u8`.
  pub fn read_array(&mut self) -> Result<[u8 { unimplemented!() }

  /// Use `std::sync::Arc::read_be(&mut self)` to obtain `Result<T, Error>where T: FromEndianBytes, Self: Sized,`.
  pub fn read_be(&mut self) -> Result<T, Error>where T: FromEndianBytes, Self: Sized, { unimplemented!() }

  /// Use `std::sync::Arc::read_buf(&mut self, cursor: BorrowedCursor<'_, u8>)` to obtain `Result<(), Error>`.
  pub fn read_buf(&mut self, cursor: BorrowedCursor<'_, u8>) -> Result<(), Error> { unimplemented!() }

  /// Use `std::sync::Arc::read_buf_exact( &mut self, cursor: BorrowedCursor<'_, u8>, )` to obtain `Result<(), Error>`.
  pub fn read_buf_exact( &mut self, cursor: BorrowedCursor<'_, u8>, ) -> Result<(), Error> { unimplemented!() }

  /// Use `std::sync::Arc::read_exact(&mut self, buf: &mut [u8])` to obtain `Result<(), Error>`.
  pub fn read_exact(&mut self, buf: &mut [u8]) -> Result<(), Error> { unimplemented!() }

  /// Use `std::sync::Arc::read_le(&mut self)` to obtain `Result<T, Error>where T: FromEndianBytes, Self: Sized,`.
  pub fn read_le(&mut self) -> Result<T, Error>where T: FromEndianBytes, Self: Sized, { unimplemented!() }

  /// Use `std::sync::Arc::read_to_end(&mut self, buf: &mut Vec<u8>)` to obtain `Result<usize, Error>`.
  pub fn read_to_end(&mut self, buf: &mut Vec<u8>) -> Result<usize, Error> { unimplemented!() }

  /// Use `std::sync::Arc::read_to_string(&mut self, buf: &mut String)` to obtain `Result<usize, Error>`.
  pub fn read_to_string(&mut self, buf: &mut String) -> Result<usize, Error> { unimplemented!() }

  /// Use `std::sync::Arc::read_vectored(&mut self, bufs: &mut [IoSliceMut<'_>])` to obtain `Result<usize, Error>`.
  pub fn read_vectored(&mut self, bufs: &mut [IoSliceMut<'_>]) -> Result<usize, Error> { unimplemented!() }

  /// Use `std::sync::Arc::rewind(&mut self)` to obtain `Result<(), Error>`.
  pub fn rewind(&mut self) -> Result<(), Error> { unimplemented!() }

  /// Use `std::sync::Arc::seek(&mut self, pos: SeekFrom)` to obtain `Result<u64, Error>`.
  pub fn seek(&mut self, pos: SeekFrom) -> Result<u64, Error> { unimplemented!() }

  /// Use `std::sync::Arc::seek_relative(&mut self, offset: i64)` to obtain `Result<(), Error>`.
  pub fn seek_relative(&mut self, offset: i64) -> Result<(), Error> { unimplemented!() }

  /// Use `std::sync::Arc::share(&self)` to obtain `Self`.
  pub fn share(&self) -> Self { unimplemented!() }

  /// Use `std::sync::Arc::shrink( &self, ptr: NonNull<u8>, old_layout: Layout, new_layout: Layout, )` to obtain `Result<NonNull<[u8]>, AllocError>`.
  pub fn shrink( &self, ptr: NonNull<u8>, old_layout: Layout, new_layout: Layout, ) -> Result<NonNull<[u8]>, AllocError> { unimplemented!() }

  /// Use `std::sync::Arc::source(&self)` to obtain `Option<&(dyn Error + 'static)>`.
  pub fn source(&self) -> Option<&(dyn Error + 'static)> { unimplemented!() }

  /// Use `std::sync::Arc::stream_len(&mut self)` to obtain `Result<u64, Error>`.
  pub fn stream_len(&mut self) -> Result<u64, Error> { unimplemented!() }

  /// Use `std::sync::Arc::stream_position(&mut self)` to obtain `Result<u64, Error>`.
  pub fn stream_position(&mut self) -> Result<u64, Error> { unimplemented!() }

  /// Gets the number of strong (Arc) pointers to this allocation.
  pub fn strong_count(this: &Arc<T, A>) -> usize { unimplemented!() }

  /// Gets the number of strong (Arc) pointers to the allocation behind the given raw pointer.
  pub fn strong_count_from_raw(ptr: *const T) -> usize { unimplemented!() }

  /// Use `std::sync::Arc::take(self, limit: u64)` to obtain `Take<Self> ⓘwhere Self: Sized,`.
  pub fn take(self, limit: u64) -> Take<Self> ⓘwhere Self: Sized, { unimplemented!() }

  /// Use `std::sync::Arc::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Use `std::sync::Arc::to_string(&self)` to obtain `String`.
  pub fn to_string(&self) -> String { unimplemented!() }

  /// Constructs a new Arc<T> with a clone of value, returning an error if allocation fails
  pub fn try_clone_from_ref(value: &T) -> Result<Arc<T>, AllocError> { unimplemented!() }

  /// Constructs a new Arc<T> with a clone of value in the provided allocator, returning an error if allocation fails
  pub fn try_clone_from_ref_in( value: &T, alloc: A, ) -> Result<Arc<T, A>, AllocError> { unimplemented!() }

  /// Use `std::sync::Arc::try_from( boxed_slice: Arc<[T], A>, )` to obtain `Result<Arc<[T`.
  pub fn try_from( boxed_slice: Arc<[T], A>, ) -> Result<Arc<[T { unimplemented!() }

  /// Use `std::sync::Arc::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Attempts to map the value in an Arc, reusing the allocation if possible.
  pub fn try_map( this: Arc<T, A>, f: impl FnOnce(&T) -> R, ) -> <<R as Try>::Residual as Residual<Arc<<R as Try>::Output, A>>>::TryTypewhere R: Try, <R as Try>::Residual: Residual<Arc<<R as Try>::Output, A>>, { unimplemented!() }

  /// Constructs a new Arc<T>, returning an error if allocation fails.
  pub fn try_new(data: T) -> Result<Arc<T>, AllocError> { unimplemented!() }

  /// Constructs a new Arc<T, A> in the provided allocator, returning an error if allocation fails.
  pub fn try_new_in(data: T, alloc: A) -> Result<Arc<T, A>, AllocError> { unimplemented!() }

  /// Constructs a new Arc with uninitialized contents, returning an error if allocation fails.
  pub fn try_new_uninit() -> Result<Arc<MaybeUninit<T>>, AllocError> { unimplemented!() }

  /// Constructs a new Arc with uninitialized contents, in the provided allocator, returning an error if allocation fails.
  pub fn try_new_uninit_in(alloc: A) -> Result<Arc<MaybeUninit<T>, A>, AllocError> { unimplemented!() }

  /// Constructs a new Arc with uninitialized contents, with the memory being filled with 0 bytes, returning an error if allocation fails.
  pub fn try_new_zeroed() -> Result<Arc<MaybeUninit<T>>, AllocError> { unimplemented!() }

  /// Constructs a new Arc with uninitialized contents, with the memory being filled with 0 bytes, in the provided allocator, returning an error if allocation fails.
  pub fn try_new_zeroed_in(alloc: A) -> Result<Arc<MaybeUninit<T>, A>, AllocError> { unimplemented!() }

  /// Constructs a new Pin<Arc<T>>, return an error if allocation fails.
  pub fn try_pin(data: T) -> Result<Pin<Arc<T>>, AllocError> { unimplemented!() }

  /// Constructs a new Pin<Arc<T, A>> in the provided allocator, return an error if allocation fails.
  pub fn try_pin_in(data: T, alloc: A) -> Result<Pin<Arc<T, A>>, AllocError>where A: 'static, { unimplemented!() }

  /// Returns the inner value, if the Arc has exactly one strong reference.
  pub fn try_unwrap(this: Arc<T, A>) -> Result<T, Arc<T, A>> { unimplemented!() }

  /// Use `std::sync::Arc::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

  /// If we have the only reference to T then unwrap it. Otherwise, clone T and return the clone.
  pub fn unwrap_or_clone(this: Arc<T, A>) -> T { unimplemented!() }

  /// Gets the number of Weak pointers to this allocation.
  pub fn weak_count(this: &Arc<T, A>) -> usize { unimplemented!() }

  /// Use `std::sync::Arc::write(&mut self, buf: &[u8])` to obtain `Result<usize, Error>`.
  pub fn write(&mut self, buf: &[u8]) -> Result<usize, Error> { unimplemented!() }

  /// Use `std::sync::Arc::write_all(&mut self, buf: &[u8])` to obtain `Result<(), Error>`.
  pub fn write_all(&mut self, buf: &[u8]) -> Result<(), Error> { unimplemented!() }

  /// Use `std::sync::Arc::write_all_vectored(&mut self, bufs: &mut [IoSlice<'_>])` to obtain `Result<(), Error>`.
  pub fn write_all_vectored(&mut self, bufs: &mut [IoSlice<'_>]) -> Result<(), Error> { unimplemented!() }

  /// Use `std::sync::Arc::write_fmt(&mut self, fmt: Arguments<'_>)` to obtain `Result<(), Error>`.
  pub fn write_fmt(&mut self, fmt: Arguments<'_>) -> Result<(), Error> { unimplemented!() }

  /// Use `std::sync::Arc::write_vectored(&mut self, bufs: &[IoSlice<'_>])` to obtain `Result<usize, Error>`.
  pub fn write_vectored(&mut self, bufs: &[IoSlice<'_>]) -> Result<usize, Error> { unimplemented!() }

}
