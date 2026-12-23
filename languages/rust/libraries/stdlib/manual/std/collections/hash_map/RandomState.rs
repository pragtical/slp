use std::collections::hash_map::RandomState;

/// RandomState is the default state for HashMap types.
impl RandomState {

  /// Use `std::collections::hash_map::RandomState::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::collections::hash_map::RandomState::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::collections::hash_map::RandomState::build_hasher(&self)` to obtain `DefaultHasher`.
  pub fn build_hasher(&self) -> DefaultHasher { unimplemented!() }

  /// Use `std::collections::hash_map::RandomState::clone(&self)` to obtain `Self`.
  pub fn clone(&self) -> Self { unimplemented!() }

  /// Use `std::collections::hash_map::RandomState::clone_from(&mut self, source: &Self)` to obtain `()`.
  pub fn clone_from(&mut self, source: &Self) -> () { unimplemented!() }

  /// Use `std::collections::hash_map::RandomState::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `std::collections::hash_map::RandomState::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Constructs a new RandomState.
  pub fn default() -> RandomState { unimplemented!() }

  /// Use `std::collections::hash_map::RandomState::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result { unimplemented!() }

  /// Returns the argument unchanged.
  pub fn from(t: T) -> T { unimplemented!() }

  /// Use `std::collections::hash_map::RandomState::hash_one(&self, x: T)` to obtain `u64where T: Hash, Self: Sized, Self::Hasher: Hasher,`.
  pub fn hash_one(&self, x: T) -> u64where T: Hash, Self: Sized, Self::Hasher: Hasher, { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Constructs a new RandomState that is initialized with random keys.
  pub fn new() -> RandomState { unimplemented!() }

  /// Use `std::collections::hash_map::RandomState::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Use `std::collections::hash_map::RandomState::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::collections::hash_map::RandomState::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::collections::hash_map::RandomState::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
