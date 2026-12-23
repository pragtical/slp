use std::sync::SyncView;

/// SyncView provides mutable access, also referred to as exclusive access to the underlying value. However, it only permits immutable, or shared access to the underlying value when that value is Sync.
impl SyncView {

  /// Gets exclusive access to the underlying value.
  pub fn as_mut(&mut self) -> &mut T { unimplemented!() }

  /// Gets pinned exclusive access to the underlying value.
  pub fn as_pin_mut(self: Pin<&mut SyncView<T>>) -> Pin<&mut T> { unimplemented!() }

  /// Gets pinned shared access to the underlying value.
  pub fn as_pin_ref(self: Pin<&SyncView<T>>) -> Pin<&T> { unimplemented!() }

  /// Gets shared access to the underlying value.
  pub fn as_ref(&self) -> &T { unimplemented!() }

  /// Use `std::sync::SyncView::as_utf8_pattern(&self)` to obtain `Option<Utf8Pattern<'_>>`.
  pub fn as_utf8_pattern(&self) -> Option<Utf8Pattern<'_>> { unimplemented!() }

  /// Use `std::sync::SyncView::async_call( &self, args: Args, )` to obtain `<SyncView<F> as AsyncFnMut<Args>>::CallRefFuture<'_> ⓘ`.
  pub fn async_call( &self, args: Args, ) -> <SyncView<F> as AsyncFnMut<Args>>::CallRefFuture<'_> ⓘ { unimplemented!() }

  /// Use `std::sync::SyncView::async_call_mut( &mut self, args: Args, )` to obtain `<SyncView<F> as AsyncFnMut<Args>>::CallRefFuture<'_> ⓘ`.
  pub fn async_call_mut( &mut self, args: Args, ) -> <SyncView<F> as AsyncFnMut<Args>>::CallRefFuture<'_> ⓘ { unimplemented!() }

  /// Use `std::sync::SyncView::async_call_once( self, args: Args, )` to obtain `<SyncView<F> as AsyncFnOnce<Args>>::CallOnceFuture ⓘ`.
  pub fn async_call_once( self, args: Args, ) -> <SyncView<F> as AsyncFnOnce<Args>>::CallOnceFuture ⓘ { unimplemented!() }

  /// Use `std::sync::SyncView::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::sync::SyncView::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::sync::SyncView::call( &self, args: Args, )` to obtain `<SyncView<F> as FnOnce<Args>>::Output ⓘ`.
  pub fn call( &self, args: Args, ) -> <SyncView<F> as FnOnce<Args>>::Output ⓘ { unimplemented!() }

  /// Use `std::sync::SyncView::call_mut( &mut self, args: Args, )` to obtain `<SyncView<F> as FnOnce<Args>>::Output ⓘ`.
  pub fn call_mut( &mut self, args: Args, ) -> <SyncView<F> as FnOnce<Args>>::Output ⓘ { unimplemented!() }

  /// Use `std::sync::SyncView::call_once( self, args: Args, )` to obtain `<SyncView<F> as FnOnce<Args>>::Output ⓘ`.
  pub fn call_once( self, args: Args, ) -> <SyncView<F> as FnOnce<Args>>::Output ⓘ { unimplemented!() }

  /// Use `std::sync::SyncView::clamp(self, min: Self, max: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn clamp(self, min: Self, max: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::sync::SyncView::clamp_to(self, range: R)` to obtain `Selfwhere Self: Sized, R: ClampBounds<Self>,`.
  pub fn clamp_to(self, range: R) -> Selfwhere Self: Sized, R: ClampBounds<Self>, { unimplemented!() }

  /// Use `std::sync::SyncView::clone(&self)` to obtain `SyncView<T> ⓘ`.
  pub fn clone(&self) -> SyncView<T> ⓘ { unimplemented!() }

  /// Use `std::sync::SyncView::clone_from(&mut self, source: &Self)` to obtain `()`.
  pub fn clone_from(&mut self, source: &Self) -> () { unimplemented!() }

  /// Use `std::sync::SyncView::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `std::sync::SyncView::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Use `std::sync::SyncView::cmp(&self, other: &SyncView<T>)` to obtain `Ordering`.
  pub fn cmp(&self, other: &SyncView<T>) -> Ordering { unimplemented!() }

  /// Use `std::sync::SyncView::default()` to obtain `SyncView<T> ⓘ`.
  pub fn default() -> SyncView<T> ⓘ { unimplemented!() }

  /// Use `std::sync::SyncView::eq(&self, other: &SyncView<U>)` to obtain `bool`.
  pub fn eq(&self, other: &SyncView<U>) -> bool { unimplemented!() }

  /// Use `std::sync::SyncView::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Use `std::sync::SyncView::from(t: T)` to obtain `SyncView<T> ⓘ`.
  pub fn from(t: T) -> SyncView<T> ⓘ { unimplemented!() }

