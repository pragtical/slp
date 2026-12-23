use std::ptr::NonNull;

/// *mut T but non-zero and covariant.
impl NonNull {

  /// Adds an unsigned offset to a pointer.
  pub fn add(self, count: usize) -> NonNull<T>where T: Sized, { unimplemented!() }

  /// Gets the “address” portion of the pointer.
  pub fn addr(self) -> NonZero<usize> { unimplemented!() }

  /// Computes the offset that needs to be applied to the pointer in order to make it aligned to align.
  pub fn align_offset(self, align: usize) -> usizewhere T: Sized, { unimplemented!() }

  /// Returns a unique reference to the value. If the value may be uninitialized, as_uninit_mut must be used instead.
  pub fn as_mut(&mut self) -> &'a mut T { unimplemented!() }

  /// Returns a raw pointer to the slice’s buffer.
  pub fn as_mut_ptr(self) -> *mut T { unimplemented!() }

  /// Returns a non-null pointer to the slice’s buffer.
  pub fn as_non_null_ptr(self) -> NonNull<T> { unimplemented!() }

  /// Acquires the underlying *mut pointer.
  pub fn as_ptr(self) -> *mut T { unimplemented!() }

  /// Returns a shared reference to the value. If the value may be uninitialized, as_uninit_ref must be used instead.
  pub fn as_ref(&self) -> &'a T { unimplemented!() }

  /// Returns a unique references to the value. In contrast to as_mut, this does not require that the value has to be initialized.
  pub fn as_uninit_mut(self) -> &'a mut MaybeUninit<T> { unimplemented!() }

  /// Returns a shared references to the value. In contrast to as_ref, this does not require that the value has to be initialized.
  pub fn as_uninit_ref(self) -> &'a MaybeUninit<T> { unimplemented!() }

  /// Returns a shared reference to a slice of possibly uninitialized values. In contrast to as_ref, this does not require that the value has to be initialized.
  pub fn as_uninit_slice(self) -> &'a [MaybeUninit<T>] { unimplemented!() }

  /// Returns a unique reference to a slice of possibly uninitialized values. In contrast to as_mut, this does not require that the value has to be initialized.
  pub fn as_uninit_slice_mut(self) -> &'a mut [MaybeUninit<T>] { unimplemented!() }

  /// Use `std::ptr::NonNull::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::ptr::NonNull::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Calculates the offset from a pointer in bytes (convenience for .byte_offset(count as isize)).
  pub fn byte_add(self, count: usize) -> NonNull<T> { unimplemented!() }

  /// Calculates the offset from a pointer in bytes.
  pub fn byte_offset(self, count: isize) -> NonNull<T> { unimplemented!() }

  /// Calculates the distance between two pointers within the same allocation. The returned value is in units of bytes.
  pub fn byte_offset_from(self, origin: NonNull<U>) -> isizewhere U: ?Sized, { unimplemented!() }

  /// Calculates the distance between two pointers within the same allocation, where it’s known that self is equal to or greater than origin. The returned value is in units of bytes.
  pub fn byte_offset_from_unsigned( self, origin: NonNull<U>, ) -> usizewhere U: ?Sized, { unimplemented!() }

  /// Calculates the offset from a pointer in bytes (convenience for .byte_offset((count as isize).wrapping_neg())).
  pub fn byte_sub(self, count: usize) -> NonNull<T> { unimplemented!() }

  /// Casts to a pointer of another type.
  pub fn cast(self) -> NonNull<U> { unimplemented!() }

