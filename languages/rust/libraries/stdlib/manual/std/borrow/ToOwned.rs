use std::borrow::ToOwned;

/// A generalization of Clone to borrowed data.
impl ToOwned {

  /// Uses borrowed data to replace owned data, usually by cloning.
  pub fn clone_into(&self, target: &mut Self::Owned) -> () { unimplemented!() }

  /// Creates owned data from borrowed data, usually by cloning.
  pub fn to_owned(&self) -> Self::Owned { unimplemented!() }

}