  /// Build a mutable reference to an SyncView<T> from a mutable reference to a T. This allows you to skip building an SyncView with SyncView::new.
  pub fn from_mut(r: &mut T) -> &mut SyncView<T> ⓘ { unimplemented!() }

  /// Build a pinned mutable reference to an SyncView<T> from a pinned mutable reference to a T. This allows you to skip building an SyncView with SyncView::new.
  pub fn from_pin_mut(r: Pin<&mut T>) -> Pin<&mut SyncView<T>> { unimplemented!() }

  /// Use `std::sync::SyncView::ge(&self, other: &Rhs)` to obtain `bool`.
  pub fn ge(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::sync::SyncView::gt(&self, other: &Rhs)` to obtain `bool`.
  pub fn gt(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::sync::SyncView::hash(&self, state: &mut H)` to obtain `()`.
  pub fn hash(&self, state: &mut H) -> () { unimplemented!() }

  /// Use `std::sync::SyncView::hash_slice(data: &[Self], state: &mut H)` to obtain `()`.
  pub fn hash_slice(data: &[Self], state: &mut H) -> () { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Use `std::sync::SyncView::into_future(self)` to obtain `<F as IntoFuture>::IntoFuture`.
  pub fn into_future(self) -> <F as IntoFuture>::IntoFuture { unimplemented!() }

  /// Unwrap the value contained in the SyncView
  pub fn into_inner(self) -> T { unimplemented!() }

  /// Use `std::sync::SyncView::into_searcher(self, haystack: &'a str)` to obtain `CharPredicateSearcher<'a, F>`.
  pub fn into_searcher(self, haystack: &'a str) -> CharPredicateSearcher<'a, F> { unimplemented!() }

  /// Use `std::sync::SyncView::is_contained_in(self, haystack: &'a str)` to obtain `bool`.
  pub fn is_contained_in(self, haystack: &'a str) -> bool { unimplemented!() }

  /// Use `std::sync::SyncView::is_prefix_of(self, haystack: &'a str)` to obtain `bool`.
  pub fn is_prefix_of(self, haystack: &'a str) -> bool { unimplemented!() }

  /// Use `std::sync::SyncView::is_suffix_of(self, haystack: &'a str)` to obtain `boolwhere CharPredicateSearcher<'a, F>: ReverseSearcher<'a>,`.
  pub fn is_suffix_of(self, haystack: &'a str) -> boolwhere CharPredicateSearcher<'a, F>: ReverseSearcher<'a>, { unimplemented!() }

  /// Use `std::sync::SyncView::le(&self, other: &Rhs)` to obtain `bool`.
  pub fn le(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::sync::SyncView::lt(&self, other: &Rhs)` to obtain `bool`.
  pub fn lt(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::sync::SyncView::max(self, other: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn max(self, other: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::sync::SyncView::min(self, other: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn min(self, other: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::sync::SyncView::ne(&self, other: &Rhs)` to obtain `bool`.
  pub fn ne(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Wrap a value in an SyncView
  pub fn new(t: T) -> SyncView<T> ⓘ { unimplemented!() }

  /// Use `std::sync::SyncView::partial_cmp(&self, other: &SyncView<U>)` to obtain `Option<Ordering>`.
  pub fn partial_cmp(&self, other: &SyncView<U>) -> Option<Ordering> { unimplemented!() }

  /// Use `std::sync::SyncView::poll( self: Pin<&mut SyncView<T>>, cx: &mut Context<'_>, )` to obtain `Poll<<SyncView<T> as Future>::Output>`.
  pub fn poll( self: Pin<&mut SyncView<T>>, cx: &mut Context<'_>, ) -> Poll<<SyncView<T> as Future>::Output> { unimplemented!() }

  /// Use `std::sync::SyncView::resume( self: Pin<&mut SyncView<G>>, arg: R, )` to obtain `CoroutineState<<SyncView<G> as Coroutine<R>>::Yield, <SyncView<G> as Coroutine<R>>::Return>`.
  pub fn resume( self: Pin<&mut SyncView<G>>, arg: R, ) -> CoroutineState<<SyncView<G> as Coroutine<R>>::Yield, <SyncView<G> as Coroutine<R>>::Return> { unimplemented!() }

  /// Use `std::sync::SyncView::strip_prefix_of(self, haystack: &'a str)` to obtain `Option<&'a str>`.
  pub fn strip_prefix_of(self, haystack: &'a str) -> Option<&'a str> { unimplemented!() }

  /// Use `std::sync::SyncView::strip_suffix_of(self, haystack: &'a str)` to obtain `Option<&'a str>where CharPredicateSearcher<'a, F>: ReverseSearcher<'a>,`.
  pub fn strip_suffix_of(self, haystack: &'a str) -> Option<&'a str>where CharPredicateSearcher<'a, F>: ReverseSearcher<'a>, { unimplemented!() }

  /// Use `std::sync::SyncView::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Use `std::sync::SyncView::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::sync::SyncView::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::sync::SyncView::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
