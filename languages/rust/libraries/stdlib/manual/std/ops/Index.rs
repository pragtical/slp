use std::ops::Index;

/// Used for indexing operations (container[index]) in immutable contexts.
impl Index {

  /// Performs the indexing (container[index]) operation.
  pub fn index(&self, index: Idx) -> &Self::Output { unimplemented!() }

}
