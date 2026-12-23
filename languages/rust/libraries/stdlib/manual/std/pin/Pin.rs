use std::pin::Pin;

/// A pointer which pins its pointee in place.
impl Pin {

  /// Use `std::pin::Pin::allocate(&self, layout: Layout)` to obtain `Result<NonNull<[u8]>, AllocError>`.
  pub fn allocate(&self, layout: Layout) -> Result<NonNull<[u8]>, AllocError> { unimplemented!() }

  /// Use `std::pin::Pin::allocate_zeroed(&self, layout: Layout)` to obtain `Result<NonNull<[u8]>, AllocError>`.
  pub fn allocate_zeroed(&self, layout: Layout) -> Result<NonNull<[u8]>, AllocError> { unimplemented!() }

  /// Gets Pin<&mut T> to the underlying pinned value from this nested Pin-pointer.
  pub fn as_deref_mut( self: Pin<&mut Pin<Ptr>>, ) -> Pin<&mut <Ptr as Deref>::Target>where Ptr: DerefMut, { unimplemented!() }

  /// Gets a mutable reference to the pinned value this Pin<Ptr> points to.
  pub fn as_mut(&mut self) -> Pin<&mut <Ptr as Deref>::Target>where Ptr: DerefMut, { unimplemented!() }

  /// Gets a shared reference to the pinned value this Pin points to.
  pub fn as_ref(&self) -> Pin<&<Ptr as Deref>::Target>where Ptr: Deref, { unimplemented!() }

  /// Use `std::pin::Pin::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::pin::Pin::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::pin::Pin::clamp(self, min: Self, max: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn clamp(self, min: Self, max: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::pin::Pin::clamp_to(self, range: R)` to obtain `Selfwhere Self: Sized, R: ClampBounds<Self>,`.
  pub fn clamp_to(self, range: R) -> Selfwhere Self: Sized, R: ClampBounds<Self>, { unimplemented!() }

  /// Use `std::pin::Pin::clone(&self)` to obtain `Pin<Ptr>`.
  pub fn clone(&self) -> Pin<Ptr> { unimplemented!() }

  /// Use `std::pin::Pin::clone_from(&mut self, source: &Self)` to obtain `()`.
  pub fn clone_from(&mut self, source: &Self) -> () { unimplemented!() }

  /// Use `std::pin::Pin::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `std::pin::Pin::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Use `std::pin::Pin::cmp(&self, other: &Pin<Ptr>)` to obtain `Ordering`.
  pub fn cmp(&self, other: &Pin<Ptr>) -> Ordering { unimplemented!() }

  /// Use `std::pin::Pin::deallocate(&self, ptr: NonNull<u8>, layout: Layout)` to obtain `()`.
  pub fn deallocate(&self, ptr: NonNull<u8>, layout: Layout) -> () { unimplemented!() }

  /// Use `std::pin::Pin::default()` to obtain `Pin<Box<T>>`.
  pub fn default() -> Pin<Box<T>> { unimplemented!() }

  /// Use `std::pin::Pin::deref(&self)` to obtain `&<Ptr as Deref>::Target`.
  pub fn deref(&self) -> &<Ptr as Deref>::Target { unimplemented!() }

  /// Use `std::pin::Pin::deref_mut(&mut self)` to obtain `&mut <Ptr as Deref>::Target`.
  pub fn deref_mut(&mut self) -> &mut <Ptr as Deref>::Target { unimplemented!() }

  /// Use `std::pin::Pin::eq(&self, other: &Pin<Q>)` to obtain `bool`.
  pub fn eq(&self, other: &Pin<Q>) -> bool { unimplemented!() }

  /// Use `std::pin::Pin::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Converts a Box<T> into a Pin<Box<T>>. If T does not implement Unpin, then *boxed will be pinned in memory and unable to be moved.
  pub fn from(boxed: Box<T, A>) -> Pin<Box<T, A>> { unimplemented!() }

  /// Use `std::pin::Pin::ge(&self, other: &Pin<Q>)` to obtain `bool`.
  pub fn ge(&self, other: &Pin<Q>) -> bool { unimplemented!() }

  /// Gets a mutable reference to the data inside of this Pin.
  pub fn get_mut(self) -> &'a mut Twhere T: Unpin, { unimplemented!() }

  /// Gets a shared reference out of a pin.
  pub fn get_ref(self) -> &'a T { unimplemented!() }

  /// Gets a mutable reference to the data inside of this Pin.
  pub fn get_unchecked_mut(self) -> &'a mut T { unimplemented!() }

  /// Use `std::pin::Pin::grow( &self, ptr: NonNull<u8>, old_layout: Layout, new_layout: Layout, )` to obtain `Result<NonNull<[u8]>, AllocError>`.
  pub fn grow( &self, ptr: NonNull<u8>, old_layout: Layout, new_layout: Layout, ) -> Result<NonNull<[u8]>, AllocError> { unimplemented!() }

  /// Use `std::pin::Pin::grow_zeroed( &self, ptr: NonNull<u8>, old_layout: Layout, new_layout: Layout, )` to obtain `Result<NonNull<[u8]>, AllocError>`.
  pub fn grow_zeroed( &self, ptr: NonNull<u8>, old_layout: Layout, new_layout: Layout, ) -> Result<NonNull<[u8]>, AllocError> { unimplemented!() }

  /// Use `std::pin::Pin::gt(&self, other: &Pin<Q>)` to obtain `bool`.
  pub fn gt(&self, other: &Pin<Q>) -> bool { unimplemented!() }

  /// Use `std::pin::Pin::hash(&self, state: &mut H)` to obtain `()`.
  pub fn hash(&self, state: &mut H) -> () { unimplemented!() }

