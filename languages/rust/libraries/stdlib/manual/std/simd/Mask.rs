use std::simd::Mask;

/// A SIMD vector mask for N elements of width specified by Element.
impl Mask {

  /// Returns true if all elements are set, or false otherwise.
  pub fn all(self) -> bool { unimplemented!() }

  /// Returns true if any element is set, or false otherwise.
  pub fn any(self) -> bool { unimplemented!() }

  /// Use `std::simd::Mask::bitand(self, rhs: Mask<T, N>)` to obtain `Mask<T, N>`.
  pub fn bitand(self, rhs: Mask<T, N>) -> Mask<T, N> { unimplemented!() }

  /// Use `std::simd::Mask::bitand_assign(&mut self, rhs: Mask<T, N>)` to obtain `()`.
  pub fn bitand_assign(&mut self, rhs: Mask<T, N>) -> () { unimplemented!() }

  /// Use `std::simd::Mask::bitor(self, rhs: Mask<T, N>)` to obtain `Mask<T, N>`.
  pub fn bitor(self, rhs: Mask<T, N>) -> Mask<T, N> { unimplemented!() }

  /// Use `std::simd::Mask::bitor_assign(&mut self, rhs: Mask<T, N>)` to obtain `()`.
  pub fn bitor_assign(&mut self, rhs: Mask<T, N>) -> () { unimplemented!() }

  /// Use `std::simd::Mask::bitxor(self, rhs: Mask<T, N>)` to obtain `<Mask<T, N> as BitXor>::Output`.
  pub fn bitxor(self, rhs: Mask<T, N>) -> <Mask<T, N> as BitXor>::Output { unimplemented!() }

  /// Use `std::simd::Mask::bitxor_assign(&mut self, rhs: Mask<T, N>)` to obtain `()`.
  pub fn bitxor_assign(&mut self, rhs: Mask<T, N>) -> () { unimplemented!() }

  /// Use `std::simd::Mask::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::simd::Mask::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Converts the mask to a mask of any other element size.
  pub fn cast(self) -> Mask<U, N>where U: MaskElement, { unimplemented!() }

  /// Use `std::simd::Mask::clone(&self)` to obtain `Mask<T, N>`.
  pub fn clone(&self) -> Mask<T, N> { unimplemented!() }

  /// Use `std::simd::Mask::clone_from(&mut self, source: &Self)` to obtain `()`.
  pub fn clone_from(&mut self, source: &Self) -> () { unimplemented!() }

  /// Use `std::simd::Mask::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `std::simd::Mask::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Use `std::simd::Mask::default()` to obtain `Mask<T, N>`.
  pub fn default() -> Mask<T, N> { unimplemented!() }

  /// Deinterleave two masks.
  pub fn deinterleave(self, other: Mask<T, N>) -> (Mask<T, N>, Mask<T, N>) { unimplemented!() }

  /// Use `std::simd::Mask::eq(&self, other: &Mask<T, N>)` to obtain `bool`.
  pub fn eq(&self, other: &Mask<T, N>) -> bool { unimplemented!() }

  /// Extract a vector from another vector.
  pub fn extract(self) -> Mask<T, LEN> { unimplemented!() }

  /// Finds the index of the first set element.
  pub fn first_set(self) -> Option<usize> { unimplemented!() }

