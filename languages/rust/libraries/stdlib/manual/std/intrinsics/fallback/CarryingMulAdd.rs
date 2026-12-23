use std::intrinsics::fallback::CarryingMulAdd;

/// This trait is not dyn compatible.
impl CarryingMulAdd {

  /// Use `std::intrinsics::fallback::CarryingMulAdd::carrying_mul_add( self, multiplicand: Self, addend: Self, carry: Self, )` to obtain `(Self::Unsigned, Self)`.
  pub fn carrying_mul_add( self, multiplicand: Self, addend: Self, carry: Self, ) -> (Self::Unsigned, Self) { unimplemented!() }

}
