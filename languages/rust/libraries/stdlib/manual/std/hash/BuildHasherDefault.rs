use std::hash::BuildHasherDefault;

/// Used to create a default BuildHasher instance for types that implement Hasher and Default.
impl BuildHasherDefault {

  /// Use `std::hash::BuildHasherDefault::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::hash::BuildHasherDefault::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::hash::BuildHasherDefault::build_hasher(&self)` to obtain `H`.
  pub fn build_hasher(&self) -> H { unimplemented!() }

  /// Use `std::hash::BuildHasherDefault::clone(&self)` to obtain `BuildHasherDefault<H>`.
  pub fn clone(&self) -> BuildHasherDefault<H> { unimplemented!() }

  /// Use `std::hash::BuildHasherDefault::clone_from(&mut self, source: &Self)` to obtain `()`.
  pub fn clone_from(&mut self, source: &Self) -> () { unimplemented!() }

  /// Use `std::hash::BuildHasherDefault::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `std::hash::BuildHasherDefault::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Use `std::hash::BuildHasherDefault::default()` to obtain `BuildHasherDefault<H>`.
  pub fn default() -> BuildHasherDefault<H> { unimplemented!() }

  /// Use `std::hash::BuildHasherDefault::eq(&self, _other: &BuildHasherDefault<H>)` to obtain `bool`.
  pub fn eq(&self, _other: &BuildHasherDefault<H>) -> bool { unimplemented!() }

  /// Use `std::hash::BuildHasherDefault::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Returns the argument unchanged.
  pub fn from(t: T) -> T { unimplemented!() }

  /// Use `std::hash::BuildHasherDefault::hash_one(&self, x: T)` to obtain `u64where T: Hash, Self: Sized, Self::Hasher: Hasher,`.
  pub fn hash_one(&self, x: T) -> u64where T: Hash, Self: Sized, Self::Hasher: Hasher, { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Use `std::hash::BuildHasherDefault::ne(&self, other: &Rhs)` to obtain `bool`.
  pub fn ne(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Creates a new BuildHasherDefault for Hasher H.
  pub fn new() -> BuildHasherDefault<H> { unimplemented!() }

  /// Use `std::hash::BuildHasherDefault::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Use `std::hash::BuildHasherDefault::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::hash::BuildHasherDefault::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::hash::BuildHasherDefault::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
