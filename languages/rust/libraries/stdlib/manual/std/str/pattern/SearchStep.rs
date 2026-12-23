use std::str::pattern::SearchStep;

/// Result of calling Searcher::next() or ReverseSearcher::next_back().
impl SearchStep {

  /// Use `std::str::pattern::SearchStep::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::str::pattern::SearchStep::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::str::pattern::SearchStep::clone(&self)` to obtain `SearchStep`.
  pub fn clone(&self) -> SearchStep { unimplemented!() }

  /// Use `std::str::pattern::SearchStep::clone_from(&mut self, source: &Self)` to obtain `()`.
  pub fn clone_from(&mut self, source: &Self) -> () { unimplemented!() }

  /// Use `std::str::pattern::SearchStep::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `std::str::pattern::SearchStep::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Use `std::str::pattern::SearchStep::eq(&self, other: &SearchStep)` to obtain `bool`.
  pub fn eq(&self, other: &SearchStep) -> bool { unimplemented!() }

  /// Use `std::str::pattern::SearchStep::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Returns the argument unchanged.
  pub fn from(t: T) -> T { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Use `std::str::pattern::SearchStep::ne(&self, other: &Rhs)` to obtain `bool`.
  pub fn ne(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::str::pattern::SearchStep::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Use `std::str::pattern::SearchStep::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::str::pattern::SearchStep::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::str::pattern::SearchStep::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
