/// Raw, unsafe pointers, *const T, and *mut T.
impl pointer {

  /// Adds an unsigned offset to a pointer.
  pub fn add(self, count: usize) -> *const Twhere T: Sized, { unimplemented!() }

  /// Gets the “address” portion of the pointer.
  pub fn addr(self) -> usize { unimplemented!() }

  /// Computes the offset that needs to be applied to the pointer in order to make it aligned to align.
  pub fn align_offset(self, align: usize) -> usizewhere T: Sized, { unimplemented!() }

  /// Gets a raw pointer to the underlying array.
  pub fn as_array(self) -> Option<*const [T { unimplemented!() }

  /// Returns None if the pointer is null, or else returns a unique reference to the value wrapped in Some. If the value may be uninitialized, as_uninit_mut must be used instead. If the value is known to be non-null, as_mut_unchecked can be used instead.
  pub fn as_mut(self) -> Option<&'a mut T> { unimplemented!() }

  /// Gets a raw, mutable pointer to the underlying array.
  pub fn as_mut_array(self) -> Option<*mut [T { unimplemented!() }

  /// Returns a raw pointer to the slice’s buffer.
  pub fn as_mut_ptr(self) -> *mut T { unimplemented!() }

  /// Returns a raw pointer to a mutable slice containing the entire array.
  pub fn as_mut_slice(self) -> *mut [T] { unimplemented!() }

  /// Returns a unique reference to the value behind the pointer. If the pointer may be null or the value may be uninitialized, as_uninit_mut must be used instead. If the pointer may be null, but the value is known to have been initialized, as_mut must be used instead.
  pub fn as_mut_unchecked(self) -> &'a mut T { unimplemented!() }

  /// Returns a raw pointer to the slice’s buffer.
  pub fn as_ptr(self) -> *const T { unimplemented!() }

  /// Returns None if the pointer is null, or else returns a shared reference to the value wrapped in Some. If the value may be uninitialized, as_uninit_ref must be used instead. If the value is known to be non-null, as_ref_unchecked can be used instead.
  pub fn as_ref(self) -> Option<&'a T> { unimplemented!() }

  /// Returns a shared reference to the value behind the pointer. If the pointer may be null or the value may be uninitialized, as_uninit_ref must be used instead. If the pointer may be null, but the value is known to have been initialized, as_ref must be used instead.
  pub fn as_ref_unchecked(self) -> &'a T { unimplemented!() }

  /// Returns a raw pointer to a slice containing the entire array.
  pub fn as_slice(self) -> *const [T] { unimplemented!() }

  /// Returns None if the pointer is null, or else returns a unique reference to the value wrapped in Some. In contrast to as_mut, this does not require that the value has to be initialized.
  pub fn as_uninit_mut(self) -> Option<&'a mut MaybeUninit<T>>where T: Sized, { unimplemented!() }

  /// Returns None if the pointer is null, or else returns a shared reference to the value wrapped in Some. In contrast to as_ref, this does not require that the value has to be initialized.
  pub fn as_uninit_ref(self) -> Option<&'a MaybeUninit<T>>where T: Sized, { unimplemented!() }

  /// Returns None if the pointer is null, or else returns a shared slice to the value wrapped in Some. In contrast to as_ref, this does not require that the value has to be initialized.
  pub fn as_uninit_slice(self) -> Option<&'a [MaybeUninit<T>]> { unimplemented!() }

  /// Returns None if the pointer is null, or else returns a unique slice to the value wrapped in Some. In contrast to as_mut, this does not require that the value has to be initialized.
  pub fn as_uninit_slice_mut( self, ) -> Option<&'a mut [MaybeUninit<T>]> { unimplemented!() }

  /// Use `pointer::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `pointer::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Adds an unsigned offset in bytes to a pointer.
  pub fn byte_add(self, count: usize) -> *const T { unimplemented!() }

  /// Adds a signed offset in bytes to a pointer.
  pub fn byte_offset(self, count: isize) -> *const T { unimplemented!() }

  /// Calculates the distance between two pointers within the same allocation. The returned value is in units of bytes.
  pub fn byte_offset_from(self, origin: *const U) -> isizewhere U: ?Sized, { unimplemented!() }

  /// Calculates the distance between two pointers within the same allocation, where it’s known that self is equal to or greater than origin. The returned value is in units of bytes.
  pub fn byte_offset_from_unsigned( self, origin: *const U, ) -> usizewhere U: ?Sized, { unimplemented!() }

  /// Subtracts an unsigned offset in bytes from a pointer.
  pub fn byte_sub(self, count: usize) -> *const T { unimplemented!() }

  /// Casts to a pointer of another type.
  pub fn cast(self) -> *const U { unimplemented!() }

  /// Casts from a pointer-to-T to a pointer-to-[T; N].
  pub fn cast_array(self) -> *const [T { unimplemented!() }

  /// Changes constness without changing the type.
  pub fn cast_const(self) -> *const T { unimplemented!() }

  /// Casts from a maybe-uninitialized type to its initialized version.
  pub fn cast_init(self) -> *const T { unimplemented!() }

  /// Changes constness without changing the type.
  pub fn cast_mut(self) -> *mut T { unimplemented!() }

  /// Forms a raw slice from a pointer and a length.
  pub fn cast_slice(self, len: usize) -> *const [T] { unimplemented!() }

  /// Casts from a type to its maybe-uninitialized version.
  pub fn cast_uninit(self) -> *const MaybeUninit<T> { unimplemented!() }

  /// Use `pointer::clamp(self, min: Self, max: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn clamp(self, min: Self, max: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `pointer::clamp_to(self, range: R)` to obtain `Selfwhere Self: Sized, R: ClampBounds<Self>,`.
  pub fn clamp_to(self, range: R) -> Selfwhere Self: Sized, R: ClampBounds<Self>, { unimplemented!() }

  /// Use `pointer::clone(&self)` to obtain `*const T`.
  pub fn clone(&self) -> *const T { unimplemented!() }

  /// Use `pointer::clone_from(&mut self, source: &Self)` to obtain `()`.
  pub fn clone_from(&mut self, source: &Self) -> () { unimplemented!() }

  /// Use `pointer::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `pointer::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Use `pointer::cmp(&self, other: &*const T)` to obtain `Ordering`.
  pub fn cmp(&self, other: &*const T) -> Ordering { unimplemented!() }

  /// Copies count * size_of::<T>() bytes from src to self. The source and destination may overlap.
  pub fn copy_from(self, src: *const T, count: usize) -> () { unimplemented!() }

  /// Copies count * size_of::<T>() bytes from src to self. The source and destination may not overlap.
  pub fn copy_from_nonoverlapping(self, src: *const T, count: usize) -> () { unimplemented!() }

  /// Copies count * size_of::<T>() bytes from self to dest. The source and destination may overlap.
  pub fn copy_to(self, dest: *mut T, count: usize) -> () { unimplemented!() }

  /// Copies count * size_of::<T>() bytes from self to dest. The source and destination may not overlap.
  pub fn copy_to_nonoverlapping(self, dest: *mut T, count: usize) -> () { unimplemented!() }

  /// Returns the default value of null().
  pub fn default() -> *const T { unimplemented!() }

  /// Executes the destructor (if any) of the pointed-to value.
  pub fn drop_in_place(self) -> () { unimplemented!() }

  /// Use `pointer::eq(&self, other: &*const T)` to obtain `bool`.
  pub fn eq(&self, other: &*const T) -> bool { unimplemented!() }

  /// Exposes the “provenance” part of the pointer for future use in with_exposed_provenance and returns the “address” portion.
  pub fn expose_provenance(self) -> usize { unimplemented!() }

  /// Use `pointer::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Converts a *mut T into an AtomicPtr<T>.
  pub fn from(p: *mut T) -> Atomic<*mut T> { unimplemented!() }

  /// Use `pointer::ge(&self, other: &*const T)` to obtain `bool`.
  pub fn ge(&self, other: &*const T) -> bool { unimplemented!() }

  /// Returns a raw pointer to an element or subslice, without doing bounds checking.
  pub fn get_unchecked( self, index: I, ) -> *const <I as SliceIndex<[T]>>::Outputwhere I: SliceIndex<[T]>, { unimplemented!() }

  /// Returns a raw pointer to an element or subslice, without doing bounds checking.
  pub fn get_unchecked_mut( self, index: I, ) -> *mut <I as SliceIndex<[T]>>::Outputwhere I: SliceIndex<[T]>, { unimplemented!() }

  /// Use `pointer::gt(&self, other: &*const T)` to obtain `bool`.
  pub fn gt(&self, other: &*const T) -> bool { unimplemented!() }

  /// Returns whether two pointers are guaranteed to be equal.
  pub fn guaranteed_eq(self, other: *const T) -> Option<bool>where T: Sized, { unimplemented!() }

  /// Returns whether two pointers are guaranteed to be inequal.
  pub fn guaranteed_ne(self, other: *const T) -> Option<bool>where T: Sized, { unimplemented!() }

  /// Use `pointer::hash(&self, state: &mut H)` to obtain `()`.
  pub fn hash(&self, state: &mut H) -> () { unimplemented!() }

  /// Use `pointer::hash_slice(data: &[Self], state: &mut H)` to obtain `()`.
  pub fn hash_slice(data: &[Self], state: &mut H) -> () { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Returns whether the pointer is properly aligned for T.
  pub fn is_aligned(self) -> boolwhere T: Sized, { unimplemented!() }

  /// Returns whether the pointer is aligned to align.
  pub fn is_aligned_to(self, align: usize) -> bool { unimplemented!() }

  /// Returns true if the raw slice has a length of 0.
  pub fn is_empty(self) -> bool { unimplemented!() }

  /// Returns true if the pointer is null.
  pub fn is_null(self) -> bool { unimplemented!() }

  /// Use `pointer::le(&self, other: &*const T)` to obtain `bool`.
  pub fn le(&self, other: &*const T) -> bool { unimplemented!() }

  /// Returns the length of a raw slice.
  pub fn len(self) -> usize { unimplemented!() }

  /// Use `pointer::lt(&self, other: &*const T)` to obtain `bool`.
  pub fn lt(&self, other: &*const T) -> bool { unimplemented!() }

  /// Creates a new pointer by mapping self’s address to a new one, preserving the provenance of self.
  pub fn map_addr(self, f: impl FnOnce(usize) -> usize) -> *const T { unimplemented!() }

  /// Masks out bits of the pointer according to a mask.
  pub fn mask(self, mask: usize) -> *const T { unimplemented!() }

  /// Use `pointer::max(self, other: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn max(self, other: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `pointer::min(self, other: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn min(self, other: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `pointer::ne(&self, other: &Rhs)` to obtain `bool`.
  pub fn ne(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Adds a signed offset to a pointer.
  pub fn offset(self, count: isize) -> *const Twhere T: Sized, { unimplemented!() }

  /// Calculates the distance between two pointers within the same allocation. The returned value is in units of T: the distance in bytes divided by size_of::<T>().
  pub fn offset_from(self, origin: *const T) -> isizewhere T: Sized, { unimplemented!() }

  /// Calculates the distance between two pointers within the same allocation, where it’s known that self is equal to or greater than origin. The returned value is in units of T: the distance in bytes is divided by size_of::<T>().
  pub fn offset_from_unsigned(self, origin: *const T) -> usizewhere T: Sized, { unimplemented!() }

  /// Use `pointer::partial_cmp(&self, other: &*const T)` to obtain `Option<Ordering>`.
  pub fn partial_cmp(&self, other: &*const T) -> Option<Ordering> { unimplemented!() }

  /// Reads the value from self without moving it. This leaves the memory in self unchanged.
  pub fn read(self) -> Twhere T: Sized, { unimplemented!() }

  /// Reads the value from self without moving it. This leaves the memory in self unchanged.
  pub fn read_unaligned(self) -> Twhere T: Sized, { unimplemented!() }

  /// Performs a volatile read of the value from self without moving it. This leaves the memory in self unchanged.
  pub fn read_volatile(self) -> Twhere T: Sized, { unimplemented!() }

  /// Replaces the value at self with src, returning the old value, without dropping either.
  pub fn replace(self, src: T) -> Twhere T: Sized, { unimplemented!() }

  /// Divides one mutable raw slice into two at an index.
  pub fn split_at_mut(self, mid: usize) -> (*mut [T], *mut [T]) { unimplemented!() }

  /// Divides one mutable raw slice into two at an index, without doing bounds checking.
  pub fn split_at_mut_unchecked(self, mid: usize) -> (*mut [T], *mut [T]) { unimplemented!() }

  /// Subtracts an unsigned offset from a pointer.
  pub fn sub(self, count: usize) -> *const Twhere T: Sized, { unimplemented!() }

  /// Swaps the values at two mutable locations of the same type, without deinitializing either. They may overlap, unlike mem::swap which is otherwise equivalent.
  pub fn swap(self, with: *mut T) -> () { unimplemented!() }

  /// Use `pointer::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Decompose a (possibly wide) pointer into its data pointer and metadata components.
  pub fn to_raw_parts(self) -> (*const (), <T as Pointee>::Metadata) { unimplemented!() }

  /// Try to cast to a pointer of another type by checking alignment.
  pub fn try_cast_aligned(self) -> Option<*const U> { unimplemented!() }

  /// Use `pointer::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `pointer::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `pointer::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

  /// Creates a new pointer with the given address and the provenance of self.
  pub fn with_addr(self, addr: usize) -> *const T { unimplemented!() }

  /// Uses the address value in a new pointer of another type.
  pub fn with_metadata_of(self, meta: *const U) -> *const Uwhere U: ?Sized, { unimplemented!() }

  /// Adds an unsigned offset to a pointer using wrapping arithmetic.
  pub fn wrapping_add(self, count: usize) -> *const Twhere T: Sized, { unimplemented!() }

  /// Adds an unsigned offset in bytes to a pointer using wrapping arithmetic.
  pub fn wrapping_byte_add(self, count: usize) -> *const T { unimplemented!() }

  /// Adds a signed offset in bytes to a pointer using wrapping arithmetic.
  pub fn wrapping_byte_offset(self, count: isize) -> *const T { unimplemented!() }

  /// Subtracts an unsigned offset in bytes from a pointer using wrapping arithmetic.
  pub fn wrapping_byte_sub(self, count: usize) -> *const T { unimplemented!() }

  /// Adds a signed offset to a pointer using wrapping arithmetic.
  pub fn wrapping_offset(self, count: isize) -> *const Twhere T: Sized, { unimplemented!() }

  /// Subtracts an unsigned offset from a pointer using wrapping arithmetic.
  pub fn wrapping_sub(self, count: usize) -> *const Twhere T: Sized, { unimplemented!() }

  /// Overwrites a memory location with the given value without reading or dropping the old value.
  pub fn write(self, val: T) -> () { unimplemented!() }

  /// Invokes memset on the specified pointer, setting count * size_of::<T>() bytes of memory starting at self to val.
  pub fn write_bytes(self, val: u8, count: usize) -> () { unimplemented!() }

  /// Overwrites a memory location with the given value without reading or dropping the old value.
  pub fn write_unaligned(self, val: T) -> () { unimplemented!() }

  /// Performs a volatile write of a memory location with the given value without reading or dropping the old value.
  pub fn write_volatile(self, val: T) -> () { unimplemented!() }

}
