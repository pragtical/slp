use std::intrinsics::fallback::FunnelShift;

/// See super::unchecked_funnel_shl; we just need the trait indirection to handle different types since calling intrinsics with generics doesn’t work.
impl FunnelShift {

  /// See super::unchecked_funnel_shl; we just need the trait indirection to handle different types since calling intrinsics with generics doesn’t work.
  pub fn unchecked_funnel_shl(self, right: Self, shift: u32) -> Self { unimplemented!() }

  /// See super::unchecked_funnel_shr; we just need the trait indirection to handle different types since calling intrinsics with generics doesn’t work.
  pub fn unchecked_funnel_shr(self, right: Self, shift: u32) -> Self { unimplemented!() }

}
