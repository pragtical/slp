use std::hash::Hash;

/// A hashable type.
impl Hash {

  /// Feeds this value into the given Hasher.
  pub fn hash(&self, state: &mut H) -> () { unimplemented!() }

  /// Feeds a slice of this type into the given Hasher.
  pub fn hash_slice(data: &[Self], state: &mut H) -> () { unimplemented!() }

}
