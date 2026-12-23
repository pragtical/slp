/// A function or function pointer.
impl fn {

  /// Use `fn::as_utf8_pattern(&self)` to obtain `Option<Utf8Pattern<'_>>`.
  pub fn as_utf8_pattern(&self) -> Option<Utf8Pattern<'_>> { unimplemented!() }

  /// Use `fn::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `fn::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `fn::clamp(self, min: Self, max: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn clamp(self, min: Self, max: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `fn::clamp_to(self, range: R)` to obtain `Selfwhere Self: Sized, R: ClampBounds<Self>,`.
  pub fn clamp_to(self, range: R) -> Selfwhere Self: Sized, R: ClampBounds<Self>, { unimplemented!() }

  /// Use `fn::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `fn::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Use `fn::cmp(&self, other: &F)` to obtain `Ordering`.
  pub fn cmp(&self, other: &F) -> Ordering { unimplemented!() }

  /// Use `fn::eq(&self, other: &F)` to obtain `bool`.
  pub fn eq(&self, other: &F) -> bool { unimplemented!() }

  /// Use `fn::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Returns the argument unchanged.
  pub fn from(t: T) -> T { unimplemented!() }

  /// Use `fn::ge(&self, other: &Rhs)` to obtain `bool`.
  pub fn ge(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `fn::gt(&self, other: &Rhs)` to obtain `bool`.
  pub fn gt(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `fn::hash(&self, state: &mut HH)` to obtain `()`.
  pub fn hash(&self, state: &mut HH) -> () { unimplemented!() }

  /// Use `fn::hash_slice(data: &[Self], state: &mut H)` to obtain `()`.
  pub fn hash_slice(data: &[Self], state: &mut H) -> () { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Use `fn::into_searcher(self, haystack: &'a str)` to obtain `CharPredicateSearcher<'a, F>`.
  pub fn into_searcher(self, haystack: &'a str) -> CharPredicateSearcher<'a, F> { unimplemented!() }

  /// Use `fn::is_contained_in(self, haystack: &'a str)` to obtain `bool`.
  pub fn is_contained_in(self, haystack: &'a str) -> bool { unimplemented!() }

  /// Use `fn::is_prefix_of(self, haystack: &'a str)` to obtain `bool`.
  pub fn is_prefix_of(self, haystack: &'a str) -> bool { unimplemented!() }

  /// Use `fn::is_suffix_of(self, haystack: &'a str)` to obtain `boolwhere CharPredicateSearcher<'a, F>: ReverseSearcher<'a>,`.
  pub fn is_suffix_of(self, haystack: &'a str) -> boolwhere CharPredicateSearcher<'a, F>: ReverseSearcher<'a>, { unimplemented!() }

  /// Use `fn::le(&self, other: &Rhs)` to obtain `bool`.
  pub fn le(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `fn::lt(&self, other: &Rhs)` to obtain `bool`.
  pub fn lt(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `fn::max(self, other: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn max(self, other: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `fn::min(self, other: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn min(self, other: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `fn::ne(&self, other: &Rhs)` to obtain `bool`.
  pub fn ne(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `fn::partial_cmp(&self, other: &F)` to obtain `Option<Ordering>`.
  pub fn partial_cmp(&self, other: &F) -> Option<Ordering> { unimplemented!() }

  /// Use `fn::strip_prefix_of(self, haystack: &'a str)` to obtain `Option<&'a str>`.
  pub fn strip_prefix_of(self, haystack: &'a str) -> Option<&'a str> { unimplemented!() }

  /// Use `fn::strip_suffix_of(self, haystack: &'a str)` to obtain `Option<&'a str>where CharPredicateSearcher<'a, F>: ReverseSearcher<'a>,`.
  pub fn strip_suffix_of(self, haystack: &'a str) -> Option<&'a str>where CharPredicateSearcher<'a, F>: ReverseSearcher<'a>, { unimplemented!() }

  /// Use `fn::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Use `fn::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `fn::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `fn::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
