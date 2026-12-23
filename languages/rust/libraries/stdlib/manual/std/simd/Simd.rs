use std::simd::Simd;

/// A SIMD vector with the shape of [T; N] but the operations of T.
impl Simd {

  /// Use `std::simd::Simd::abs(self)` to obtain `Simd<f16, N>`.
  pub fn abs(self) -> Simd<f16, N> { unimplemented!() }

  /// Use `std::simd::Simd::abs_diff(self, second: Simd<i8, N>)` to obtain `<Simd<i8, N> as SimdInt>::Unsigned`.
  pub fn abs_diff(self, second: Simd<i8, N>) -> <Simd<i8, N> as SimdInt>::Unsigned { unimplemented!() }

  /// Use `std::simd::Simd::add(self, rhs: Simd<i8, N>)` to obtain `<Simd<i8, N> as Add>::Output`.
  pub fn add(self, rhs: Simd<i8, N>) -> <Simd<i8, N> as Add>::Output { unimplemented!() }

  /// Use `std::simd::Simd::add_assign(&mut self, rhs: U)` to obtain `()`.
  pub fn add_assign(&mut self, rhs: U) -> () { unimplemented!() }

  /// Use `std::simd::Simd::addr(self)` to obtain `<Simd<*const T, N> as SimdConstPtr>::Usize`.
  pub fn addr(self) -> <Simd<*const T, N> as SimdConstPtr>::Usize { unimplemented!() }

