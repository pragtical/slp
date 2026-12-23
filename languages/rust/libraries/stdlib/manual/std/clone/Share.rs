use std::clone::Share;

/// A trait for types whose Clone operation creates another alias to the same logical resource or shared state.
impl Share {

  /// Creates another alias to the same underlying resource or shared state.
  pub fn share(&self) -> Self { unimplemented!() }

}