  /// Use `std::simd::Mask::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Use `std::simd::Mask::from(vector: Mask<T, N>)` to obtain `[bool`.
  pub fn from(vector: Mask<T, N>) -> [bool { unimplemented!() }

  /// Converts an array of bools to a SIMD mask.
  pub fn from_array(array: [bool; N]) -> Mask<T, N> { unimplemented!() }

  /// Creates a mask from a bitmask.
  pub fn from_bitmask(bitmask: u64) -> Mask<T, N> { unimplemented!() }

  /// Converts a vector of integers to a mask, where 0 represents false and -1 represents true.
  pub fn from_simd(value: Simd<T, N>) -> Mask<T, N> { unimplemented!() }

  /// Converts a vector of integers to a mask, where 0 represents false and -1 represents true.
  pub fn from_simd_unchecked(value: Simd<T, N>) -> Mask<T, N> { unimplemented!() }

  /// Use `std::simd::Mask::ge(&self, other: &Rhs)` to obtain `bool`.
  pub fn ge(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::simd::Mask::gt(&self, other: &Rhs)` to obtain `bool`.
  pub fn gt(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Interleave two masks.
  pub fn interleave(self, other: Mask<T, N>) -> (Mask<T, N>, Mask<T, N>) { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Finds the index of the last set element.
  pub fn last_set(self) -> Option<usize> { unimplemented!() }

  /// Use `std::simd::Mask::le(&self, other: &Rhs)` to obtain `bool`.
  pub fn le(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::simd::Mask::lt(&self, other: &Rhs)` to obtain `bool`.
  pub fn lt(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::simd::Mask::ne(&self, other: &Rhs)` to obtain `bool`.
  pub fn ne(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::simd::Mask::not(self)` to obtain `<Mask<T, N> as Not>::Output`.
  pub fn not(self) -> <Mask<T, N> as Not>::Output { unimplemented!() }

  /// Use `std::simd::Mask::partial_cmp(&self, other: &Mask<T, N>)` to obtain `Option<Ordering>`.
  pub fn partial_cmp(&self, other: &Mask<T, N>) -> Option<Ordering> { unimplemented!() }

  /// Resize a mask.
  pub fn resize(self, value: bool) -> Mask<T, M> { unimplemented!() }

  /// Reverse the order of the elements in the mask.
  pub fn reverse(self) -> Mask<T, N> { unimplemented!() }

  /// Rotates the mask such that the first OFFSET elements of the slice move to the end while the last self.len() - OFFSET elements move to the front. After calling rotate_elements_left, the element previously at index OFFSET will become the first element in the slice.
  pub fn rotate_elements_left(self) -> Mask<T, N> { unimplemented!() }

  /// Rotates the mask such that the first self.len() - OFFSET elements of the mask move to the end while the last OFFSET elements move to the front. After calling rotate_elements_right, the element previously at index self.len() - OFFSET will become the first element in the slice.
  pub fn rotate_elements_right(self) -> Mask<T, N> { unimplemented!() }

  /// Use `std::simd::Mask::select(self, true_values: Mask<T, N>, false_values: Mask<T, N>)` to obtain `Mask<T, N>`.
  pub fn select(self, true_values: Mask<T, N>, false_values: Mask<T, N>) -> Mask<T, N> { unimplemented!() }

  /// Sets the value of the specified element.
  pub fn set(&mut self, index: usize, value: bool) -> () { unimplemented!() }

  /// Sets the value of the specified element.
  pub fn set_unchecked(&mut self, index: usize, value: bool) -> () { unimplemented!() }

  /// Shifts the mask elements to the left by OFFSET, filling in with padding from the right.
  pub fn shift_elements_left( self, padding: bool, ) -> Mask<T, N> { unimplemented!() }

  /// Shifts the mask elements to the right by OFFSET, filling in with padding from the left.
  pub fn shift_elements_right( self, padding: bool, ) -> Mask<T, N> { unimplemented!() }

  /// Use `std::simd::Mask::simd_clamp(self, min: Mask<i8, N>, max: Mask<i8, N>)` to obtain `Mask<i8, N>`.
  pub fn simd_clamp(self, min: Mask<i8, N>, max: Mask<i8, N>) -> Mask<i8, N> { unimplemented!() }

  /// Use `std::simd::Mask::simd_eq(self, other: Mask<i8, N>)` to obtain `<Mask<i8, N> as SimdPartialEq>::Mask`.
  pub fn simd_eq(self, other: Mask<i8, N>) -> <Mask<i8, N> as SimdPartialEq>::Mask { unimplemented!() }

  /// Use `std::simd::Mask::simd_ge(self, other: Mask<i8, N>)` to obtain `<Mask<i8, N> as SimdPartialEq>::Mask`.
  pub fn simd_ge(self, other: Mask<i8, N>) -> <Mask<i8, N> as SimdPartialEq>::Mask { unimplemented!() }

  /// Use `std::simd::Mask::simd_gt(self, other: Mask<i8, N>)` to obtain `<Mask<i8, N> as SimdPartialEq>::Mask`.
  pub fn simd_gt(self, other: Mask<i8, N>) -> <Mask<i8, N> as SimdPartialEq>::Mask { unimplemented!() }

  /// Use `std::simd::Mask::simd_le(self, other: Mask<i8, N>)` to obtain `<Mask<i8, N> as SimdPartialEq>::Mask`.
  pub fn simd_le(self, other: Mask<i8, N>) -> <Mask<i8, N> as SimdPartialEq>::Mask { unimplemented!() }

  /// Use `std::simd::Mask::simd_lt(self, other: Mask<i8, N>)` to obtain `<Mask<i8, N> as SimdPartialEq>::Mask`.
  pub fn simd_lt(self, other: Mask<i8, N>) -> <Mask<i8, N> as SimdPartialEq>::Mask { unimplemented!() }

  /// Use `std::simd::Mask::simd_max(self, other: Mask<i8, N>)` to obtain `Mask<i8, N>`.
  pub fn simd_max(self, other: Mask<i8, N>) -> Mask<i8, N> { unimplemented!() }

  /// Use `std::simd::Mask::simd_min(self, other: Mask<i8, N>)` to obtain `Mask<i8, N>`.
  pub fn simd_min(self, other: Mask<i8, N>) -> Mask<i8, N> { unimplemented!() }

  /// Use `std::simd::Mask::simd_ne(self, other: Mask<i8, N>)` to obtain `<Mask<i8, N> as SimdPartialEq>::Mask`.
  pub fn simd_ne(self, other: Mask<i8, N>) -> <Mask<i8, N> as SimdPartialEq>::Mask { unimplemented!() }

  /// Constructs a mask by setting all elements to the given value.
  pub fn splat(value: bool) -> Mask<T, N> { unimplemented!() }

  /// Tests the value of the specified element.
  pub fn test(&self, index: usize) -> bool { unimplemented!() }

  /// Tests the value of the specified element.
  pub fn test_unchecked(&self, index: usize) -> bool { unimplemented!() }

  /// Converts a SIMD mask to an array of bools.
  pub fn to_array(self) -> [bool { unimplemented!() }

  /// Creates a bitmask from a mask.
  pub fn to_bitmask(self) -> u64 { unimplemented!() }

  /// Use `std::simd::Mask::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Converts the mask to a vector of integers, where 0 represents false and -1 represents true.
  pub fn to_simd(self) -> Simd<T, N> { unimplemented!() }

  /// Use `std::simd::Mask::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::simd::Mask::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::simd::Mask::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
