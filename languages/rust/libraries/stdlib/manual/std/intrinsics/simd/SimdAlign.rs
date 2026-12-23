use std::intrinsics::simd::SimdAlign;

/// A type for alignment options for SIMD masked load/store intrinsics.
impl SimdAlign {

  /// Use `std::intrinsics::simd::SimdAlign::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::intrinsics::simd::SimdAlign::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::intrinsics::simd::SimdAlign::eq(&self, other: &SimdAlign)` to obtain `bool`.
  pub fn eq(&self, other: &SimdAlign) -> bool { unimplemented!() }

  /// Use `std::intrinsics::simd::SimdAlign::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Returns the argument unchanged.
  pub fn from(t: T) -> T { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Use `std::intrinsics::simd::SimdAlign::ne(&self, other: &Rhs)` to obtain `bool`.
  pub fn ne(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::intrinsics::simd::SimdAlign::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::intrinsics::simd::SimdAlign::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::intrinsics::simd::SimdAlign::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
