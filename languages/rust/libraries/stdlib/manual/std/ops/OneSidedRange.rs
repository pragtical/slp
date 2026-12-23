use std::ops::OneSidedRange;

/// OneSidedRange is implemented for built-in range types that are unbounded on one side. For example, a.., ..b and ..=c implement OneSidedRange, but .., d..e, and f..=g do not.
impl OneSidedRange {

  /// An internal-only helper function for split_off and split_off_mut that returns the bound of the one-sided range.
  pub fn bound(self) -> (OneSidedRangeBound, T) { unimplemented!() }

}
