use std::intrinsics::fallback::DisjointBitOr;

/// See super::disjoint_bitor; we just need the trait indirection to handle different types since calling intrinsics with generics doesn’t work.
impl DisjointBitOr {

  /// See super::disjoint_bitor; we just need the trait indirection to handle different types since calling intrinsics with generics doesn’t work.
  pub fn disjoint_bitor(self, other: Self) -> Self { unimplemented!() }

}
