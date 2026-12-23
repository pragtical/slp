use std::ops::IndexMut;

/// Used for indexing operations (container[index]) in mutable contexts.
impl IndexMut {

  /// Performs the mutable indexing (container[index]) operation.
  pub fn index_mut(&mut self, index: Idx) -> &mut Self::Output { unimplemented!() }

}
