use std::str::pattern::CharPredicateSearcher;

/// Associated type for <F as Pattern>::Searcher<'a>.
impl CharPredicateSearcher {

  /// Use `std::str::pattern::CharPredicateSearcher::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::str::pattern::CharPredicateSearcher::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::str::pattern::CharPredicateSearcher::clone(&self)` to obtain `CharPredicateSearcher<'a, F>`.
  pub fn clone(&self) -> CharPredicateSearcher<'a, F> { unimplemented!() }

  /// Use `std::str::pattern::CharPredicateSearcher::clone_from(&mut self, source: &Self)` to obtain `()`.
  pub fn clone_from(&mut self, source: &Self) -> () { unimplemented!() }

  /// Use `std::str::pattern::CharPredicateSearcher::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `std::str::pattern::CharPredicateSearcher::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Use `std::str::pattern::CharPredicateSearcher::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Returns the argument unchanged.
  pub fn from(t: T) -> T { unimplemented!() }

  /// Use `std::str::pattern::CharPredicateSearcher::haystack(&self)` to obtain `&'a str`.
  pub fn haystack(&self) -> &'a str { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Use `std::str::pattern::CharPredicateSearcher::next(&mut self)` to obtain `SearchStep`.
  pub fn next(&mut self) -> SearchStep { unimplemented!() }

  /// Use `std::str::pattern::CharPredicateSearcher::next_back(&mut self)` to obtain `SearchStep`.
  pub fn next_back(&mut self) -> SearchStep { unimplemented!() }

  /// Use `std::str::pattern::CharPredicateSearcher::next_match(&mut self)` to obtain `Option<(usize, usize)>`.
  pub fn next_match(&mut self) -> Option<(usize, usize)> { unimplemented!() }

  /// Use `std::str::pattern::CharPredicateSearcher::next_match_back(&mut self)` to obtain `Option<(usize, usize)>`.
  pub fn next_match_back(&mut self) -> Option<(usize, usize)> { unimplemented!() }

  /// Use `std::str::pattern::CharPredicateSearcher::next_reject(&mut self)` to obtain `Option<(usize, usize)>`.
  pub fn next_reject(&mut self) -> Option<(usize, usize)> { unimplemented!() }

  /// Use `std::str::pattern::CharPredicateSearcher::next_reject_back(&mut self)` to obtain `Option<(usize, usize)>`.
  pub fn next_reject_back(&mut self) -> Option<(usize, usize)> { unimplemented!() }

  /// Use `std::str::pattern::CharPredicateSearcher::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Use `std::str::pattern::CharPredicateSearcher::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::str::pattern::CharPredicateSearcher::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::str::pattern::CharPredicateSearcher::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
