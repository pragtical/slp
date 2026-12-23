use std::clone::CloneToUninit;

/// A generalization of Clone to dynamically-sized types stored in arbitrary containers.
impl CloneToUninit {

  /// Performs copy-assignment from self to dest.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

}