  /// Use `std::pin::Pin::hash_slice(data: &[Self], state: &mut H)` to obtain `()`.
  pub fn hash_slice(data: &[Self], state: &mut H) -> () { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Use `std::pin::Pin::into_async_iter(self)` to obtain `<I as IntoAsyncIterator>::IntoAsyncIter`.
  pub fn into_async_iter(self) -> <I as IntoAsyncIterator>::IntoAsyncIter { unimplemented!() }

  /// Use `std::pin::Pin::into_future(self)` to obtain `<F as IntoFuture>::IntoFuture`.
  pub fn into_future(self) -> <F as IntoFuture>::IntoFuture { unimplemented!() }

  /// Unwraps this Pin<Ptr>, returning the underlying pointer.
  pub fn into_inner(pin: Pin<Ptr>) -> Ptr { unimplemented!() }

  /// Unwraps this Pin<Ptr>, returning the underlying Ptr.
  pub fn into_inner_unchecked(pin: Pin<Ptr>) -> Ptr { unimplemented!() }

  /// Converts this Pin<&mut T> into a Pin<&T> with the same lifetime.
  pub fn into_ref(self) -> Pin<&'a T> { unimplemented!() }

  /// Use `std::pin::Pin::le(&self, other: &Pin<Q>)` to obtain `bool`.
  pub fn le(&self, other: &Pin<Q>) -> bool { unimplemented!() }

  /// Use `std::pin::Pin::lt(&self, other: &Pin<Q>)` to obtain `bool`.
  pub fn lt(&self, other: &Pin<Q>) -> bool { unimplemented!() }

  /// Constructs a new pin by mapping the interior value.
  pub fn map_unchecked(self, func: F) -> Pin<&'a U>where F: FnOnce(&T) -> &U, U: ?Sized, { unimplemented!() }

  /// Constructs a new pin by mapping the interior value.
  pub fn map_unchecked_mut(self, func: F) -> Pin<&'a mut U>where F: FnOnce(&mut T) -> &mut U, U: ?Sized, { unimplemented!() }

  /// Use `std::pin::Pin::max(self, other: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn max(self, other: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::pin::Pin::min(self, other: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn min(self, other: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::pin::Pin::ne(&self, other: &Pin<Q>)` to obtain `bool`.
  pub fn ne(&self, other: &Pin<Q>) -> bool { unimplemented!() }

  /// Constructs a new Pin<Ptr> around a pointer to some data of a type that implements Unpin.
  pub fn new(pointer: Ptr) -> Pin<Ptr> { unimplemented!() }

  /// Constructs a new Pin<Ptr> around a reference to some data of a type that may or may not implement Unpin.
  pub fn new_unchecked(pointer: Ptr) -> Pin<Ptr> { unimplemented!() }

  /// Use `std::pin::Pin::partial_cmp(&self, other: &Pin<Q>)` to obtain `Option<Ordering>`.
  pub fn partial_cmp(&self, other: &Pin<Q>) -> Option<Ordering> { unimplemented!() }

  /// Use `std::pin::Pin::poll( self: Pin<&mut Pin<P>>, cx: &mut Context<'_>, )` to obtain `Poll<<Pin<P> as Future>::Output>`.
  pub fn poll( self: Pin<&mut Pin<P>>, cx: &mut Context<'_>, ) -> Poll<<Pin<P> as Future>::Output> { unimplemented!() }

  /// Use `std::pin::Pin::poll_next( self: Pin<&mut Pin<P>>, cx: &mut Context<'_>, )` to obtain `Poll<Option<<Pin<P> as AsyncIterator>::Item>>`.
  pub fn poll_next( self: Pin<&mut Pin<P>>, cx: &mut Context<'_>, ) -> Poll<Option<<Pin<P> as AsyncIterator>::Item>> { unimplemented!() }

  /// Use `std::pin::Pin::resume( self: Pin<&mut Pin<&mut G>>, arg: R, )` to obtain `CoroutineState<<Pin<&mut G> as Coroutine<R>>::Yield, <Pin<&mut G> as Coroutine<R>>::Return>`.
  pub fn resume( self: Pin<&mut Pin<&mut G>>, arg: R, ) -> CoroutineState<<Pin<&mut G> as Coroutine<R>>::Yield, <Pin<&mut G> as Coroutine<R>>::Return> { unimplemented!() }

  /// Assigns a new value to the memory location pointed to by the Pin<Ptr>.
  pub fn set(&mut self, value: <Ptr as Deref>::Target) -> () { unimplemented!() }

  /// Use `std::pin::Pin::shrink( &self, ptr: NonNull<u8>, old_layout: Layout, new_layout: Layout, )` to obtain `Result<NonNull<[u8]>, AllocError>`.
  pub fn shrink( &self, ptr: NonNull<u8>, old_layout: Layout, new_layout: Layout, ) -> Result<NonNull<[u8]>, AllocError> { unimplemented!() }

  /// Use `std::pin::Pin::size_hint(&self)` to obtain `(usize, Option<usize>)`.
  pub fn size_hint(&self) -> (usize, Option<usize>) { unimplemented!() }

  /// Gets a pinning mutable reference from a static mutable reference.
  pub fn static_mut(r: &'static mut T) -> Pin<&'static mut T> { unimplemented!() }

  /// Gets a pinning reference from a &'static reference.
  pub fn static_ref(r: &'static T) -> Pin<&'static T> { unimplemented!() }

  /// Use `std::pin::Pin::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Use `std::pin::Pin::to_string(&self)` to obtain `String`.
  pub fn to_string(&self) -> String { unimplemented!() }

  /// Use `std::pin::Pin::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::pin::Pin::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::pin::Pin::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
