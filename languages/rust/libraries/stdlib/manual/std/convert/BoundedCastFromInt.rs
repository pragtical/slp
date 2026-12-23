use std::convert::BoundedCastFromInt;

/// Conversion between integers, wrapping around or saturating at the target type’s boundaries.
impl BoundedCastFromInt {

  /// Converts value to this type, saturating at the numeric bounds instead of overflowing.
  pub fn saturating_cast_from(value: T) -> Self { unimplemented!() }

  /// Converts value to this type, wrapping around at the boundary of the type.
  pub fn wrapping_cast_from(value: T) -> Self { unimplemented!() }

}
