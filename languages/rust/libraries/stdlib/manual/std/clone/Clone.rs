use std::clone::Clone;

/// Derive macro generating an impl of the trait Clone.
impl Clone {

  /// Returns a duplicate of the value.
  pub fn clone(&self) -> Self { unimplemented!() }

  /// Performs copy-assignment from source.
  pub fn clone_from(&mut self, source: &Self) -> () { unimplemented!() }

}
