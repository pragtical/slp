/// A fixed-size array, denoted [T; N], for the element type, T, and the non-negative compile-time constant size, N.
impl array {

  /// Converts this array of bytes into an array of ASCII characters, or returns None if any of the characters is non-ASCII.
  pub fn as_ascii(&self) -> Option<&[AsciiChar { unimplemented!() }

  /// Converts this array of bytes into an array of ASCII characters, without checking whether they’re valid.
  pub fn as_ascii_unchecked(&self) -> &[AsciiChar { unimplemented!() }

  /// Use `array::as_mut(&mut self)` to obtain `&mut [MaybeUninit<T>`.
  pub fn as_mut(&mut self) -> &mut [MaybeUninit<T> { unimplemented!() }

  /// Returns a mutable slice containing the entire array. Equivalent to &mut s[..].
  pub fn as_mut_slice(&mut self) -> &mut [T] { unimplemented!() }

  /// Use `array::as_ref(&self)` to obtain `&[Cell<T>`.
  pub fn as_ref(&self) -> &[Cell<T> { unimplemented!() }

  /// Returns a slice containing the entire array. Equivalent to &s[..].
  pub fn as_slice(&self) -> &[T] { unimplemented!() }

  /// Use `array::as_utf8_pattern(&self)` to obtain `Option<Utf8Pattern<'_>>`.
  pub fn as_utf8_pattern(&self) -> Option<Utf8Pattern<'_>> { unimplemented!() }

  /// Use `array::borrow(&self)` to obtain `&[T]`.
  pub fn borrow(&self) -> &[T] { unimplemented!() }

  /// Use `array::borrow_mut(&mut self)` to obtain `&mut [T]`.
  pub fn borrow_mut(&mut self) -> &mut [T] { unimplemented!() }

  /// Use `array::clamp(self, min: Self, max: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn clamp(self, min: Self, max: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `array::clamp_to(self, range: R)` to obtain `Selfwhere Self: Sized, R: ClampBounds<Self>,`.
  pub fn clamp_to(self, range: R) -> Selfwhere Self: Sized, R: ClampBounds<Self>, { unimplemented!() }

  /// Use `array::clone(&self)` to obtain `[T`.
  pub fn clone(&self) -> [T { unimplemented!() }

  /// Use `array::clone_from(&mut self, other: &[T; N])` to obtain `()`.
  pub fn clone_from(&mut self, other: &[T; N]) -> () { unimplemented!() }

  /// Use `array::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `array::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Use `array::cmp(&self, other: &[T; N])` to obtain `Ordering`.
  pub fn cmp(&self, other: &[T; N]) -> Ordering { unimplemented!() }

  /// Use `array::default()` to obtain `[T`.
  pub fn default() -> [T { unimplemented!() }

  /// Borrows each element mutably and returns an array of mutable references with the same size as self.
  pub fn each_mut(&mut self) -> [&mut T { unimplemented!() }

  /// Borrows each element and returns an array of references with the same size as self.
  pub fn each_ref(&self) -> [&T { unimplemented!() }

  /// Use `array::eq(&self, other: &&[U; N])` to obtain `bool`.
  pub fn eq(&self, other: &&[U; N]) -> bool { unimplemented!() }

  /// Use `array::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Creates a Borrowed variant of Cow from a reference to an array.
  pub fn from(s: &'a [T; N]) -> Cow<'a, [T]> { unimplemented!() }

  /// Use `array::ge(&self, other: &[T; N])` to obtain `bool`.
  pub fn ge(&self, other: &[T; N]) -> bool { unimplemented!() }

  /// Use `array::gt(&self, other: &[T; N])` to obtain `bool`.
  pub fn gt(&self, other: &[T; N]) -> bool { unimplemented!() }

  /// Use `array::hash(&self, state: &mut H)` to obtain `()`.
  pub fn hash(&self, state: &mut H) -> () { unimplemented!() }

  /// Use `array::hash_slice(data: &[Self], state: &mut H)` to obtain `()`.
  pub fn hash_slice(data: &[Self], state: &mut H) -> () { unimplemented!() }

  /// Use `array::index(&self, index: I)` to obtain `&<[T`.
  pub fn index(&self, index: I) -> &<[T { unimplemented!() }

  /// Use `array::index_mut(&mut self, index: I)` to obtain `&mut <[T`.
  pub fn index_mut(&mut self, index: I) -> &mut <[T { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Creates a consuming iterator, that is, one that moves each value out of the array (from start to end).
  pub fn into_iter(self) -> <[T { unimplemented!() }

  /// Use `array::into_searcher(self, haystack: &'a str)` to obtain `CharArraySearcher<'a, N>`.
  pub fn into_searcher(self, haystack: &'a str) -> CharArraySearcher<'a, N> { unimplemented!() }

  /// Use `array::is_contained_in(self, haystack: &'a str)` to obtain `bool`.
  pub fn is_contained_in(self, haystack: &'a str) -> bool { unimplemented!() }

  /// Use `array::is_prefix_of(self, haystack: &'a str)` to obtain `bool`.
  pub fn is_prefix_of(self, haystack: &'a str) -> bool { unimplemented!() }

  /// Use `array::is_suffix_of(self, haystack: &'a str)` to obtain `boolwhere CharArraySearcher<'a, N>: ReverseSearcher<'a>,`.
  pub fn is_suffix_of(self, haystack: &'a str) -> boolwhere CharArraySearcher<'a, N>: ReverseSearcher<'a>, { unimplemented!() }

  /// Use `array::le(&self, other: &[T; N])` to obtain `bool`.
  pub fn le(&self, other: &[T; N]) -> bool { unimplemented!() }

  /// Use `array::lt(&self, other: &[T; N])` to obtain `bool`.
  pub fn lt(&self, other: &[T; N]) -> bool { unimplemented!() }

  /// Returns an array of the same size as self, with function f applied to each element in order.
  pub fn map(self, f: F) -> [U { unimplemented!() }

  /// Use `array::max(self, other: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn max(self, other: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `array::min(self, other: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn min(self, other: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `array::ne(&self, other: &Rhs)` to obtain `bool`.
  pub fn ne(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `array::partial_cmp(&self, other: &[T; N])` to obtain `Option<Ordering>`.
  pub fn partial_cmp(&self, other: &[T; N]) -> Option<Ordering> { unimplemented!() }

  /// Divides one mutable array reference into two at an index from the end.
  pub fn rsplit_array_mut(&mut self) -> (&mut [T], &mut [T { unimplemented!() }

  /// Divides one array reference into two at an index from the end.
  pub fn rsplit_array_ref(&self) -> (&[T], &[T { unimplemented!() }

  /// Divides one mutable array reference into two at an index.
  pub fn split_array_mut(&mut self) -> (&mut [T { unimplemented!() }

  /// Divides one array reference into two at an index.
  pub fn split_array_ref(&self) -> (&[T { unimplemented!() }

  /// Use `array::strip_prefix_of(self, haystack: &'a str)` to obtain `Option<&'a str>`.
  pub fn strip_prefix_of(self, haystack: &'a str) -> Option<&'a str> { unimplemented!() }

  /// Use `array::strip_suffix_of(self, haystack: &'a str)` to obtain `Option<&'a str>where CharArraySearcher<'a, N>: ReverseSearcher<'a>,`.
  pub fn strip_suffix_of(self, haystack: &'a str) -> Option<&'a str>where CharArraySearcher<'a, N>: ReverseSearcher<'a>, { unimplemented!() }

  /// Use `array::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Transposes a [MaybeUninit<T>; N] into a MaybeUninit<[T; N]>.
  pub fn transpose(self) -> MaybeUninit<[T { unimplemented!() }

  /// Use `array::try_from(slice: &'a [T])` to obtain `Result<&'a [T`.
  pub fn try_from(slice: &'a [T]) -> Result<&'a [T { unimplemented!() }

  /// Use `array::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// A fallible function f applied to each element on array self in order to return an array the same size as self or the first error encountered.
  pub fn try_map( self, f: impl FnMut(T) -> R, ) -> <<R as Try>::Residual as Residual<[<R as Try>::Output { unimplemented!() }

  /// Use `array::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
