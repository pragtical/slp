use std::slice::SliceIndex;

/// A helper trait used for indexing operations.
impl SliceIndex {

  /// Returns a shared reference to the output at this location, if in bounds.
  pub fn get(self, slice: &T) -> Option<&Self::Output> { unimplemented!() }

  /// Returns a mutable reference to the output at this location, if in bounds.
  pub fn get_mut(self, slice: &mut T) -> Option<&mut Self::Output> { unimplemented!() }

  /// Returns a pointer to the output at this location, without performing any bounds checking.
  pub fn get_unchecked(self, slice: *const T) -> *const Self::Output { unimplemented!() }

  /// Returns a mutable pointer to the output at this location, without performing any bounds checking.
  pub fn get_unchecked_mut(self, slice: *mut T) -> *mut Self::Output { unimplemented!() }

  /// Returns a shared reference to the output at this location, panicking if out of bounds.
  pub fn index(self, slice: &T) -> &Self::Output { unimplemented!() }

  /// Returns a mutable reference to the output at this location, panicking if out of bounds.
  pub fn index_mut(self, slice: &mut T) -> &mut Self::Output { unimplemented!() }

}
