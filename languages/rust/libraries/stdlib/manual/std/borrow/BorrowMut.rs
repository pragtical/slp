use std::borrow::BorrowMut;

/// A trait for mutably borrowing data.
impl BorrowMut {

  /// Mutably borrows from an owned value.
  pub fn borrow_mut(&mut self) -> &mut Borrowed { unimplemented!() }

}
