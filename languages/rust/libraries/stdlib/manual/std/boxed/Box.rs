use std::boxed::Box;

/// A pointer type that uniquely owns a heap allocation of type T.
impl Box {

  /// Use `std::boxed::Box::advance_back_by(&mut self, n: usize)` to obtain `Result<(), NonZero<usize>>`.
  pub fn advance_back_by(&mut self, n: usize) -> Result<(), NonZero<usize>> { unimplemented!() }

  /// Use `std::boxed::Box::advance_by(&mut self, n: usize)` to obtain `Result<(), NonZero<usize>>`.
  pub fn advance_by(&mut self, n: usize) -> Result<(), NonZero<usize>> { unimplemented!() }

  /// Use `std::boxed::Box::all(&mut self, f: F)` to obtain `boolwhere Self: Sized, F: FnMut(Self::Item) -> bool,`.
  pub fn all(&mut self, f: F) -> boolwhere Self: Sized, F: FnMut(Self::Item) -> bool, { unimplemented!() }

  /// Use `std::boxed::Box::allocate(&self, layout: Layout)` to obtain `Result<NonNull<[u8]>, AllocError>`.
  pub fn allocate(&self, layout: Layout) -> Result<NonNull<[u8]>, AllocError> { unimplemented!() }

  /// Use `std::boxed::Box::allocate_zeroed(&self, layout: Layout)` to obtain `Result<NonNull<[u8]>, AllocError>`.
  pub fn allocate_zeroed(&self, layout: Layout) -> Result<NonNull<[u8]>, AllocError> { unimplemented!() }

  /// Returns a reference to the underlying allocator.
  pub fn allocator(b: &Box<T, A>) -> &A { unimplemented!() }

  /// Use `std::boxed::Box::any(&mut self, f: F)` to obtain `boolwhere Self: Sized, F: FnMut(Self::Item) -> bool,`.
  pub fn any(&mut self, f: F) -> boolwhere Self: Sized, F: FnMut(Self::Item) -> bool, { unimplemented!() }

  /// Use `std::boxed::Box::array_chunks(self)` to obtain `ArrayChunks<Self, N> ⓘwhere Self: Sized,`.
  pub fn array_chunks(self) -> ArrayChunks<Self, N> ⓘwhere Self: Sized, { unimplemented!() }

  /// Use `std::boxed::Box::as_fd(&self)` to obtain `BorrowedFd<'_>`.
  pub fn as_fd(&self) -> BorrowedFd<'_> { unimplemented!() }

  /// Use `std::boxed::Box::as_handle(&self)` to obtain `BorrowedHandle<'_>`.
  pub fn as_handle(&self) -> BorrowedHandle<'_> { unimplemented!() }

  /// Use `std::boxed::Box::as_mut(&mut self)` to obtain `&mut T`.
  pub fn as_mut(&mut self) -> &mut T { unimplemented!() }

  /// Returns a raw mutable pointer to the Box’s contents.
  pub fn as_mut_ptr(b: &mut Box<T, A>) -> *mut T { unimplemented!() }

  /// Returns a NonNull pointer to the Box’s contents.
  pub fn as_non_null(b: &mut Box<T, A>) -> NonNull<T> { unimplemented!() }

  /// Returns a raw pointer to the Box’s contents.
  pub fn as_ptr(b: &Box<T, A>) -> *const T { unimplemented!() }

  /// Use `std::boxed::Box::as_raw_fd(&self)` to obtain `RawFd`.
  pub fn as_raw_fd(&self) -> RawFd { unimplemented!() }

  /// Use `std::boxed::Box::as_ref(&self)` to obtain `&T`.
  pub fn as_ref(&self) -> &T { unimplemented!() }

  /// Use `std::boxed::Box::as_socket(&self)` to obtain `BorrowedSocket<'_>`.
  pub fn as_socket(&self) -> BorrowedSocket<'_> { unimplemented!() }

  /// Use `std::boxed::Box::as_utf8_pattern(&self)` to obtain `Option<Utf8Pattern<'_>>`.
  pub fn as_utf8_pattern(&self) -> Option<Utf8Pattern<'_>> { unimplemented!() }

  /// Converts to Box<T, A>.
  pub fn assume_init(self) -> Box<T, A> { unimplemented!() }

  /// Use `std::boxed::Box::async_call( &self, args: Args, )` to obtain `<Box<F, A> as AsyncFnMut<Args>>::CallRefFuture<'_>`.
  pub fn async_call( &self, args: Args, ) -> <Box<F, A> as AsyncFnMut<Args>>::CallRefFuture<'_> { unimplemented!() }

  /// Use `std::boxed::Box::async_call_mut( &mut self, args: Args, )` to obtain `<Box<F, A> as AsyncFnMut<Args>>::CallRefFuture<'_>`.
  pub fn async_call_mut( &mut self, args: Args, ) -> <Box<F, A> as AsyncFnMut<Args>>::CallRefFuture<'_> { unimplemented!() }

  /// Use `std::boxed::Box::async_call_once( self, args: Args, )` to obtain `<Box<F, A> as AsyncFnOnce<Args>>::CallOnceFuture`.
  pub fn async_call_once( self, args: Args, ) -> <Box<F, A> as AsyncFnOnce<Args>>::CallOnceFuture { unimplemented!() }

