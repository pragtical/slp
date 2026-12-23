use std::cmp::PartialOrd;

/// Derive macro generating an impl of the trait PartialOrd. The behavior of this macro is described in detail here.
impl PartialOrd {

  /// Tests greater than or equal to (for self and other) and is used by the >= operator.
  pub fn ge(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Tests greater than (for self and other) and is used by the > operator.
  pub fn gt(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Tests less than or equal to (for self and other) and is used by the <= operator.
  pub fn le(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Tests less than (for self and other) and is used by the < operator.
  pub fn lt(&self, other: &Rhs) -> bool { unimplemented!() }

  /// This method returns an ordering between self and other values if one exists.
  pub fn partial_cmp(&self, other: &Rhs) -> Option<Ordering> { unimplemented!() }

}
