use std::hash::BuildHasher;

/// A trait for creating instances of Hasher.
impl BuildHasher {

  /// Creates a new hasher.
  pub fn build_hasher(&self) -> Self::Hasher { unimplemented!() }

  /// Calculates the hash of a single value.
  pub fn hash_one(&self, x: T) -> u64where T: Hash, Self: Sized, Self::Hasher: Hasher, { unimplemented!() }

}
