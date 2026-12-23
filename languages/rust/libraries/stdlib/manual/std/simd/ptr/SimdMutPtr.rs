use std::simd::ptr::SimdMutPtr;

/// Operations on SIMD vectors of mutable pointers.
impl SimdMutPtr {

  /// Gets the “address” portion of the pointer.
  pub fn addr(self) -> Self::Usize { unimplemented!() }

  /// Casts to a pointer of another type.
  pub fn cast(self) -> Self::CastPtr<T> { unimplemented!() }

  /// Changes constness without changing the type.
  pub fn cast_const(self) -> Self::ConstPtr { unimplemented!() }

  /// Exposes the “provenance” part of the pointer for future use in super::with_exposed_provenance_mut and returns the “address” portion.
  pub fn expose_provenance(self) -> Self::Usize { unimplemented!() }

  /// Returns true for each element that is null.
  pub fn is_null(self) -> Self::Mask { unimplemented!() }

  /// Creates a new pointer with the given address.
  pub fn with_addr(self, addr: Self::Usize) -> Self { unimplemented!() }

  /// Calculates the offset from a pointer using wrapping arithmetic.
  pub fn wrapping_add(self, count: Self::Usize) -> Self { unimplemented!() }

  /// Calculates the offset from a pointer using wrapping arithmetic.
  pub fn wrapping_offset(self, offset: Self::Isize) -> Self { unimplemented!() }

  /// Calculates the offset from a pointer using wrapping arithmetic.
  pub fn wrapping_sub(self, count: Self::Usize) -> Self { unimplemented!() }

}
