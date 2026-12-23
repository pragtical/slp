use std::intrinsics::fallback::CarrylessMul;

/// See super::carryless_mul; we just need the trait indirection to handle different types since calling intrinsics with generics doesn’t work.
impl CarrylessMul {

  /// See super::carryless_mul; we just need the trait indirection to handle different types since calling intrinsics with generics doesn’t work.
  pub fn carryless_mul(self, rhs: Self) -> Self { unimplemented!() }

}
