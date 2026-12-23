use std::borrow::Borrow;

/// A trait for borrowing data.
impl Borrow {

  /// Immutably borrows from an owned value.
  pub fn borrow(&self) -> &Borrowed { unimplemented!() }

}
