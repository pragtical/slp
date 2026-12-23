use std::simd::Swizzle;

/// Creates a vector from the elements of another vector.
impl Swizzle {

  /// Creates a new vector from the elements of first and second.
  pub fn concat_swizzle( first: Simd<T, M>, second: Simd<T, M>, ) -> Simd<T, N>where T: SimdElement, { unimplemented!() }

  /// Creates a new mask from the elements of first and second.
  pub fn concat_swizzle_mask( first: Mask<T, M>, second: Mask<T, M>, ) -> Mask<T, N>where T: MaskElement, { unimplemented!() }

  /// Creates a new vector from the elements of vector.
  pub fn swizzle(vector: Simd<T, M>) -> Simd<T, N>where T: SimdElement, { unimplemented!() }

  /// Creates a new mask from the elements of mask.
  pub fn swizzle_mask(mask: Mask<T, M>) -> Mask<T, N>where T: MaskElement, { unimplemented!() }

}
