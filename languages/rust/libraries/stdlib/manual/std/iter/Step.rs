use std::iter::Step;

/// Objects that have a notion of successor and predecessor operations.
impl Step {

  /// Returns the value that would be obtained by taking the predecessor of self count times.
  pub fn backward(start: Self, count: usize) -> Self { unimplemented!() }

  /// Returns the value that would be obtained by taking the predecessor of self count times.
  pub fn backward_checked(start: Self, count: usize) -> Option<Self> { unimplemented!() }

  /// Returns the value that would be obtained by taking the successor of self count times along with a boolean tracking whether overflow occurred.
  pub fn backward_overflowing(start: Self, count: usize) -> (Self, bool) { unimplemented!() }

  /// Returns the value that would be obtained by taking the predecessor of self count times.
  pub fn backward_unchecked(start: Self, count: usize) -> Self { unimplemented!() }

  /// Returns the value that would be obtained by taking the successor of self count times.
  pub fn forward(start: Self, count: usize) -> Self { unimplemented!() }

  /// Returns the value that would be obtained by taking the successor of self count times.
  pub fn forward_checked(start: Self, count: usize) -> Option<Self> { unimplemented!() }

  /// Returns the value that would be obtained by taking the successor of self count times along with a boolean tracking whether overflow occurred.
  pub fn forward_overflowing(start: Self, count: usize) -> (Self, bool) { unimplemented!() }

  /// Returns the value that would be obtained by taking the successor of self count times.
  pub fn forward_unchecked(start: Self, count: usize) -> Self { unimplemented!() }

  /// Returns the bounds on the number of successor steps required to get from start to end like Iterator::size_hint().
  pub fn steps_between(start: &Self, end: &Self) -> (usize, Option<usize>) { unimplemented!() }

}
