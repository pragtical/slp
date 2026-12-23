use std::ops::DerefMut;

/// Used for mutable dereferencing operations, like in *v = 1;.
impl DerefMut {

  /// Mutably dereferences the value.
  pub fn deref_mut(&mut self) -> &mut Self::Target { unimplemented!() }

}