  /// Returns an array reference containing the entire SIMD vector.
  pub fn as_array(&self) -> &[T { unimplemented!() }

  /// Use `std::simd::Simd::as_mut(&mut self)` to obtain `&mut [T`.
  pub fn as_mut(&mut self) -> &mut [T { unimplemented!() }

  /// Returns a mutable array reference containing the entire SIMD vector.
  pub fn as_mut_array(&mut self) -> &mut [T { unimplemented!() }

  /// Use `std::simd::Simd::as_ref(&self)` to obtain `&[T`.
  pub fn as_ref(&self) -> &[T { unimplemented!() }

  /// Use `std::simd::Simd::bitand(self, rhs: Simd<i8, N>)` to obtain `<Simd<i8, N> as BitAnd>::Output`.
  pub fn bitand(self, rhs: Simd<i8, N>) -> <Simd<i8, N> as BitAnd>::Output { unimplemented!() }

  /// Use `std::simd::Simd::bitand_assign(&mut self, rhs: U)` to obtain `()`.
  pub fn bitand_assign(&mut self, rhs: U) -> () { unimplemented!() }

  /// Use `std::simd::Simd::bitor(self, rhs: Simd<i8, N>)` to obtain `<Simd<i8, N> as BitOr>::Output`.
  pub fn bitor(self, rhs: Simd<i8, N>) -> <Simd<i8, N> as BitOr>::Output { unimplemented!() }

  /// Use `std::simd::Simd::bitor_assign(&mut self, rhs: U)` to obtain `()`.
  pub fn bitor_assign(&mut self, rhs: U) -> () { unimplemented!() }

  /// Use `std::simd::Simd::bitxor(self, rhs: Simd<i8, N>)` to obtain `<Simd<i8, N> as BitXor>::Output`.
  pub fn bitxor(self, rhs: Simd<i8, N>) -> <Simd<i8, N> as BitXor>::Output { unimplemented!() }

  /// Use `std::simd::Simd::bitxor_assign(&mut self, rhs: U)` to obtain `()`.
  pub fn bitxor_assign(&mut self, rhs: U) -> () { unimplemented!() }

  /// Use `std::simd::Simd::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::simd::Simd::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::simd::Simd::cast(self)` to obtain `<Simd<*const T, N> as SimdConstPtr>::CastPtr<U>`.
  pub fn cast(self) -> <Simd<*const T, N> as SimdConstPtr>::CastPtr<U> { unimplemented!() }

  /// Use `std::simd::Simd::cast_const(self)` to obtain `<Simd<*mut T, N> as SimdMutPtr>::ConstPtr`.
  pub fn cast_const(self) -> <Simd<*mut T, N> as SimdMutPtr>::ConstPtr { unimplemented!() }

  /// Use `std::simd::Simd::cast_mut(self)` to obtain `<Simd<*const T, N> as SimdConstPtr>::MutPtr`.
  pub fn cast_mut(self) -> <Simd<*const T, N> as SimdConstPtr>::MutPtr { unimplemented!() }

  /// Use `std::simd::Simd::ceil(self)` to obtain `Self`.
  pub fn ceil(self) -> Self { unimplemented!() }

  /// Use `std::simd::Simd::clamp(self, min: Self, max: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn clamp(self, min: Self, max: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::simd::Simd::clamp_to(self, range: R)` to obtain `Selfwhere Self: Sized, R: ClampBounds<Self>,`.
  pub fn clamp_to(self, range: R) -> Selfwhere Self: Sized, R: ClampBounds<Self>, { unimplemented!() }

  /// Use `std::simd::Simd::clone(&self)` to obtain `Simd<T, N>`.
  pub fn clone(&self) -> Simd<T, N> { unimplemented!() }

  /// Use `std::simd::Simd::clone_from(&mut self, source: &Self)` to obtain `()`.
  pub fn clone_from(&mut self, source: &Self) -> () { unimplemented!() }

  /// Use `std::simd::Simd::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `std::simd::Simd::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Use `std::simd::Simd::cmp(&self, other: &Simd<T, N>)` to obtain `Ordering`.
  pub fn cmp(&self, other: &Simd<T, N>) -> Ordering { unimplemented!() }

  /// Writes a SIMD vector to the first N elements of a slice.
  pub fn copy_to_slice(self, slice: &mut [T]) -> () { unimplemented!() }

  /// Use `std::simd::Simd::copysign(self, sign: Simd<f16, N>)` to obtain `Simd<f16, N>`.
  pub fn copysign(self, sign: Simd<f16, N>) -> Simd<f16, N> { unimplemented!() }

  /// Use `std::simd::Simd::cos(self)` to obtain `Self`.
  pub fn cos(self) -> Self { unimplemented!() }

  /// Use `std::simd::Simd::count_ones(self)` to obtain `<Simd<i8, N> as SimdInt>::Unsigned`.
  pub fn count_ones(self) -> <Simd<i8, N> as SimdInt>::Unsigned { unimplemented!() }

  /// Use `std::simd::Simd::count_zeros(self)` to obtain `<Simd<i8, N> as SimdInt>::Unsigned`.
  pub fn count_zeros(self) -> <Simd<i8, N> as SimdInt>::Unsigned { unimplemented!() }

  /// Use `std::simd::Simd::default()` to obtain `Simd<T, N>`.
  pub fn default() -> Simd<T, N> { unimplemented!() }

  /// Deinterleave two vectors.
  pub fn deinterleave(self, other: Simd<T, N>) -> (Simd<T, N>, Simd<T, N>) { unimplemented!() }

  /// Use `std::simd::Simd::div(self, rhs: Simd<i8, N>)` to obtain `<Simd<i8, N> as Div>::Output`.
  pub fn div(self, rhs: Simd<i8, N>) -> <Simd<i8, N> as Div>::Output { unimplemented!() }

  /// Use `std::simd::Simd::div_assign(&mut self, rhs: U)` to obtain `()`.
  pub fn div_assign(&mut self, rhs: U) -> () { unimplemented!() }

  /// Use `std::simd::Simd::eq(&self, other: &Simd<T, N>)` to obtain `bool`.
  pub fn eq(&self, other: &Simd<T, N>) -> bool { unimplemented!() }

  /// Use `std::simd::Simd::exp(self)` to obtain `Self`.
  pub fn exp(self) -> Self { unimplemented!() }

  /// Use `std::simd::Simd::exp2(self)` to obtain `Self`.
  pub fn exp2(self) -> Self { unimplemented!() }

  /// Use `std::simd::Simd::expose_provenance(self)` to obtain `<Simd<*const T, N> as SimdConstPtr>::Usize`.
  pub fn expose_provenance(self) -> <Simd<*const T, N> as SimdConstPtr>::Usize { unimplemented!() }

  /// Extract a vector from another vector.
  pub fn extract(self) -> Simd<T, LEN> { unimplemented!() }

  /// Use `std::simd::Simd::floor(self)` to obtain `Self`.
  pub fn floor(self) -> Self { unimplemented!() }

  /// A Simd<T, N> has a debug format like the one for [T]:
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Use `std::simd::Simd::fract(self)` to obtain `Self`.
  pub fn fract(self) -> Self { unimplemented!() }

  /// Use `std::simd::Simd::from(vector: Simd<T, N>)` to obtain `[T`.
  pub fn from(vector: Simd<T, N>) -> [T { unimplemented!() }

  /// Converts an array to a SIMD vector.
  pub fn from_array(array: [T; N]) -> Simd<T, N> { unimplemented!() }

  /// Use `std::simd::Simd::from_be_bytes(bytes: <Simd<u8, 1> as ToBytes>::Bytes)` to obtain `Simd<u8, 1>`.
  pub fn from_be_bytes(bytes: <Simd<u8, 1> as ToBytes>::Bytes) -> Simd<u8, 1> { unimplemented!() }

  /// Use `std::simd::Simd::from_bits(bits: Simd<u16, N>)` to obtain `Simd<f16, N>`.
  pub fn from_bits(bits: Simd<u16, N>) -> Simd<f16, N> { unimplemented!() }

  /// Use `std::simd::Simd::from_le_bytes(bytes: <Simd<u8, 1> as ToBytes>::Bytes)` to obtain `Simd<u8, 1>`.
  pub fn from_le_bytes(bytes: <Simd<u8, 1> as ToBytes>::Bytes) -> Simd<u8, 1> { unimplemented!() }

  /// Use `std::simd::Simd::from_ne_bytes(bytes: <Simd<u8, 1> as ToBytes>::Bytes)` to obtain `Simd<u8, 1>`.
  pub fn from_ne_bytes(bytes: <Simd<u8, 1> as ToBytes>::Bytes) -> Simd<u8, 1> { unimplemented!() }

  /// Converts a slice to a SIMD vector containing slice[..N].
  pub fn from_slice(slice: &[T]) -> Simd<T, N> { unimplemented!() }

  /// Reads from potentially discontiguous indices in slice to construct a SIMD vector. If an index is out-of-bounds, the element is instead selected from the or vector.
  pub fn gather_or( slice: &[T], idxs: Simd<usize, N>, or: Simd<T, N>, ) -> Simd<T, N> { unimplemented!() }

  /// Reads from indices in slice to construct a SIMD vector. If an index is out-of-bounds, the element is set to the default given by T: Default.
  pub fn gather_or_default(slice: &[T], idxs: Simd<usize, N>) -> Simd<T, N>where T: Default, { unimplemented!() }

  /// Reads elementwise from pointers into a SIMD vector.
  pub fn gather_ptr(source: Simd<*const T, N>) -> Simd<T, N>where T: Default, { unimplemented!() }

  /// Reads from indices in slice to construct a SIMD vector. The mask enables all true indices and disables all false indices. If an index is disabled or is out-of-bounds, the element is selected from the or vector.
  pub fn gather_select( slice: &[T], enable: Mask<isize, N>, idxs: Simd<usize, N>, or: Simd<T, N>, ) -> Simd<T, N> { unimplemented!() }

  /// Conditionally read elementwise from pointers into a SIMD vector. The mask enables all true pointers and disables all false pointers. If a pointer is disabled, the element is selected from the or vector, and no read is performed.
  pub fn gather_select_ptr( source: Simd<*const T, N>, enable: Mask<isize, N>, or: Simd<T, N>, ) -> Simd<T, N> { unimplemented!() }

  /// Reads from indices in slice to construct a SIMD vector. The mask enables all true indices and disables all false indices. If an index is disabled, the element is selected from the or vector.
  pub fn gather_select_unchecked( slice: &[T], enable: Mask<isize, N>, idxs: Simd<usize, N>, or: Simd<T, N>, ) -> Simd<T, N> { unimplemented!() }

  /// Use `std::simd::Simd::ge(&self, other: &Rhs)` to obtain `bool`.
  pub fn ge(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::simd::Simd::gt(&self, other: &Rhs)` to obtain `bool`.
  pub fn gt(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::simd::Simd::hash(&self, state: &mut H)` to obtain `()`.
  pub fn hash(&self, state: &mut H) -> () { unimplemented!() }

  /// Use `std::simd::Simd::hash_slice(data: &[Self], state: &mut H)` to obtain `()`.
  pub fn hash_slice(data: &[Self], state: &mut H) -> () { unimplemented!() }

  /// Use `std::simd::Simd::index(&self, index: I)` to obtain `&<Simd<T, N> as Index<I>>::Output`.
  pub fn index(&self, index: I) -> &<Simd<T, N> as Index<I>>::Output { unimplemented!() }

  /// Use `std::simd::Simd::index_mut(&mut self, index: I)` to obtain `&mut <Simd<T, N> as Index<I>>::Output`.
  pub fn index_mut(&mut self, index: I) -> &mut <Simd<T, N> as Index<I>>::Output { unimplemented!() }

  /// Interleave two vectors.
  pub fn interleave(self, other: Simd<T, N>) -> (Simd<T, N>, Simd<T, N>) { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Use `std::simd::Simd::is_finite(self)` to obtain `<Simd<f16, N> as SimdFloat>::Mask`.
  pub fn is_finite(self) -> <Simd<f16, N> as SimdFloat>::Mask { unimplemented!() }

  /// Use `std::simd::Simd::is_infinite(self)` to obtain `<Simd<f16, N> as SimdFloat>::Mask`.
  pub fn is_infinite(self) -> <Simd<f16, N> as SimdFloat>::Mask { unimplemented!() }

  /// Use `std::simd::Simd::is_nan(self)` to obtain `<Simd<f16, N> as SimdFloat>::Mask`.
  pub fn is_nan(self) -> <Simd<f16, N> as SimdFloat>::Mask { unimplemented!() }

  /// Use `std::simd::Simd::is_negative(self)` to obtain `<Simd<i8, N> as SimdInt>::Mask`.
  pub fn is_negative(self) -> <Simd<i8, N> as SimdInt>::Mask { unimplemented!() }

  /// Use `std::simd::Simd::is_normal(self)` to obtain `<Simd<f16, N> as SimdFloat>::Mask`.
  pub fn is_normal(self) -> <Simd<f16, N> as SimdFloat>::Mask { unimplemented!() }

  /// Use `std::simd::Simd::is_null(self)` to obtain `<Simd<*const T, N> as SimdConstPtr>::Mask`.
  pub fn is_null(self) -> <Simd<*const T, N> as SimdConstPtr>::Mask { unimplemented!() }

  /// Use `std::simd::Simd::is_positive(self)` to obtain `<Simd<i8, N> as SimdInt>::Mask`.
  pub fn is_positive(self) -> <Simd<i8, N> as SimdInt>::Mask { unimplemented!() }

  /// Use `std::simd::Simd::is_sign_negative(self)` to obtain `<Simd<f16, N> as SimdFloat>::Mask`.
  pub fn is_sign_negative(self) -> <Simd<f16, N> as SimdFloat>::Mask { unimplemented!() }

  /// Use `std::simd::Simd::is_sign_positive(self)` to obtain `<Simd<f16, N> as SimdFloat>::Mask`.
  pub fn is_sign_positive(self) -> <Simd<f16, N> as SimdFloat>::Mask { unimplemented!() }

  /// Use `std::simd::Simd::is_subnormal(self)` to obtain `<Simd<f16, N> as SimdFloat>::Mask`.
  pub fn is_subnormal(self) -> <Simd<f16, N> as SimdFloat>::Mask { unimplemented!() }

  /// Use `std::simd::Simd::le(&self, other: &Rhs)` to obtain `bool`.
  pub fn le(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::simd::Simd::leading_ones(self)` to obtain `<Simd<i8, N> as SimdInt>::Unsigned`.
  pub fn leading_ones(self) -> <Simd<i8, N> as SimdInt>::Unsigned { unimplemented!() }

  /// Use `std::simd::Simd::leading_zeros(self)` to obtain `<Simd<i8, N> as SimdInt>::Unsigned`.
  pub fn leading_zeros(self) -> <Simd<i8, N> as SimdInt>::Unsigned { unimplemented!() }

  /// Returns the number of elements in this SIMD vector.
  pub fn len(&self) -> usize { unimplemented!() }

  /// Use `std::simd::Simd::ln(self)` to obtain `Self`.
  pub fn ln(self) -> Self { unimplemented!() }

  /// Reads contiguous elements from slice. Elements are read so long as they’re in-bounds for the slice. Otherwise, the corresponding value from or is passed through.
  pub fn load_or(slice: &[T], or: Simd<T, N>) -> Simd<T, N> { unimplemented!() }

  /// Reads contiguous elements from slice. Elements are read so long as they’re in-bounds for the slice. Otherwise, the default value for the element type is returned.
  pub fn load_or_default(slice: &[T]) -> Simd<T, N>where T: Default, { unimplemented!() }

  /// Reads contiguous elements from slice. Each element is read from memory if its corresponding element in enable is true.
  pub fn load_select( slice: &[T], enable: Mask<<T as SimdElement>::Mask, N>, or: Simd<T, N>, ) -> Simd<T, N> { unimplemented!() }

  /// Reads contiguous elements from slice. Each element is read from memory if its corresponding element in enable is true.
  pub fn load_select_or_default( slice: &[T], enable: Mask<<T as SimdElement>::Mask, N>, ) -> Simd<T, N>where T: Default, { unimplemented!() }

  /// Reads contiguous elements starting at ptr. Each element is read from memory if its corresponding element in enable is true.
  pub fn load_select_ptr( ptr: *const T, enable: Mask<<T as SimdElement>::Mask, N>, or: Simd<T, N>, ) -> Simd<T, N> { unimplemented!() }

  /// Reads contiguous elements from slice. Each element is read from memory if its corresponding element in enable is true.
  pub fn load_select_unchecked( slice: &[T], enable: Mask<<T as SimdElement>::Mask, N>, or: Simd<T, N>, ) -> Simd<T, N> { unimplemented!() }

  /// Use `std::simd::Simd::log(self, base: Self)` to obtain `Self`.
  pub fn log(self, base: Self) -> Self { unimplemented!() }

  /// Use `std::simd::Simd::log10(self)` to obtain `Self`.
  pub fn log10(self) -> Self { unimplemented!() }

  /// Use `std::simd::Simd::log2(self)` to obtain `Self`.
  pub fn log2(self) -> Self { unimplemented!() }

  /// Use `std::simd::Simd::lt(&self, other: &Rhs)` to obtain `bool`.
  pub fn lt(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::simd::Simd::max(self, other: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn max(self, other: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::simd::Simd::min(self, other: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn min(self, other: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::simd::Simd::mul(self, rhs: Simd<i8, N>)` to obtain `<Simd<i8, N> as Mul>::Output`.
  pub fn mul(self, rhs: Simd<i8, N>) -> <Simd<i8, N> as Mul>::Output { unimplemented!() }

  /// Use `std::simd::Simd::mul_add(self, a: Self, b: Self)` to obtain `Self`.
  pub fn mul_add(self, a: Self, b: Self) -> Self { unimplemented!() }

  /// Use `std::simd::Simd::mul_assign(&mut self, rhs: U)` to obtain `()`.
  pub fn mul_assign(&mut self, rhs: U) -> () { unimplemented!() }

  /// Use `std::simd::Simd::ne(&self, other: &Simd<T, N>)` to obtain `bool`.
  pub fn ne(&self, other: &Simd<T, N>) -> bool { unimplemented!() }

  /// Use `std::simd::Simd::neg(self)` to obtain `<Simd<f16, N> as Neg>::Output`.
  pub fn neg(self) -> <Simd<f16, N> as Neg>::Output { unimplemented!() }

  /// Use `std::simd::Simd::not(self)` to obtain `<Simd<i8, N> as Not>::Output`.
  pub fn not(self) -> <Simd<i8, N> as Not>::Output { unimplemented!() }

  /// Use `std::simd::Simd::partial_cmp(&self, other: &Simd<T, N>)` to obtain `Option<Ordering>`.
  pub fn partial_cmp(&self, other: &Simd<T, N>) -> Option<Ordering> { unimplemented!() }

  /// Use `std::simd::Simd::product(iter: I)` to obtain `Simd<f32, N>where I: Iterator<Item = Simd<f32, N>>,`.
  pub fn product(iter: I) -> Simd<f32, N>where I: Iterator<Item = Simd<f32, N>>, { unimplemented!() }

  /// Use `std::simd::Simd::recip(self)` to obtain `Simd<f16, N>`.
  pub fn recip(self) -> Simd<f16, N> { unimplemented!() }

  /// Use `std::simd::Simd::reduce_and(self)` to obtain `<Simd<i8, N> as SimdInt>::Scalar`.
  pub fn reduce_and(self) -> <Simd<i8, N> as SimdInt>::Scalar { unimplemented!() }

  /// Use `std::simd::Simd::reduce_max(self)` to obtain `<Simd<f16, N> as SimdFloat>::Scalar`.
  pub fn reduce_max(self) -> <Simd<f16, N> as SimdFloat>::Scalar { unimplemented!() }

  /// Use `std::simd::Simd::reduce_min(self)` to obtain `<Simd<f16, N> as SimdFloat>::Scalar`.
  pub fn reduce_min(self) -> <Simd<f16, N> as SimdFloat>::Scalar { unimplemented!() }

  /// Use `std::simd::Simd::reduce_or(self)` to obtain `<Simd<i8, N> as SimdInt>::Scalar`.
  pub fn reduce_or(self) -> <Simd<i8, N> as SimdInt>::Scalar { unimplemented!() }

  /// Use `std::simd::Simd::reduce_product(self)` to obtain `<Simd<f16, N> as SimdFloat>::Scalar`.
  pub fn reduce_product(self) -> <Simd<f16, N> as SimdFloat>::Scalar { unimplemented!() }

  /// Use `std::simd::Simd::reduce_sum(self)` to obtain `<Simd<f16, N> as SimdFloat>::Scalar`.
  pub fn reduce_sum(self) -> <Simd<f16, N> as SimdFloat>::Scalar { unimplemented!() }

  /// Use `std::simd::Simd::reduce_xor(self)` to obtain `<Simd<i8, N> as SimdInt>::Scalar`.
  pub fn reduce_xor(self) -> <Simd<i8, N> as SimdInt>::Scalar { unimplemented!() }

  /// Use `std::simd::Simd::rem(self, rhs: Simd<i8, N>)` to obtain `<Simd<i8, N> as Rem>::Output`.
  pub fn rem(self, rhs: Simd<i8, N>) -> <Simd<i8, N> as Rem>::Output { unimplemented!() }

  /// Use `std::simd::Simd::rem_assign(&mut self, rhs: U)` to obtain `()`.
  pub fn rem_assign(&mut self, rhs: U) -> () { unimplemented!() }

  /// Resize a vector.
  pub fn resize(self, value: T) -> Simd<T, M> { unimplemented!() }

  /// Reverse the order of the elements in the vector.
  pub fn reverse(self) -> Simd<T, N> { unimplemented!() }

  /// Use `std::simd::Simd::reverse_bits(self)` to obtain `Simd<i8, N>`.
  pub fn reverse_bits(self) -> Simd<i8, N> { unimplemented!() }

  /// Rotates the vector such that the first OFFSET elements of the slice move to the end while the last self.len() - OFFSET elements move to the front. After calling rotate_elements_left, the element previously at index OFFSET will become the first element in the slice.
  pub fn rotate_elements_left(self) -> Simd<T, N> { unimplemented!() }

  /// Rotates the vector such that the first self.len() - OFFSET elements of the vector move to the end while the last OFFSET elements move to the front. After calling rotate_elements_right, the element previously at index self.len() - OFFSET will become the first element in the slice.
  pub fn rotate_elements_right(self) -> Simd<T, N> { unimplemented!() }

  /// Use `std::simd::Simd::round(self)` to obtain `Self`.
  pub fn round(self) -> Self { unimplemented!() }

  /// Use `std::simd::Simd::round_ties_even(self)` to obtain `Self`.
  pub fn round_ties_even(self) -> Self { unimplemented!() }

  /// Use `std::simd::Simd::saturating_abs(self)` to obtain `Simd<i8, N>`.
  pub fn saturating_abs(self) -> Simd<i8, N> { unimplemented!() }

  /// Use `std::simd::Simd::saturating_add(self, second: Simd<i8, N>)` to obtain `Simd<i8, N>`.
  pub fn saturating_add(self, second: Simd<i8, N>) -> Simd<i8, N> { unimplemented!() }

  /// Use `std::simd::Simd::saturating_neg(self)` to obtain `Simd<i8, N>`.
  pub fn saturating_neg(self) -> Simd<i8, N> { unimplemented!() }

  /// Use `std::simd::Simd::saturating_sub(self, second: Simd<i8, N>)` to obtain `Simd<i8, N>`.
  pub fn saturating_sub(self, second: Simd<i8, N>) -> Simd<i8, N> { unimplemented!() }

  /// Writes the values in a SIMD vector to potentially discontiguous indices in slice. If an index is out-of-bounds, the write is suppressed without panicking. If two elements in the scattered vector would write to the same index only the last element is guaranteed to actually be written.
  pub fn scatter(self, slice: &mut [T], idxs: Simd<usize, N>) -> () { unimplemented!() }

  /// Writes pointers elementwise into a SIMD vector.
  pub fn scatter_ptr(self, dest: Simd<*mut T, N>) -> () { unimplemented!() }

  /// Writes values from a SIMD vector to multiple potentially discontiguous indices in slice. The mask enables all true indices and disables all false indices. If an enabled index is out-of-bounds, the write is suppressed without panicking. If two enabled elements in the scattered vector would write to the same index, only the last element is guaranteed to actually be written.
  pub fn scatter_select( self, slice: &mut [T], enable: Mask<isize, N>, idxs: Simd<usize, N>, ) -> () { unimplemented!() }

  /// Conditionally write pointers elementwise into a SIMD vector. The mask enables all true pointers and disables all false pointers. If a pointer is disabled, the write to its pointee is skipped.
  pub fn scatter_select_ptr( self, dest: Simd<*mut T, N>, enable: Mask<isize, N>, ) -> () { unimplemented!() }

  /// Writes values from a SIMD vector to multiple potentially discontiguous indices in slice. The mask enables all true indices and disables all false indices. If two enabled elements in the scattered vector would write to the same index, only the last element is guaranteed to actually be written.
  pub fn scatter_select_unchecked( self, slice: &mut [T], enable: Mask<isize, N>, idxs: Simd<usize, N>, ) -> () { unimplemented!() }

  /// Use `std::simd::Simd::select(self, true_values: Simd<T, N>, false_values: Simd<T, N>)` to obtain `Simd<T, N>`.
  pub fn select(self, true_values: Simd<T, N>, false_values: Simd<T, N>) -> Simd<T, N> { unimplemented!() }

  /// Shifts the vector elements to the left by OFFSET, filling in with padding from the right.
  pub fn shift_elements_left(self, padding: T) -> Simd<T, N> { unimplemented!() }

  /// Shifts the vector elements to the right by OFFSET, filling in with padding from the left.
  pub fn shift_elements_right(self, padding: T) -> Simd<T, N> { unimplemented!() }

  /// Use `std::simd::Simd::shl(self, rhs: Simd<i8, N>)` to obtain `<Simd<i8, N> as Shl>::Output`.
  pub fn shl(self, rhs: Simd<i8, N>) -> <Simd<i8, N> as Shl>::Output { unimplemented!() }

  /// Use `std::simd::Simd::shl_assign(&mut self, rhs: U)` to obtain `()`.
  pub fn shl_assign(&mut self, rhs: U) -> () { unimplemented!() }

  /// Use `std::simd::Simd::shr(self, rhs: Simd<i8, N>)` to obtain `<Simd<i8, N> as Shr>::Output`.
  pub fn shr(self, rhs: Simd<i8, N>) -> <Simd<i8, N> as Shr>::Output { unimplemented!() }

  /// Use `std::simd::Simd::shr_assign(&mut self, rhs: U)` to obtain `()`.
  pub fn shr_assign(&mut self, rhs: U) -> () { unimplemented!() }

  /// Use `std::simd::Simd::signum(self)` to obtain `Simd<f16, N>`.
  pub fn signum(self) -> Simd<f16, N> { unimplemented!() }

  /// Use `std::simd::Simd::simd_clamp(self, min: Simd<f16, N>, max: Simd<f16, N>)` to obtain `Simd<f16, N>`.
  pub fn simd_clamp(self, min: Simd<f16, N>, max: Simd<f16, N>) -> Simd<f16, N> { unimplemented!() }

  /// Use `std::simd::Simd::simd_eq(self, other: Simd<f16, N>)` to obtain `<Simd<f16, N> as SimdPartialEq>::Mask`.
  pub fn simd_eq(self, other: Simd<f16, N>) -> <Simd<f16, N> as SimdPartialEq>::Mask { unimplemented!() }

  /// Use `std::simd::Simd::simd_ge(self, other: Simd<u8, N>)` to obtain `<Simd<u8, N> as SimdPartialEq>::Mask`.
  pub fn simd_ge(self, other: Simd<u8, N>) -> <Simd<u8, N> as SimdPartialEq>::Mask { unimplemented!() }

  /// Use `std::simd::Simd::simd_gt(self, other: Simd<u8, N>)` to obtain `<Simd<u8, N> as SimdPartialEq>::Mask`.
  pub fn simd_gt(self, other: Simd<u8, N>) -> <Simd<u8, N> as SimdPartialEq>::Mask { unimplemented!() }

  /// Use `std::simd::Simd::simd_le(self, other: Simd<u8, N>)` to obtain `<Simd<u8, N> as SimdPartialEq>::Mask`.
  pub fn simd_le(self, other: Simd<u8, N>) -> <Simd<u8, N> as SimdPartialEq>::Mask { unimplemented!() }

  /// Use `std::simd::Simd::simd_lt(self, other: Simd<u8, N>)` to obtain `<Simd<u8, N> as SimdPartialEq>::Mask`.
  pub fn simd_lt(self, other: Simd<u8, N>) -> <Simd<u8, N> as SimdPartialEq>::Mask { unimplemented!() }

  /// Use `std::simd::Simd::simd_max(self, other: Simd<f16, N>)` to obtain `Simd<f16, N>`.
  pub fn simd_max(self, other: Simd<f16, N>) -> Simd<f16, N> { unimplemented!() }

  /// Use `std::simd::Simd::simd_min(self, other: Simd<f16, N>)` to obtain `Simd<f16, N>`.
  pub fn simd_min(self, other: Simd<f16, N>) -> Simd<f16, N> { unimplemented!() }

  /// Use `std::simd::Simd::simd_ne(self, other: Simd<f16, N>)` to obtain `<Simd<f16, N> as SimdPartialEq>::Mask`.
  pub fn simd_ne(self, other: Simd<f16, N>) -> <Simd<f16, N> as SimdPartialEq>::Mask { unimplemented!() }

  /// Use `std::simd::Simd::sin(self)` to obtain `Self`.
  pub fn sin(self) -> Self { unimplemented!() }

  /// Constructs a new SIMD vector with all elements set to the given value.
  pub fn splat(value: T) -> Simd<T, N> { unimplemented!() }

  /// Use `std::simd::Simd::sqrt(self)` to obtain `Self`.
  pub fn sqrt(self) -> Self { unimplemented!() }

  /// Conditionally write contiguous elements to slice. The enable mask controls which elements are written, as long as they’re in-bounds of the slice. If the element is disabled or out of bounds, no memory access to that location is made.
  pub fn store_select( self, slice: &mut [T], enable: Mask<<T as SimdElement>::Mask, N>, ) -> () { unimplemented!() }

  /// Conditionally write contiguous elements starting from ptr. The enable mask controls which elements are written. When disabled, the memory location corresponding to that element is not accessed.
  pub fn store_select_ptr( self, ptr: *mut T, enable: Mask<<T as SimdElement>::Mask, N>, ) -> () { unimplemented!() }

  /// Conditionally write contiguous elements to slice. The enable mask controls which elements are written.
  pub fn store_select_unchecked( self, slice: &mut [T], enable: Mask<<T as SimdElement>::Mask, N>, ) -> () { unimplemented!() }

  /// Use `std::simd::Simd::sub(self, rhs: Simd<i8, N>)` to obtain `<Simd<i8, N> as Sub>::Output`.
  pub fn sub(self, rhs: Simd<i8, N>) -> <Simd<i8, N> as Sub>::Output { unimplemented!() }

  /// Use `std::simd::Simd::sub_assign(&mut self, rhs: U)` to obtain `()`.
  pub fn sub_assign(&mut self, rhs: U) -> () { unimplemented!() }

  /// Use `std::simd::Simd::sum(iter: I)` to obtain `Simd<f32, N>where I: Iterator<Item = Simd<f32, N>>,`.
  pub fn sum(iter: I) -> Simd<f32, N>where I: Iterator<Item = Simd<f32, N>>, { unimplemented!() }

  /// Use `std::simd::Simd::swap_bytes(self)` to obtain `Simd<i8, N>`.
  pub fn swap_bytes(self) -> Simd<i8, N> { unimplemented!() }

  /// Swizzle a vector of bytes according to the index vector. Indices within range select the appropriate byte. Indices “out of bounds” instead select 0.
  pub fn swizzle_dyn(self, idxs: Simd<u8, N>) -> Simd<u8, N> { unimplemented!() }

  /// Converts a SIMD vector to an array.
  pub fn to_array(self) -> [T { unimplemented!() }

  /// Use `std::simd::Simd::to_be_bytes(self)` to obtain `<Simd<u8, 1> as ToBytes>::Bytes`.
  pub fn to_be_bytes(self) -> <Simd<u8, 1> as ToBytes>::Bytes { unimplemented!() }

  /// Use `std::simd::Simd::to_bits(self)` to obtain `Simd<u16, N>`.
  pub fn to_bits(self) -> Simd<u16, N> { unimplemented!() }

  /// Use `std::simd::Simd::to_degrees(self)` to obtain `Simd<f16, N>`.
  pub fn to_degrees(self) -> Simd<f16, N> { unimplemented!() }

  /// Use `std::simd::Simd::to_int_unchecked(self)` to obtain `<Simd<f16, N> as SimdFloat>::Cast<I>where I: SimdCast, <Simd<f16, N> as SimdFloat>::Scalar: FloatToInt<I>,`.
  pub fn to_int_unchecked(self) -> <Simd<f16, N> as SimdFloat>::Cast<I>where I: SimdCast, <Simd<f16, N> as SimdFloat>::Scalar: FloatToInt<I>, { unimplemented!() }

  /// Use `std::simd::Simd::to_le_bytes(self)` to obtain `<Simd<u8, 1> as ToBytes>::Bytes`.
  pub fn to_le_bytes(self) -> <Simd<u8, 1> as ToBytes>::Bytes { unimplemented!() }

  /// Use `std::simd::Simd::to_ne_bytes(self)` to obtain `<Simd<u8, 1> as ToBytes>::Bytes`.
  pub fn to_ne_bytes(self) -> <Simd<u8, 1> as ToBytes>::Bytes { unimplemented!() }

  /// Use `std::simd::Simd::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Use `std::simd::Simd::to_radians(self)` to obtain `Simd<f16, N>`.
  pub fn to_radians(self) -> Simd<f16, N> { unimplemented!() }

  /// Use `std::simd::Simd::trailing_ones(self)` to obtain `<Simd<i8, N> as SimdInt>::Unsigned`.
  pub fn trailing_ones(self) -> <Simd<i8, N> as SimdInt>::Unsigned { unimplemented!() }

  /// Use `std::simd::Simd::trailing_zeros(self)` to obtain `<Simd<i8, N> as SimdInt>::Unsigned`.
  pub fn trailing_zeros(self) -> <Simd<i8, N> as SimdInt>::Unsigned { unimplemented!() }

  /// Use `std::simd::Simd::trunc(self)` to obtain `Self`.
  pub fn trunc(self) -> Self { unimplemented!() }

  /// Use `std::simd::Simd::try_from(slice: &[T])` to obtain `Result<Simd<T, N>, TryFromSliceError>`.
  pub fn try_from(slice: &[T]) -> Result<Simd<T, N>, TryFromSliceError> { unimplemented!() }

  /// Use `std::simd::Simd::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::simd::Simd::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

  /// Use `std::simd::Simd::with_addr( self, addr: <Simd<*const T, N> as SimdConstPtr>::Usize, )` to obtain `Simd<*const T, N>`.
  pub fn with_addr( self, addr: <Simd<*const T, N> as SimdConstPtr>::Usize, ) -> Simd<*const T, N> { unimplemented!() }

  /// Use `std::simd::Simd::wrapping_add( self, count: <Simd<*const T, N> as SimdConstPtr>::Usize, )` to obtain `Simd<*const T, N>`.
  pub fn wrapping_add( self, count: <Simd<*const T, N> as SimdConstPtr>::Usize, ) -> Simd<*const T, N> { unimplemented!() }

  /// Use `std::simd::Simd::wrapping_neg(self)` to obtain `Simd<u8, N>`.
  pub fn wrapping_neg(self) -> Simd<u8, N> { unimplemented!() }

  /// Use `std::simd::Simd::wrapping_offset( self, count: <Simd<*const T, N> as SimdConstPtr>::Isize, )` to obtain `Simd<*const T, N>`.
  pub fn wrapping_offset( self, count: <Simd<*const T, N> as SimdConstPtr>::Isize, ) -> Simd<*const T, N> { unimplemented!() }

  /// Use `std::simd::Simd::wrapping_sub( self, count: <Simd<*const T, N> as SimdConstPtr>::Usize, )` to obtain `Simd<*const T, N>`.
  pub fn wrapping_sub( self, count: <Simd<*const T, N> as SimdConstPtr>::Usize, ) -> Simd<*const T, N> { unimplemented!() }

}
