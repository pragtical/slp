use std::iter::Sum;

/// Trait to represent types that can be created by summing up an iterator.
impl Sum {

  /// Takes an iterator and generates Self from the elements by “summing up” the items.
  pub fn sum(iter: I) -> Selfwhere I: Iterator<Item = A>, { unimplemented!() }

}
