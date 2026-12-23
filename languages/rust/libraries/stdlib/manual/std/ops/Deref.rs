use std::ops::Deref;

/// Used for immutable dereferencing operations, like *v.
impl Deref {

  /// Dereferences the value.
  pub fn deref(&self) -> &Self::Target { unimplemented!() }

}