  /// Use `std::boxed::Box::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::boxed::Box::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::boxed::Box::by_ref(&mut self)` to obtain `&mut Selfwhere Self: Sized,`.
  pub fn by_ref(&mut self) -> &mut Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::boxed::Box::bytes(self)` to obtain `Bytes<Self> ⓘwhere Self: Sized,`.
  pub fn bytes(self) -> Bytes<Self> ⓘwhere Self: Sized, { unimplemented!() }

  /// Use `std::boxed::Box::call( &self, args: Args, )` to obtain `<Box<F, A> as FnOnce<Args>>::Output`.
  pub fn call( &self, args: Args, ) -> <Box<F, A> as FnOnce<Args>>::Output { unimplemented!() }

  /// Use `std::boxed::Box::call_mut( &mut self, args: Args, )` to obtain `<Box<F, A> as FnOnce<Args>>::Output`.
  pub fn call_mut( &mut self, args: Args, ) -> <Box<F, A> as FnOnce<Args>>::Output { unimplemented!() }

  /// Use `std::boxed::Box::call_once( self, args: Args, )` to obtain `<Box<F, A> as FnOnce<Args>>::Output`.
  pub fn call_once( self, args: Args, ) -> <Box<F, A> as FnOnce<Args>>::Output { unimplemented!() }

  /// Use `std::boxed::Box::cause(&self)` to obtain `Option<&dyn Error>`.
  pub fn cause(&self) -> Option<&dyn Error> { unimplemented!() }

  /// Use `std::boxed::Box::chain(self, other: U)` to obtain `Chain<Self, <U as IntoIterator>::IntoIter> ⓘwhere Self: Sized, U: IntoIterator<Item = Self::Item>,`.
  pub fn chain(self, other: U) -> Chain<Self, <U as IntoIterator>::IntoIter> ⓘwhere Self: Sized, U: IntoIterator<Item = Self::Item>, { unimplemented!() }

  /// Use `std::boxed::Box::clamp(self, min: Self, max: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn clamp(self, min: Self, max: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::boxed::Box::clamp_to(self, range: R)` to obtain `Selfwhere Self: Sized, R: ClampBounds<Self>,`.
  pub fn clamp_to(self, range: R) -> Selfwhere Self: Sized, R: ClampBounds<Self>, { unimplemented!() }

  /// Returns a new box with a clone() of this box’s contents.
  pub fn clone(&self) -> Box<T, A> { unimplemented!() }

  /// Copies source’s contents into self without creating a new allocation.
  pub fn clone_from(&mut self, source: &Box<T, A>) -> () { unimplemented!() }

  /// Allocates memory on the heap then clones src into it.
  pub fn clone_from_ref(src: &T) -> Box<T> { unimplemented!() }

  /// Allocates memory in the given allocator then clones src into it.
  pub fn clone_from_ref_in(src: &T, alloc: A) -> Box<T, A> { unimplemented!() }

  /// Use `std::boxed::Box::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `std::boxed::Box::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Use `std::boxed::Box::cloned(self)` to obtain `Cloned<Self> ⓘwhere T: Clone + 'a, Self: Sized + Iterator<Item = &'a T>,`.
  pub fn cloned(self) -> Cloned<Self> ⓘwhere T: Clone + 'a, Self: Sized + Iterator<Item = &'a T>, { unimplemented!() }

  /// Use `std::boxed::Box::cmp(self, other: I)` to obtain `Orderingwhere I: IntoIterator<Item = Self::Item>, Self::Item: Ord, Self: Sized,`.
  pub fn cmp(self, other: I) -> Orderingwhere I: IntoIterator<Item = Self::Item>, Self::Item: Ord, Self: Sized, { unimplemented!() }

  /// Use `std::boxed::Box::cmp_by(self, other: I, cmp: F)` to obtain `Orderingwhere Self: Sized, I: IntoIterator, F: FnMut(Self::Item, <I as IntoIterator>::Item) -> Ordering,`.
  pub fn cmp_by(self, other: I, cmp: F) -> Orderingwhere Self: Sized, I: IntoIterator, F: FnMut(Self::Item, <I as IntoIterator>::Item) -> Ordering, { unimplemented!() }

  /// Use `std::boxed::Box::collect(self)` to obtain `Bwhere B: FromIterator<Self::Item>, Self: Sized,`.
  pub fn collect(self) -> Bwhere B: FromIterator<Self::Item>, Self: Sized, { unimplemented!() }

  /// Use `std::boxed::Box::collect_into(self, collection: &mut E)` to obtain `&mut Ewhere E: Extend<Self::Item>, Self: Sized,`.
  pub fn collect_into(self, collection: &mut E) -> &mut Ewhere E: Extend<Self::Item>, Self: Sized, { unimplemented!() }

  /// Use `std::boxed::Box::consume(&mut self, amt: usize)` to obtain `()`.
  pub fn consume(&mut self, amt: usize) -> () { unimplemented!() }

  /// Use `std::boxed::Box::copied(self)` to obtain `Copied<Self> ⓘwhere T: Copy + 'a, Self: Sized + Iterator<Item = &'a T>,`.
  pub fn copied(self) -> Copied<Self> ⓘwhere T: Copy + 'a, Self: Sized + Iterator<Item = &'a T>, { unimplemented!() }

  /// Use `std::boxed::Box::count(self)` to obtain `usizewhere Self: Sized,`.
  pub fn count(self) -> usizewhere Self: Sized, { unimplemented!() }

  /// Use `std::boxed::Box::cycle(self)` to obtain `Cycle<Self> ⓘwhere Self: Sized + Clone,`.
  pub fn cycle(self) -> Cycle<Self> ⓘwhere Self: Sized + Clone, { unimplemented!() }

  /// Use `std::boxed::Box::deallocate(&self, ptr: NonNull<u8>, layout: Layout)` to obtain `()`.
  pub fn deallocate(&self, ptr: NonNull<u8>, layout: Layout) -> () { unimplemented!() }

  /// Creates a Box<T>, with the Default value for T.
  pub fn default() -> Box<T> { unimplemented!() }

  /// Use `std::boxed::Box::deref(&self)` to obtain `&T`.
  pub fn deref(&self) -> &T { unimplemented!() }

  /// Use `std::boxed::Box::deref_mut(&mut self)` to obtain `&mut T`.
  pub fn deref_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::boxed::Box::description(&self)` to obtain `&str`.
  pub fn description(&self) -> &str { unimplemented!() }

  /// Attempts to downcast the box to a concrete type.
  pub fn downcast(self) -> Result<Box<T, A>, Box<dyn Any, A>>where T: Any, { unimplemented!() }

  /// Downcasts the box to a concrete type.
  pub fn downcast_unchecked(self) -> Box<T, A>where T: Any, { unimplemented!() }

  /// Use `std::boxed::Box::drop(&mut self)` to obtain `()`.
  pub fn drop(&mut self) -> () { unimplemented!() }

  /// Use `std::boxed::Box::enumerate(self)` to obtain `Enumerate<Self> ⓘwhere Self: Sized,`.
  pub fn enumerate(self) -> Enumerate<Self> ⓘwhere Self: Sized, { unimplemented!() }

  /// Use `std::boxed::Box::eq(self, other: I)` to obtain `boolwhere I: IntoIterator, Self::Item: PartialEq<<I as IntoIterator>::Item>, Self: Sized,`.
  pub fn eq(self, other: I) -> boolwhere I: IntoIterator, Self::Item: PartialEq<<I as IntoIterator>::Item>, Self: Sized, { unimplemented!() }

  /// Use `std::boxed::Box::eq_by(self, other: I, eq: F)` to obtain `boolwhere Self: Sized, I: IntoIterator, F: FnMut(Self::Item, <I as IntoIterator>::Item) -> bool,`.
  pub fn eq_by(self, other: I, eq: F) -> boolwhere Self: Sized, I: IntoIterator, F: FnMut(Self::Item, <I as IntoIterator>::Item) -> bool, { unimplemented!() }

  /// Use `std::boxed::Box::extend(&mut self, iter: I)` to obtain `()`.
  pub fn extend(&mut self, iter: I) -> () { unimplemented!() }

  /// Use `std::boxed::Box::extend_one(&mut self, item: T)` to obtain `()`.
  pub fn extend_one(&mut self, item: T) -> () { unimplemented!() }

  /// Use `std::boxed::Box::extend_reserve(&mut self, additional: usize)` to obtain `()`.
  pub fn extend_reserve(&mut self, additional: usize) -> () { unimplemented!() }

  /// Use `std::boxed::Box::fill_buf(&mut self)` to obtain `Result<&[u8], Error>`.
  pub fn fill_buf(&mut self) -> Result<&[u8], Error> { unimplemented!() }

  /// Use `std::boxed::Box::fill_bytes(&mut self, bytes: &mut [u8])` to obtain `()`.
  pub fn fill_bytes(&mut self, bytes: &mut [u8]) -> () { unimplemented!() }

  /// Use `std::boxed::Box::filter(self, predicate: P)` to obtain `Filter<Self, P> ⓘwhere Self: Sized, P: FnMut(&Self::Item) -> bool,`.
  pub fn filter(self, predicate: P) -> Filter<Self, P> ⓘwhere Self: Sized, P: FnMut(&Self::Item) -> bool, { unimplemented!() }

  /// Use `std::boxed::Box::filter_map(self, f: F)` to obtain `FilterMap<Self, F> ⓘwhere Self: Sized, F: FnMut(Self::Item) -> Option<B>,`.
  pub fn filter_map(self, f: F) -> FilterMap<Self, F> ⓘwhere Self: Sized, F: FnMut(Self::Item) -> Option<B>, { unimplemented!() }

  /// Use `std::boxed::Box::find(&mut self, predicate: P)` to obtain `Option<Self::Item>where Self: Sized, P: FnMut(&Self::Item) -> bool,`.
  pub fn find(&mut self, predicate: P) -> Option<Self::Item>where Self: Sized, P: FnMut(&Self::Item) -> bool, { unimplemented!() }

  /// Use `std::boxed::Box::find_map(&mut self, f: F)` to obtain `Option<B>where Self: Sized, F: FnMut(Self::Item) -> Option<B>,`.
  pub fn find_map(&mut self, f: F) -> Option<B>where Self: Sized, F: FnMut(Self::Item) -> Option<B>, { unimplemented!() }

  /// Use `std::boxed::Box::finish(&self)` to obtain `u64`.
  pub fn finish(&self) -> u64 { unimplemented!() }

  /// Use `std::boxed::Box::flat_map(self, f: F)` to obtain `FlatMap<Self, U, F> ⓘwhere Self: Sized, U: IntoIterator, F: FnMut(Self::Item) -> U,`.
  pub fn flat_map(self, f: F) -> FlatMap<Self, U, F> ⓘwhere Self: Sized, U: IntoIterator, F: FnMut(Self::Item) -> U, { unimplemented!() }

  /// Use `std::boxed::Box::flatten(self)` to obtain `Flatten<Self> ⓘwhere Self: Sized, Self::Item: IntoIterator,`.
  pub fn flatten(self) -> Flatten<Self> ⓘwhere Self: Sized, Self::Item: IntoIterator, { unimplemented!() }

  /// Use `std::boxed::Box::flush(&mut self)` to obtain `Result<(), Error>`.
  pub fn flush(&mut self) -> Result<(), Error> { unimplemented!() }

  /// Use `std::boxed::Box::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Use `std::boxed::Box::fold(self, init: B, f: F)` to obtain `Bwhere Self: Sized, F: FnMut(B, Self::Item) -> B,`.
  pub fn fold(self, init: B, f: F) -> Bwhere Self: Sized, F: FnMut(B, Self::Item) -> B, { unimplemented!() }

  /// Use `std::boxed::Box::for_each(self, f: F)` to obtain `()`.
  pub fn for_each(self, f: F) -> () { unimplemented!() }

  /// Converts a &CStr into a Box<CStr>, by copying the contents into a newly allocated Box.
  pub fn from(s: &CStr) -> Box<CStr> { unimplemented!() }

  /// Use `std::boxed::Box::from_iter(iter: I)` to obtain `Box<str>where I: IntoIterator<Item = &'a char>,`.
  pub fn from_iter(iter: I) -> Box<str>where I: IntoIterator<Item = &'a char>, { unimplemented!() }

  /// Constructs a box from a NonNull pointer.
  pub fn from_non_null(ptr: NonNull<T>) -> Box<T> { unimplemented!() }

  /// Constructs a box from a NonNull pointer in the given allocator.
  pub fn from_non_null_in(raw: NonNull<T>, alloc: A) -> Box<T, A> { unimplemented!() }

  /// Constructs a box from a raw pointer.
  pub fn from_raw(raw: *mut T) -> Box<T> { unimplemented!() }

  /// Constructs a box from a raw pointer in the given allocator.
  pub fn from_raw_in(raw: *mut T, alloc: A) -> Box<T, A> { unimplemented!() }

  /// Use `std::boxed::Box::fuse(self)` to obtain `Fuse<Self> ⓘwhere Self: Sized,`.
  pub fn fuse(self) -> Fuse<Self> ⓘwhere Self: Sized, { unimplemented!() }

  /// Use `std::boxed::Box::ge(self, other: I)` to obtain `boolwhere I: IntoIterator, Self::Item: PartialOrd<<I as IntoIterator>::Item>, Self: Sized,`.
  pub fn ge(self, other: I) -> boolwhere I: IntoIterator, Self::Item: PartialOrd<<I as IntoIterator>::Item>, Self: Sized, { unimplemented!() }

  /// Use `std::boxed::Box::grow( &self, ptr: NonNull<u8>, old_layout: Layout, new_layout: Layout, )` to obtain `Result<NonNull<[u8]>, AllocError>`.
  pub fn grow( &self, ptr: NonNull<u8>, old_layout: Layout, new_layout: Layout, ) -> Result<NonNull<[u8]>, AllocError> { unimplemented!() }

  /// Use `std::boxed::Box::grow_zeroed( &self, ptr: NonNull<u8>, old_layout: Layout, new_layout: Layout, )` to obtain `Result<NonNull<[u8]>, AllocError>`.
  pub fn grow_zeroed( &self, ptr: NonNull<u8>, old_layout: Layout, new_layout: Layout, ) -> Result<NonNull<[u8]>, AllocError> { unimplemented!() }

  /// Use `std::boxed::Box::gt(self, other: I)` to obtain `boolwhere I: IntoIterator, Self::Item: PartialOrd<<I as IntoIterator>::Item>, Self: Sized,`.
  pub fn gt(self, other: I) -> boolwhere I: IntoIterator, Self::Item: PartialOrd<<I as IntoIterator>::Item>, Self: Sized, { unimplemented!() }

  /// Use `std::boxed::Box::has_data_left(&mut self)` to obtain `Result<bool, Error>`.
  pub fn has_data_left(&mut self) -> Result<bool, Error> { unimplemented!() }

  /// Use `std::boxed::Box::hash(&self, state: &mut H)` to obtain `()`.
  pub fn hash(&self, state: &mut H) -> () { unimplemented!() }

  /// Use `std::boxed::Box::hash_slice(data: &[Self], state: &mut H)` to obtain `()`.
  pub fn hash_slice(data: &[Self], state: &mut H) -> () { unimplemented!() }

  /// Use `std::boxed::Box::inspect(self, f: F)` to obtain `Inspect<Self, F> ⓘwhere Self: Sized, F: FnMut(&Self::Item),`.
  pub fn inspect(self, f: F) -> Inspect<Self, F> ⓘwhere Self: Sized, F: FnMut(&Self::Item), { unimplemented!() }

  /// Use `std::boxed::Box::intersperse(self, separator: Self::Item)` to obtain `Intersperse<Self> ⓘwhere Self: Sized, Self::Item: Clone,`.
  pub fn intersperse(self, separator: Self::Item) -> Intersperse<Self> ⓘwhere Self: Sized, Self::Item: Clone, { unimplemented!() }

  /// Use `std::boxed::Box::intersperse_with(self, separator: G)` to obtain `IntersperseWith<Self, G> ⓘwhere Self: Sized, G: FnMut() -> Self::Item,`.
  pub fn intersperse_with(self, separator: G) -> IntersperseWith<Self, G> ⓘwhere Self: Sized, G: FnMut() -> Self::Item, { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Converts the boxed slice into a boxed array.
  pub fn into_array(self) -> Result<Box<[T { unimplemented!() }

  /// Use `std::boxed::Box::into_async_iter(self)` to obtain `<I as IntoAsyncIterator>::IntoAsyncIter`.
  pub fn into_async_iter(self) -> <I as IntoAsyncIterator>::IntoAsyncIter { unimplemented!() }

  /// Converts a Box<T> into a Box<[T]>
  pub fn into_boxed_slice(boxed: Box<T, A>) -> Box<[T], A> { unimplemented!() }

  /// Use `std::boxed::Box::into_future(self)` to obtain `<F as IntoFuture>::IntoFuture`.
  pub fn into_future(self) -> <F as IntoFuture>::IntoFuture { unimplemented!() }

  /// Consumes the Box, returning the wrapped value.
  pub fn into_inner(boxed: Box<T, A>) -> T { unimplemented!() }

  /// Use `std::boxed::Box::into_iter(self)` to obtain `IntoIter<T, A> ⓘ`.
  pub fn into_iter(self) -> IntoIter<T, A> ⓘ { unimplemented!() }

  /// Consumes the Box, returning a wrapped NonNull pointer.
  pub fn into_non_null(b: Box<T>) -> NonNull<T> { unimplemented!() }

  /// Consumes the Box, returning a wrapped NonNull pointer and the allocator.
  pub fn into_non_null_with_allocator(b: Box<T, A>) -> (NonNull<T>, A) { unimplemented!() }

  /// Converts a Box<T> into a Pin<Box<T>>. If T does not implement Unpin, then *boxed will be pinned in memory and unable to be moved.
  pub fn into_pin(boxed: Box<T, A>) -> Pin<Box<T, A>>where A: StaticAllocator, { unimplemented!() }

  /// Consumes the Box, returning a wrapped raw pointer.
  pub fn into_raw(b: Box<T>) -> *mut T { unimplemented!() }

  /// Consumes the Box, returning a wrapped raw pointer and the allocator.
  pub fn into_raw_with_allocator(b: Box<T, A>) -> (*mut T, A) { unimplemented!() }

  /// Use `std::boxed::Box::into_searcher(self, haystack: &'a str)` to obtain `CharPredicateSearcher<'a, F>`.
  pub fn into_searcher(self, haystack: &'a str) -> CharPredicateSearcher<'a, F> { unimplemented!() }

  /// Use `std::boxed::Box::is_contained_in(self, haystack: &'a str)` to obtain `bool`.
  pub fn is_contained_in(self, haystack: &'a str) -> bool { unimplemented!() }

  /// Use `std::boxed::Box::is_empty(&self)` to obtain `bool`.
  pub fn is_empty(&self) -> bool { unimplemented!() }

  /// Use `std::boxed::Box::is_partitioned(self, predicate: P)` to obtain `boolwhere Self: Sized, P: FnMut(Self::Item) -> bool,`.
  pub fn is_partitioned(self, predicate: P) -> boolwhere Self: Sized, P: FnMut(Self::Item) -> bool, { unimplemented!() }

  /// Use `std::boxed::Box::is_prefix_of(self, haystack: &'a str)` to obtain `bool`.
  pub fn is_prefix_of(self, haystack: &'a str) -> bool { unimplemented!() }

  /// Use `std::boxed::Box::is_read_vectored(&self)` to obtain `bool`.
  pub fn is_read_vectored(&self) -> bool { unimplemented!() }

  /// Use `std::boxed::Box::is_sorted(self)` to obtain `boolwhere Self: Sized, Self::Item: PartialOrd,`.
  pub fn is_sorted(self) -> boolwhere Self: Sized, Self::Item: PartialOrd, { unimplemented!() }

  /// Use `std::boxed::Box::is_sorted_by(self, compare: F)` to obtain `boolwhere Self: Sized, F: FnMut(&Self::Item, &Self::Item) -> bool,`.
  pub fn is_sorted_by(self, compare: F) -> boolwhere Self: Sized, F: FnMut(&Self::Item, &Self::Item) -> bool, { unimplemented!() }

  /// Use `std::boxed::Box::is_sorted_by_key(self, f: F)` to obtain `boolwhere Self: Sized, F: FnMut(Self::Item) -> K, K: PartialOrd,`.
  pub fn is_sorted_by_key(self, f: F) -> boolwhere Self: Sized, F: FnMut(Self::Item) -> K, K: PartialOrd, { unimplemented!() }

  /// Use `std::boxed::Box::is_suffix_of(self, haystack: &'a str)` to obtain `boolwhere CharPredicateSearcher<'a, F>: ReverseSearcher<'a>,`.
  pub fn is_suffix_of(self, haystack: &'a str) -> boolwhere CharPredicateSearcher<'a, F>: ReverseSearcher<'a>, { unimplemented!() }

  /// Use `std::boxed::Box::is_write_vectored(&self)` to obtain `bool`.
  pub fn is_write_vectored(&self) -> bool { unimplemented!() }

  /// Use `std::boxed::Box::last(self)` to obtain `Option<<I as Iterator>::Item>`.
  pub fn last(self) -> Option<<I as Iterator>::Item> { unimplemented!() }

  /// Use `std::boxed::Box::le(self, other: I)` to obtain `boolwhere I: IntoIterator, Self::Item: PartialOrd<<I as IntoIterator>::Item>, Self: Sized,`.
  pub fn le(self, other: I) -> boolwhere I: IntoIterator, Self::Item: PartialOrd<<I as IntoIterator>::Item>, Self: Sized, { unimplemented!() }

  /// Consumes and leaks the Box, returning a mutable reference, &'a mut T.
  pub fn leak(b: Box<T, A>) -> &'a mut Twhere A: 'a, { unimplemented!() }

  /// Use `std::boxed::Box::len(&self)` to obtain `usize`.
  pub fn len(&self) -> usize { unimplemented!() }

  /// Use `std::boxed::Box::lines(self)` to obtain `Lines<Self> ⓘwhere Self: Sized,`.
  pub fn lines(self) -> Lines<Self> ⓘwhere Self: Sized, { unimplemented!() }

  /// Use `std::boxed::Box::lt(self, other: I)` to obtain `boolwhere I: IntoIterator, Self::Item: PartialOrd<<I as IntoIterator>::Item>, Self: Sized,`.
  pub fn lt(self, other: I) -> boolwhere I: IntoIterator, Self::Item: PartialOrd<<I as IntoIterator>::Item>, Self: Sized, { unimplemented!() }

  /// Maps the value in a box, reusing the allocation if possible.
  pub fn map(this: Box<T, A>, f: impl FnOnce(T) -> U) -> Box<U, A> { unimplemented!() }

  /// Use `std::boxed::Box::map_while(self, predicate: P)` to obtain `MapWhile<Self, P> ⓘwhere Self: Sized, P: FnMut(Self::Item) -> Option<B>,`.
  pub fn map_while(self, predicate: P) -> MapWhile<Self, P> ⓘwhere Self: Sized, P: FnMut(Self::Item) -> Option<B>, { unimplemented!() }

  /// Use `std::boxed::Box::map_windows(self, f: F)` to obtain `MapWindows<Self, F, N> ⓘwhere Self: Sized, F: FnMut(&[Self::Item`.
  pub fn map_windows(self, f: F) -> MapWindows<Self, F, N> ⓘwhere Self: Sized, F: FnMut(&[Self::Item { unimplemented!() }

  /// Use `std::boxed::Box::max(self)` to obtain `Option<Self::Item>where Self: Sized, Self::Item: Ord,`.
  pub fn max(self) -> Option<Self::Item>where Self: Sized, Self::Item: Ord, { unimplemented!() }

  /// Use `std::boxed::Box::max_by(self, compare: F)` to obtain `Option<Self::Item>where Self: Sized, F: FnMut(&Self::Item, &Self::Item) -> Ordering,`.
  pub fn max_by(self, compare: F) -> Option<Self::Item>where Self: Sized, F: FnMut(&Self::Item, &Self::Item) -> Ordering, { unimplemented!() }

  /// Use `std::boxed::Box::max_by_key(self, f: F)` to obtain `Option<Self::Item>where B: Ord, Self: Sized, F: FnMut(&Self::Item) -> B,`.
  pub fn max_by_key(self, f: F) -> Option<Self::Item>where B: Ord, Self: Sized, F: FnMut(&Self::Item) -> B, { unimplemented!() }

  /// Use `std::boxed::Box::min(self)` to obtain `Option<Self::Item>where Self: Sized, Self::Item: Ord,`.
  pub fn min(self) -> Option<Self::Item>where Self: Sized, Self::Item: Ord, { unimplemented!() }

  /// Use `std::boxed::Box::min_by(self, compare: F)` to obtain `Option<Self::Item>where Self: Sized, F: FnMut(&Self::Item, &Self::Item) -> Ordering,`.
  pub fn min_by(self, compare: F) -> Option<Self::Item>where Self: Sized, F: FnMut(&Self::Item, &Self::Item) -> Ordering, { unimplemented!() }

  /// Use `std::boxed::Box::min_by_key(self, f: F)` to obtain `Option<Self::Item>where B: Ord, Self: Sized, F: FnMut(&Self::Item) -> B,`.
  pub fn min_by_key(self, f: F) -> Option<Self::Item>where B: Ord, Self: Sized, F: FnMut(&Self::Item) -> B, { unimplemented!() }

  /// Use `std::boxed::Box::ne(self, other: I)` to obtain `boolwhere I: IntoIterator, Self::Item: PartialEq<<I as IntoIterator>::Item>, Self: Sized,`.
  pub fn ne(self, other: I) -> boolwhere I: IntoIterator, Self::Item: PartialEq<<I as IntoIterator>::Item>, Self: Sized, { unimplemented!() }

  /// Allocates memory on the heap and then places x into it.
  pub fn new(x: T) -> Box<T> { unimplemented!() }

  /// Allocates memory in the given allocator then places x into it.
  pub fn new_in(x: T, alloc: A) -> Box<T, A> { unimplemented!() }

  /// Constructs a new box with uninitialized contents.
  pub fn new_uninit() -> Box<MaybeUninit<T>> { unimplemented!() }

  /// Constructs a new box with uninitialized contents in the provided allocator.
  pub fn new_uninit_in(alloc: A) -> Box<MaybeUninit<T>, A> { unimplemented!() }

  /// Constructs a new boxed slice with uninitialized contents.
  pub fn new_uninit_slice(len: usize) -> Box<[MaybeUninit<T>]> { unimplemented!() }

  /// Constructs a new boxed slice with uninitialized contents in the provided allocator.
  pub fn new_uninit_slice_in(len: usize, alloc: A) -> Box<[MaybeUninit<T>], A> { unimplemented!() }

  /// Constructs a new Box with uninitialized contents, with the memory being filled with 0 bytes.
  pub fn new_zeroed() -> Box<MaybeUninit<T>> { unimplemented!() }

  /// Constructs a new Box with uninitialized contents, with the memory being filled with 0 bytes in the provided allocator.
  pub fn new_zeroed_in(alloc: A) -> Box<MaybeUninit<T>, A> { unimplemented!() }

  /// Constructs a new boxed slice with uninitialized contents, with the memory being filled with 0 bytes.
  pub fn new_zeroed_slice(len: usize) -> Box<[MaybeUninit<T>]> { unimplemented!() }

  /// Constructs a new boxed slice with uninitialized contents in the provided allocator, with the memory being filled with 0 bytes.
  pub fn new_zeroed_slice_in(len: usize, alloc: A) -> Box<[MaybeUninit<T>], A> { unimplemented!() }

  /// Use `std::boxed::Box::next(&mut self)` to obtain `Option<<I as Iterator>::Item>`.
  pub fn next(&mut self) -> Option<<I as Iterator>::Item> { unimplemented!() }

  /// Use `std::boxed::Box::next_back(&mut self)` to obtain `Option<<I as Iterator>::Item>`.
  pub fn next_back(&mut self) -> Option<<I as Iterator>::Item> { unimplemented!() }

  /// Use `std::boxed::Box::next_chunk( &mut self, )` to obtain `Result<[Self::Item`.
  pub fn next_chunk( &mut self, ) -> Result<[Self::Item { unimplemented!() }

  /// Use `std::boxed::Box::next_chunk_back( &mut self, )` to obtain `Result<[Self::Item`.
  pub fn next_chunk_back( &mut self, ) -> Result<[Self::Item { unimplemented!() }

  /// Use `std::boxed::Box::nth(&mut self, n: usize)` to obtain `Option<<I as Iterator>::Item>`.
  pub fn nth(&mut self, n: usize) -> Option<<I as Iterator>::Item> { unimplemented!() }

  /// Use `std::boxed::Box::nth_back(&mut self, n: usize)` to obtain `Option<<I as Iterator>::Item>`.
  pub fn nth_back(&mut self, n: usize) -> Option<<I as Iterator>::Item> { unimplemented!() }

  /// Use `std::boxed::Box::partial_cmp(self, other: I)` to obtain `Option<Ordering>where I: IntoIterator, Self::Item: PartialOrd<<I as IntoIterator>::Item>, Self: Sized,`.
  pub fn partial_cmp(self, other: I) -> Option<Ordering>where I: IntoIterator, Self::Item: PartialOrd<<I as IntoIterator>::Item>, Self: Sized, { unimplemented!() }

  /// Use `std::boxed::Box::partial_cmp_by(self, other: I, partial_cmp: F)` to obtain `Option<Ordering>where Self: Sized, I: IntoIterator, F: FnMut(Self::Item, <I as IntoIterator>::Item) -> Option<Ordering>,`.
  pub fn partial_cmp_by(self, other: I, partial_cmp: F) -> Option<Ordering>where Self: Sized, I: IntoIterator, F: FnMut(Self::Item, <I as IntoIterator>::Item) -> Option<Ordering>, { unimplemented!() }

  /// Use `std::boxed::Box::partition(self, f: F)` to obtain `(B, B)where Self: Sized, B: Default + Extend<Self::Item>, F: FnMut(&Self::Item) -> bool,`.
  pub fn partition(self, f: F) -> (B, B)where Self: Sized, B: Default + Extend<Self::Item>, F: FnMut(&Self::Item) -> bool, { unimplemented!() }

  /// Use `std::boxed::Box::partition_in_place(self, predicate: P)` to obtain `usizewhere T: 'a, Self: Sized + DoubleEndedIterator<Item = &'a mut T>, P: FnMut(&T) -> bool,`.
  pub fn partition_in_place(self, predicate: P) -> usizewhere T: 'a, Self: Sized + DoubleEndedIterator<Item = &'a mut T>, P: FnMut(&T) -> bool, { unimplemented!() }

  /// Use `std::boxed::Box::peekable(self)` to obtain `Peekable<Self> ⓘwhere Self: Sized,`.
  pub fn peekable(self) -> Peekable<Self> ⓘwhere Self: Sized, { unimplemented!() }

  /// Constructs a new Pin<Box<T>>. If T does not implement Unpin, then x will be pinned in memory and unable to be moved.
  pub fn pin(x: T) -> Pin<Box<T>> { unimplemented!() }

  /// Use `std::boxed::Box::pin_drop(self: Pin<&mut Self>)` to obtain `()`.
  pub fn pin_drop(self: Pin<&mut Self>) -> () { unimplemented!() }

  /// Constructs a new Pin<Box<T, A>>. If T does not implement Unpin, then x will be pinned in memory and unable to be moved.
  pub fn pin_in(x: T, alloc: A) -> Pin<Box<T, A>>where A: StaticAllocator, { unimplemented!() }

  /// Use `std::boxed::Box::poll( self: Pin<&mut Box<F, A>>, cx: &mut Context<'_>, )` to obtain `Poll<<Box<F, A> as Future>::Output>`.
  pub fn poll( self: Pin<&mut Box<F, A>>, cx: &mut Context<'_>, ) -> Poll<<Box<F, A> as Future>::Output> { unimplemented!() }

  /// Use `std::boxed::Box::poll_next( self: Pin<&mut Box<S>>, cx: &mut Context<'_>, )` to obtain `Poll<Option<<Box<S> as AsyncIterator>::Item>>`.
  pub fn poll_next( self: Pin<&mut Box<S>>, cx: &mut Context<'_>, ) -> Poll<Option<<Box<S> as AsyncIterator>::Item>> { unimplemented!() }

  /// Use `std::boxed::Box::position(&mut self, predicate: P)` to obtain `Option<usize>where Self: Sized, P: FnMut(Self::Item) -> bool,`.
  pub fn position(&mut self, predicate: P) -> Option<usize>where Self: Sized, P: FnMut(Self::Item) -> bool, { unimplemented!() }

  /// Use `std::boxed::Box::product(self)` to obtain `Pwhere Self: Sized, P: Product<Self::Item>,`.
  pub fn product(self) -> Pwhere Self: Sized, P: Product<Self::Item>, { unimplemented!() }

  /// Use `std::boxed::Box::provide(&'b self, request: &mut Request<'b>)` to obtain `()`.
  pub fn provide(&'b self, request: &mut Request<'b>) -> () { unimplemented!() }

  /// Use `std::boxed::Box::read(&mut self, buf: &mut [u8])` to obtain `Result<usize, Error>`.
  pub fn read(&mut self, buf: &mut [u8]) -> Result<usize, Error> { unimplemented!() }

  /// Use `std::boxed::Box::read_array(&mut self)` to obtain `Result<[u8`.
  pub fn read_array(&mut self) -> Result<[u8 { unimplemented!() }

  /// Use `std::boxed::Box::read_be(&mut self)` to obtain `Result<T, Error>where T: FromEndianBytes, Self: Sized,`.
  pub fn read_be(&mut self) -> Result<T, Error>where T: FromEndianBytes, Self: Sized, { unimplemented!() }

  /// Use `std::boxed::Box::read_buf(&mut self, cursor: BorrowedCursor<'_, u8>)` to obtain `Result<(), Error>`.
  pub fn read_buf(&mut self, cursor: BorrowedCursor<'_, u8>) -> Result<(), Error> { unimplemented!() }

  /// Use `std::boxed::Box::read_buf_exact( &mut self, cursor: BorrowedCursor<'_, u8>, )` to obtain `Result<(), Error>`.
  pub fn read_buf_exact( &mut self, cursor: BorrowedCursor<'_, u8>, ) -> Result<(), Error> { unimplemented!() }

  /// Use `std::boxed::Box::read_exact(&mut self, buf: &mut [u8])` to obtain `Result<(), Error>`.
  pub fn read_exact(&mut self, buf: &mut [u8]) -> Result<(), Error> { unimplemented!() }

  /// Use `std::boxed::Box::read_le(&mut self)` to obtain `Result<T, Error>where T: FromEndianBytes, Self: Sized,`.
  pub fn read_le(&mut self) -> Result<T, Error>where T: FromEndianBytes, Self: Sized, { unimplemented!() }

  /// Use `std::boxed::Box::read_line(&mut self, buf: &mut String)` to obtain `Result<usize, Error>`.
  pub fn read_line(&mut self, buf: &mut String) -> Result<usize, Error> { unimplemented!() }

  /// Use `std::boxed::Box::read_to_end(&mut self, buf: &mut Vec<u8>)` to obtain `Result<usize, Error>`.
  pub fn read_to_end(&mut self, buf: &mut Vec<u8>) -> Result<usize, Error> { unimplemented!() }

  /// Use `std::boxed::Box::read_to_string(&mut self, buf: &mut String)` to obtain `Result<usize, Error>`.
  pub fn read_to_string(&mut self, buf: &mut String) -> Result<usize, Error> { unimplemented!() }

  /// Use `std::boxed::Box::read_until(&mut self, byte: u8, buf: &mut Vec<u8>)` to obtain `Result<usize, Error>`.
  pub fn read_until(&mut self, byte: u8, buf: &mut Vec<u8>) -> Result<usize, Error> { unimplemented!() }

  /// Use `std::boxed::Box::read_vectored(&mut self, bufs: &mut [IoSliceMut<'_>])` to obtain `Result<usize, Error>`.
  pub fn read_vectored(&mut self, bufs: &mut [IoSliceMut<'_>]) -> Result<usize, Error> { unimplemented!() }

  /// Use `std::boxed::Box::reduce(self, f: F)` to obtain `Option<Self::Item>where Self: Sized, F: FnMut(Self::Item, Self::Item) -> Self::Item,`.
  pub fn reduce(self, f: F) -> Option<Self::Item>where Self: Sized, F: FnMut(Self::Item, Self::Item) -> Self::Item, { unimplemented!() }

  /// Use `std::boxed::Box::resume( self: Pin<&mut Box<G, A>>, arg: R, )` to obtain `CoroutineState<<Box<G, A> as Coroutine<R>>::Yield, <Box<G, A> as Coroutine<R>>::Return>`.
  pub fn resume( self: Pin<&mut Box<G, A>>, arg: R, ) -> CoroutineState<<Box<G, A> as Coroutine<R>>::Yield, <Box<G, A> as Coroutine<R>>::Return> { unimplemented!() }

  /// Use `std::boxed::Box::rev(self)` to obtain `Rev<Self> ⓘwhere Self: Sized + DoubleEndedIterator,`.
  pub fn rev(self) -> Rev<Self> ⓘwhere Self: Sized + DoubleEndedIterator, { unimplemented!() }

  /// Use `std::boxed::Box::rewind(&mut self)` to obtain `Result<(), Error>`.
  pub fn rewind(&mut self) -> Result<(), Error> { unimplemented!() }

  /// Use `std::boxed::Box::rfind(&mut self, predicate: P)` to obtain `Option<Self::Item>where Self: Sized, P: FnMut(&Self::Item) -> bool,`.
  pub fn rfind(&mut self, predicate: P) -> Option<Self::Item>where Self: Sized, P: FnMut(&Self::Item) -> bool, { unimplemented!() }

  /// Use `std::boxed::Box::rfold(self, init: B, f: F)` to obtain `Bwhere Self: Sized, F: FnMut(B, Self::Item) -> B,`.
  pub fn rfold(self, init: B, f: F) -> Bwhere Self: Sized, F: FnMut(B, Self::Item) -> B, { unimplemented!() }

  /// Use `std::boxed::Box::rposition(&mut self, predicate: P)` to obtain `Option<usize>where P: FnMut(Self::Item) -> bool, Self: Sized + ExactSizeIterator + DoubleEndedIterator,`.
  pub fn rposition(&mut self, predicate: P) -> Option<usize>where P: FnMut(Self::Item) -> bool, Self: Sized + ExactSizeIterator + DoubleEndedIterator, { unimplemented!() }

  /// Use `std::boxed::Box::scan(self, initial_state: St, f: F)` to obtain `Scan<Self, St, F> ⓘwhere Self: Sized, F: FnMut(&mut St, Self::Item) -> Option<B>,`.
  pub fn scan(self, initial_state: St, f: F) -> Scan<Self, St, F> ⓘwhere Self: Sized, F: FnMut(&mut St, Self::Item) -> Option<B>, { unimplemented!() }

  /// Use `std::boxed::Box::seek(&mut self, pos: SeekFrom)` to obtain `Result<u64, Error>`.
  pub fn seek(&mut self, pos: SeekFrom) -> Result<u64, Error> { unimplemented!() }

  /// Use `std::boxed::Box::seek_relative(&mut self, offset: i64)` to obtain `Result<(), Error>`.
  pub fn seek_relative(&mut self, offset: i64) -> Result<(), Error> { unimplemented!() }

  /// Use `std::boxed::Box::shrink( &self, ptr: NonNull<u8>, old_layout: Layout, new_layout: Layout, )` to obtain `Result<NonNull<[u8]>, AllocError>`.
  pub fn shrink( &self, ptr: NonNull<u8>, old_layout: Layout, new_layout: Layout, ) -> Result<NonNull<[u8]>, AllocError> { unimplemented!() }

  /// Use `std::boxed::Box::size_hint(&self)` to obtain `(usize, Option<usize>)`.
  pub fn size_hint(&self) -> (usize, Option<usize>) { unimplemented!() }

  /// Use `std::boxed::Box::skip(self, n: usize)` to obtain `Skip<Self> ⓘwhere Self: Sized,`.
  pub fn skip(self, n: usize) -> Skip<Self> ⓘwhere Self: Sized, { unimplemented!() }

  /// Use `std::boxed::Box::skip_until(&mut self, byte: u8)` to obtain `Result<usize, Error>`.
  pub fn skip_until(&mut self, byte: u8) -> Result<usize, Error> { unimplemented!() }

  /// Use `std::boxed::Box::skip_while(self, predicate: P)` to obtain `SkipWhile<Self, P> ⓘwhere Self: Sized, P: FnMut(&Self::Item) -> bool,`.
  pub fn skip_while(self, predicate: P) -> SkipWhile<Self, P> ⓘwhere Self: Sized, P: FnMut(&Self::Item) -> bool, { unimplemented!() }

  /// Use `std::boxed::Box::source(&self)` to obtain `Option<&(dyn Error + 'static)>`.
  pub fn source(&self) -> Option<&(dyn Error + 'static)> { unimplemented!() }

  /// Use `std::boxed::Box::split(self, byte: u8)` to obtain `Split<Self> ⓘwhere Self: Sized,`.
  pub fn split(self, byte: u8) -> Split<Self> ⓘwhere Self: Sized, { unimplemented!() }

  /// Use `std::boxed::Box::step_by(self, step: usize)` to obtain `StepBy<Self> ⓘwhere Self: Sized,`.
  pub fn step_by(self, step: usize) -> StepBy<Self> ⓘwhere Self: Sized, { unimplemented!() }

  /// Use `std::boxed::Box::stream_len(&mut self)` to obtain `Result<u64, Error>`.
  pub fn stream_len(&mut self) -> Result<u64, Error> { unimplemented!() }

  /// Use `std::boxed::Box::stream_position(&mut self)` to obtain `Result<u64, Error>`.
  pub fn stream_position(&mut self) -> Result<u64, Error> { unimplemented!() }

  /// Use `std::boxed::Box::strip_prefix_of(self, haystack: &'a str)` to obtain `Option<&'a str>`.
  pub fn strip_prefix_of(self, haystack: &'a str) -> Option<&'a str> { unimplemented!() }

  /// Use `std::boxed::Box::strip_suffix_of(self, haystack: &'a str)` to obtain `Option<&'a str>where CharPredicateSearcher<'a, F>: ReverseSearcher<'a>,`.
  pub fn strip_suffix_of(self, haystack: &'a str) -> Option<&'a str>where CharPredicateSearcher<'a, F>: ReverseSearcher<'a>, { unimplemented!() }

  /// Use `std::boxed::Box::sum(self)` to obtain `Swhere Self: Sized, S: Sum<Self::Item>,`.
  pub fn sum(self) -> Swhere Self: Sized, S: Sum<Self::Item>, { unimplemented!() }

  /// Consumes the Box without consuming its allocation, returning the wrapped value and a Box to the uninitialized memory where the wrapped value used to live.
  pub fn take(boxed: Box<T, A>) -> (T, Box<MaybeUninit<T>, A>) { unimplemented!() }

  /// Use `std::boxed::Box::take_while(self, predicate: P)` to obtain `TakeWhile<Self, P> ⓘwhere Self: Sized, P: FnMut(&Self::Item) -> bool,`.
  pub fn take_while(self, predicate: P) -> TakeWhile<Self, P> ⓘwhere Self: Sized, P: FnMut(&Self::Item) -> bool, { unimplemented!() }

  /// Use `std::boxed::Box::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Use `std::boxed::Box::to_string(&self)` to obtain `String`.
  pub fn to_string(&self) -> String { unimplemented!() }

  /// Allocates memory on the heap then clones src into it, returning an error if allocation fails.
  pub fn try_clone_from_ref(src: &T) -> Result<Box<T>, AllocError> { unimplemented!() }

  /// Allocates memory in the given allocator then clones src into it, returning an error if allocation fails.
  pub fn try_clone_from_ref_in(src: &T, alloc: A) -> Result<Box<T, A>, AllocError> { unimplemented!() }

  /// Use `std::boxed::Box::try_collect( &mut self, )` to obtain `<<Self::Item as Try>::Residual as Residual<B>>::TryTypewhere Self: Sized, Self::Item: Try, <Self::Item as Try>::Residual: Residual<B>, B: FromIterator<<Self::Item as Try>::Output>,`.
  pub fn try_collect( &mut self, ) -> <<Self::Item as Try>::Residual as Residual<B>>::TryTypewhere Self: Sized, Self::Item: Try, <Self::Item as Try>::Residual: Residual<B>, B: FromIterator<<Self::Item as Try>::Output>, { unimplemented!() }

  /// Use `std::boxed::Box::try_find( &mut self, f: impl FnMut(&Self::Item) -> R, )` to obtain `<<R as Try>::Residual as Residual<Option<Self::Item>>>::TryTypewhere Self: Sized, R: Try<Output = bool>, <R as Try>::Residual: Residual<Option<Self::Item>>,`.
  pub fn try_find( &mut self, f: impl FnMut(&Self::Item) -> R, ) -> <<R as Try>::Residual as Residual<Option<Self::Item>>>::TryTypewhere Self: Sized, R: Try<Output = bool>, <R as Try>::Residual: Residual<Option<Self::Item>>, { unimplemented!() }

  /// Use `std::boxed::Box::try_fold(&mut self, init: B, f: F)` to obtain `Rwhere Self: Sized, F: FnMut(B, Self::Item) -> R, R: Try<Output = B>,`.
  pub fn try_fold(&mut self, init: B, f: F) -> Rwhere Self: Sized, F: FnMut(B, Self::Item) -> R, R: Try<Output = B>, { unimplemented!() }

  /// Use `std::boxed::Box::try_for_each(&mut self, f: F)` to obtain `Rwhere Self: Sized, F: FnMut(Self::Item) -> R, R: Try<Output = ()>,`.
  pub fn try_for_each(&mut self, f: F) -> Rwhere Self: Sized, F: FnMut(Self::Item) -> R, R: Try<Output = ()>, { unimplemented!() }

  /// Attempts to convert a Box<[T]> into a Box<[T; N]>.
  pub fn try_from( boxed_slice: Box<[T], A>, ) -> Result<Box<[T { unimplemented!() }

  /// Use `std::boxed::Box::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Attempts to map the value in a box, reusing the allocation if possible.
  pub fn try_map( this: Box<T, A>, f: impl FnOnce(T) -> R, ) -> <<R as Try>::Residual as Residual<Box<<R as Try>::Output, A>>>::TryTypewhere R: Try, <R as Try>::Residual: Residual<Box<<R as Try>::Output, A>>, { unimplemented!() }

  /// Allocates memory on the heap then places x into it, returning an error if the allocation fails
  pub fn try_new(x: T) -> Result<Box<T>, AllocError> { unimplemented!() }

  /// Allocates memory in the given allocator then places x into it, returning an error if the allocation fails
  pub fn try_new_in(x: T, alloc: A) -> Result<Box<T, A>, AllocError> { unimplemented!() }

  /// Constructs a new box with uninitialized contents on the heap, returning an error if the allocation fails
  pub fn try_new_uninit() -> Result<Box<MaybeUninit<T>>, AllocError> { unimplemented!() }

  /// Constructs a new box with uninitialized contents in the provided allocator, returning an error if the allocation fails
  pub fn try_new_uninit_in(alloc: A) -> Result<Box<MaybeUninit<T>, A>, AllocError> { unimplemented!() }

  /// Constructs a new boxed slice with uninitialized contents. Returns an error if the allocation fails.
  pub fn try_new_uninit_slice( len: usize, ) -> Result<Box<[MaybeUninit<T>]>, AllocError> { unimplemented!() }

  /// Constructs a new boxed slice with uninitialized contents in the provided allocator. Returns an error if the allocation fails.
  pub fn try_new_uninit_slice_in( len: usize, alloc: A, ) -> Result<Box<[MaybeUninit<T>], A>, AllocError> { unimplemented!() }

  /// Constructs a new Box with uninitialized contents, with the memory being filled with 0 bytes on the heap
  pub fn try_new_zeroed() -> Result<Box<MaybeUninit<T>>, AllocError> { unimplemented!() }

  /// Constructs a new Box with uninitialized contents, with the memory being filled with 0 bytes in the provided allocator, returning an error if the allocation fails,
  pub fn try_new_zeroed_in(alloc: A) -> Result<Box<MaybeUninit<T>, A>, AllocError> { unimplemented!() }

  /// Constructs a new boxed slice with uninitialized contents, with the memory being filled with 0 bytes. Returns an error if the allocation fails.
  pub fn try_new_zeroed_slice( len: usize, ) -> Result<Box<[MaybeUninit<T>]>, AllocError> { unimplemented!() }

  /// Constructs a new boxed slice with uninitialized contents in the provided allocator, with the memory being filled with 0 bytes. Returns an error if the allocation fails.
  pub fn try_new_zeroed_slice_in( len: usize, alloc: A, ) -> Result<Box<[MaybeUninit<T>], A>, AllocError> { unimplemented!() }

  /// Use `std::boxed::Box::try_reduce( &mut self, f: impl FnMut(Self::Item, Self::Item) -> R, )` to obtain `<<R as Try>::Residual as Residual<Option<<R as Try>::Output>>>::TryTypewhere Self: Sized, R: Try<Output = Self::Item>, <R as Try>::Residual: Residual<Option<Self::Item>>,`.
  pub fn try_reduce( &mut self, f: impl FnMut(Self::Item, Self::Item) -> R, ) -> <<R as Try>::Residual as Residual<Option<<R as Try>::Output>>>::TryTypewhere Self: Sized, R: Try<Output = Self::Item>, <R as Try>::Residual: Residual<Option<Self::Item>>, { unimplemented!() }

  /// Use `std::boxed::Box::try_rfold(&mut self, init: B, f: F)` to obtain `Rwhere Self: Sized, F: FnMut(B, Self::Item) -> R, R: Try<Output = B>,`.
  pub fn try_rfold(&mut self, init: B, f: F) -> Rwhere Self: Sized, F: FnMut(B, Self::Item) -> R, R: Try<Output = B>, { unimplemented!() }

  /// Use `std::boxed::Box::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

  /// Use `std::boxed::Box::unzip(self)` to obtain `(FromA, FromB)where FromA: Default + Extend<A>, FromB: Default + Extend<B>, Self: Sized + Iterator<Item = (A, B)>,`.
  pub fn unzip(self) -> (FromA, FromB)where FromA: Default + Extend<A>, FromB: Default + Extend<B>, Self: Sized + Iterator<Item = (A, B)>, { unimplemented!() }

  /// Writes the value and converts to Box<T, A>.
  pub fn write(boxed: Box<MaybeUninit<T>, A>, value: T) -> Box<T, A> { unimplemented!() }

  /// Use `std::boxed::Box::write_all(&mut self, buf: &[u8])` to obtain `Result<(), Error>`.
  pub fn write_all(&mut self, buf: &[u8]) -> Result<(), Error> { unimplemented!() }

  /// Use `std::boxed::Box::write_all_vectored(&mut self, bufs: &mut [IoSlice<'_>])` to obtain `Result<(), Error>`.
  pub fn write_all_vectored(&mut self, bufs: &mut [IoSlice<'_>]) -> Result<(), Error> { unimplemented!() }

  /// Use `std::boxed::Box::write_fmt(&mut self, fmt: Arguments<'_>)` to obtain `Result<(), Error>`.
  pub fn write_fmt(&mut self, fmt: Arguments<'_>) -> Result<(), Error> { unimplemented!() }

  /// Use `std::boxed::Box::write_i128(&mut self, i: i128)` to obtain `()`.
  pub fn write_i128(&mut self, i: i128) -> () { unimplemented!() }

  /// Use `std::boxed::Box::write_i16(&mut self, i: i16)` to obtain `()`.
  pub fn write_i16(&mut self, i: i16) -> () { unimplemented!() }

  /// Use `std::boxed::Box::write_i32(&mut self, i: i32)` to obtain `()`.
  pub fn write_i32(&mut self, i: i32) -> () { unimplemented!() }

  /// Use `std::boxed::Box::write_i64(&mut self, i: i64)` to obtain `()`.
  pub fn write_i64(&mut self, i: i64) -> () { unimplemented!() }

  /// Use `std::boxed::Box::write_i8(&mut self, i: i8)` to obtain `()`.
  pub fn write_i8(&mut self, i: i8) -> () { unimplemented!() }

  /// Use `std::boxed::Box::write_isize(&mut self, i: isize)` to obtain `()`.
  pub fn write_isize(&mut self, i: isize) -> () { unimplemented!() }

  /// Use `std::boxed::Box::write_length_prefix(&mut self, len: usize)` to obtain `()`.
  pub fn write_length_prefix(&mut self, len: usize) -> () { unimplemented!() }

  /// Use `std::boxed::Box::write_str(&mut self, s: &str)` to obtain `()`.
  pub fn write_str(&mut self, s: &str) -> () { unimplemented!() }

  /// Use `std::boxed::Box::write_u128(&mut self, i: u128)` to obtain `()`.
  pub fn write_u128(&mut self, i: u128) -> () { unimplemented!() }

  /// Use `std::boxed::Box::write_u16(&mut self, i: u16)` to obtain `()`.
  pub fn write_u16(&mut self, i: u16) -> () { unimplemented!() }

  /// Use `std::boxed::Box::write_u32(&mut self, i: u32)` to obtain `()`.
  pub fn write_u32(&mut self, i: u32) -> () { unimplemented!() }

  /// Use `std::boxed::Box::write_u64(&mut self, i: u64)` to obtain `()`.
  pub fn write_u64(&mut self, i: u64) -> () { unimplemented!() }

  /// Use `std::boxed::Box::write_u8(&mut self, i: u8)` to obtain `()`.
  pub fn write_u8(&mut self, i: u8) -> () { unimplemented!() }

  /// Use `std::boxed::Box::write_usize(&mut self, i: usize)` to obtain `()`.
  pub fn write_usize(&mut self, i: usize) -> () { unimplemented!() }

  /// Use `std::boxed::Box::write_vectored(&mut self, bufs: &[IoSlice<'_>])` to obtain `Result<usize, Error>`.
  pub fn write_vectored(&mut self, bufs: &[IoSlice<'_>]) -> Result<usize, Error> { unimplemented!() }

  /// Use `std::boxed::Box::zip(self, other: U)` to obtain `Zip<Self, <U as IntoIterator>::IntoIter> ⓘwhere Self: Sized, U: IntoIterator,`.
  pub fn zip(self, other: U) -> Zip<Self, <U as IntoIterator>::IntoIter> ⓘwhere Self: Sized, U: IntoIterator, { unimplemented!() }

}