  /// Casts from a pointer-to-T to a pointer-to-[T; N].
  pub fn cast_array(self) -> NonNull<[T { unimplemented!() }

  /// Casts from a maybe-uninitialized type to its initialized version.
  pub fn cast_init(self) -> NonNull<T> { unimplemented!() }

  /// Creates a non-null raw slice from a thin pointer and a length.
  pub fn cast_slice(self, len: usize) -> NonNull<[T]> { unimplemented!() }

  /// Casts from a type to its maybe-uninitialized version.
  pub fn cast_uninit(self) -> NonNull<MaybeUninit<T>> { unimplemented!() }

  /// Use `std::ptr::NonNull::clamp(self, min: Self, max: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn clamp(self, min: Self, max: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::ptr::NonNull::clamp_to(self, range: R)` to obtain `Selfwhere Self: Sized, R: ClampBounds<Self>,`.
  pub fn clamp_to(self, range: R) -> Selfwhere Self: Sized, R: ClampBounds<Self>, { unimplemented!() }

  /// Use `std::ptr::NonNull::clone(&self)` to obtain `NonNull<T>`.
  pub fn clone(&self) -> NonNull<T> { unimplemented!() }

  /// Use `std::ptr::NonNull::clone_from(&mut self, source: &Self)` to obtain `()`.
  pub fn clone_from(&mut self, source: &Self) -> () { unimplemented!() }

  /// Use `std::ptr::NonNull::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `std::ptr::NonNull::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Use `std::ptr::NonNull::cmp(&self, other: &NonNull<T>)` to obtain `Ordering`.
  pub fn cmp(&self, other: &NonNull<T>) -> Ordering { unimplemented!() }

  /// Copies count * size_of::<T>() bytes from src to self. The source and destination may overlap.
  pub fn copy_from(self, src: NonNull<T>, count: usize) -> () { unimplemented!() }

  /// Copies count * size_of::<T>() bytes from src to self. The source and destination may not overlap.
  pub fn copy_from_nonoverlapping( self, src: NonNull<T>, count: usize, ) -> () { unimplemented!() }

  /// Copies count * size_of::<T>() bytes from self to dest. The source and destination may overlap.
  pub fn copy_to(self, dest: NonNull<T>, count: usize) -> () { unimplemented!() }

  /// Copies count * size_of::<T>() bytes from self to dest. The source and destination may not overlap.
  pub fn copy_to_nonoverlapping(self, dest: NonNull<T>, count: usize) -> () { unimplemented!() }

  /// Creates a new NonNull that is dangling, but well-aligned.
  pub fn dangling() -> NonNull<T> { unimplemented!() }

  /// Executes the destructor (if any) of the pointed-to value.
  pub fn drop_in_place(self) -> () { unimplemented!() }

  /// Use `std::ptr::NonNull::eq(&self, other: &NonNull<T>)` to obtain `bool`.
  pub fn eq(&self, other: &NonNull<T>) -> bool { unimplemented!() }

  /// Exposes the “provenance” part of the pointer for future use in with_exposed_provenance and returns the “address” portion.
  pub fn expose_provenance(self) -> NonZero<usize> { unimplemented!() }

  /// Use `std::ptr::NonNull::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Converts a &T to a NonNull<T>.
  pub fn from(r: &T) -> NonNull<T> { unimplemented!() }

  /// Converts a mutable reference to a NonNull pointer.
  pub fn from_mut(r: &mut T) -> NonNull<T> { unimplemented!() }

  /// Performs the same functionality as std::ptr::from_raw_parts, except that a NonNull pointer is returned, as opposed to a raw *const pointer.
  pub fn from_raw_parts( data_pointer: NonNull<impl Thin>, metadata: <T as Pointee>::Metadata, ) -> NonNull<T> { unimplemented!() }

  /// Converts a reference to a NonNull pointer.
  pub fn from_ref(r: &T) -> NonNull<T> { unimplemented!() }

  /// Use `std::ptr::NonNull::ge(&self, other: &Rhs)` to obtain `bool`.
  pub fn ge(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Returns a raw pointer to an element or subslice, without doing bounds checking.
  pub fn get_unchecked_mut( self, index: I, ) -> NonNull<<I as SliceIndex<[T]>>::Output>where I: SliceIndex<[T]>, { unimplemented!() }

  /// Use `std::ptr::NonNull::gt(&self, other: &Rhs)` to obtain `bool`.
  pub fn gt(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::ptr::NonNull::hash(&self, state: &mut H)` to obtain `()`.
  pub fn hash(&self, state: &mut H) -> () { unimplemented!() }

  /// Use `std::ptr::NonNull::hash_slice(data: &[Self], state: &mut H)` to obtain `()`.
  pub fn hash_slice(data: &[Self], state: &mut H) -> () { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Returns whether the pointer is properly aligned for T.
  pub fn is_aligned(self) -> boolwhere T: Sized, { unimplemented!() }

  /// Returns whether the pointer is aligned to align.
  pub fn is_aligned_to(self, align: usize) -> bool { unimplemented!() }

  /// Returns true if the non-null raw slice has a length of 0.
  pub fn is_empty(self) -> bool { unimplemented!() }

  /// Use `std::ptr::NonNull::le(&self, other: &Rhs)` to obtain `bool`.
  pub fn le(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Returns the length of a non-null raw slice.
  pub fn len(self) -> usize { unimplemented!() }

  /// Use `std::ptr::NonNull::lt(&self, other: &Rhs)` to obtain `bool`.
  pub fn lt(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Creates a new pointer by mapping self’s address to a new one, preserving the provenance of self.
  pub fn map_addr( self, f: impl FnOnce(NonZero<usize>) -> NonZero<usize>, ) -> NonNull<T> { unimplemented!() }

  /// Use `std::ptr::NonNull::max(self, other: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn max(self, other: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::ptr::NonNull::min(self, other: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn min(self, other: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::ptr::NonNull::ne(&self, other: &Rhs)` to obtain `bool`.
  pub fn ne(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Creates a new NonNull if ptr is non-null.
  pub fn new(ptr: *mut T) -> Option<NonNull<T>> { unimplemented!() }

  /// Creates a new NonNull.
  pub fn new_unchecked(ptr: *mut T) -> NonNull<T> { unimplemented!() }

  /// Adds a signed offset to a pointer.
  pub fn offset(self, count: isize) -> NonNull<T>where T: Sized, { unimplemented!() }

  /// Calculates the distance between two pointers within the same allocation. The returned value is in units of T: the distance in bytes divided by size_of::<T>().
  pub fn offset_from(self, origin: NonNull<T>) -> isizewhere T: Sized, { unimplemented!() }

  /// Calculates the distance between two pointers within the same allocation, where it’s known that self is equal to or greater than origin. The returned value is in units of T: the distance in bytes is divided by size_of::<T>().
  pub fn offset_from_unsigned(self, subtracted: NonNull<T>) -> usizewhere T: Sized, { unimplemented!() }

  /// Use `std::ptr::NonNull::partial_cmp(&self, other: &NonNull<T>)` to obtain `Option<Ordering>`.
  pub fn partial_cmp(&self, other: &NonNull<T>) -> Option<Ordering> { unimplemented!() }

  /// Reads the value from self without moving it. This leaves the memory in self unchanged.
  pub fn read(self) -> Twhere T: Sized, { unimplemented!() }

  /// Reads the value from self without moving it. This leaves the memory in self unchanged.
  pub fn read_unaligned(self) -> Twhere T: Sized, { unimplemented!() }

  /// Performs a volatile read of the value from self without moving it. This leaves the memory in self unchanged.
  pub fn read_volatile(self) -> Twhere T: Sized, { unimplemented!() }

  /// Replaces the value at self with src, returning the old value, without dropping either.
  pub fn replace(self, src: T) -> Twhere T: Sized, { unimplemented!() }

  /// Creates a non-null raw slice from a thin pointer and a length.
  pub fn slice_from_raw_parts(data: NonNull<T>, len: usize) -> NonNull<[T]> { unimplemented!() }

  /// Subtracts an unsigned offset from a pointer.
  pub fn sub(self, count: usize) -> NonNull<T>where T: Sized, { unimplemented!() }

  /// Swaps the values at two mutable locations of the same type, without deinitializing either. They may overlap, unlike mem::swap which is otherwise equivalent.
  pub fn swap(self, with: NonNull<T>) -> () { unimplemented!() }

  /// Use `std::ptr::NonNull::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Decompose a (possibly wide) pointer into its data pointer and metadata components.
  pub fn to_raw_parts(self) -> (NonNull<()>, <T as Pointee>::Metadata) { unimplemented!() }

  /// Try to cast to a pointer of another type by checking alignment.
  pub fn try_cast_aligned(self) -> Option<NonNull<U>> { unimplemented!() }

  /// Use `std::ptr::NonNull::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::ptr::NonNull::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::ptr::NonNull::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

  /// Creates a new pointer with the given address and the provenance of self.
  pub fn with_addr(self, addr: NonZero<usize>) -> NonNull<T> { unimplemented!() }

  /// Converts an address back to a mutable pointer, picking up some previously ‘exposed’ provenance.
  pub fn with_exposed_provenance(addr: NonZero<usize>) -> NonNull<T> { unimplemented!() }

  /// Creates a pointer with the given address and no provenance.
  pub fn without_provenance(addr: NonZero<usize>) -> NonNull<T> { unimplemented!() }

  /// Overwrites a memory location with the given value without reading or dropping the old value.
  pub fn write(self, val: T) -> () { unimplemented!() }

  /// Invokes memset on the specified pointer, setting count * size_of::<T>() bytes of memory starting at self to val.
  pub fn write_bytes(self, val: u8, count: usize) -> () { unimplemented!() }

  /// Overwrites a memory location with the given value without reading or dropping the old value.
  pub fn write_unaligned(self, val: T) -> () { unimplemented!() }

  /// Performs a volatile write of a memory location with the given value without reading or dropping the old value.
  pub fn write_volatile(self, val: T) -> () { unimplemented!() }

}
