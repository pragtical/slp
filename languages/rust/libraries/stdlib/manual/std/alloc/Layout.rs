use std::alloc::Layout;

/// Layout of a block of memory.
impl Layout {

  /// Creates a layout describing the record that can hold a value of the same layout as self, but that also is aligned to alignment alignment.
  pub fn adjust_alignment_to( &self, alignment: Alignment, ) -> Result<Layout, LayoutError> { unimplemented!() }

  /// The minimum byte alignment for a memory block of this layout.
  pub fn align(&self) -> usize { unimplemented!() }

  /// Creates a layout describing the record that can hold a value of the same layout as self, but that also is aligned to alignment align (measured in bytes).
  pub fn align_to(&self, align: usize) -> Result<Layout, LayoutError> { unimplemented!() }

  /// The minimum byte alignment for a memory block of this layout.
  pub fn alignment(&self) -> Alignment { unimplemented!() }

  /// Creates a layout describing the record for a [T; n].
  pub fn array(n: usize) -> Result<Layout, LayoutError> { unimplemented!() }

  /// Use `std::alloc::Layout::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::alloc::Layout::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::alloc::Layout::clone(&self)` to obtain `Layout`.
  pub fn clone(&self) -> Layout { unimplemented!() }

  /// Use `std::alloc::Layout::clone_from(&mut self, source: &Self)` to obtain `()`.
  pub fn clone_from(&mut self, source: &Self) -> () { unimplemented!() }

  /// Use `std::alloc::Layout::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `std::alloc::Layout::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Creates a NonNull that is dangling, but well-aligned for this Layout.
  pub fn dangling_ptr(&self) -> NonNull<u8> { unimplemented!() }

  /// Use `std::alloc::Layout::eq(&self, other: &Layout)` to obtain `bool`.
  pub fn eq(&self, other: &Layout) -> bool { unimplemented!() }

  /// Creates a layout describing the record for self followed by next, including any necessary padding to ensure that next will be properly aligned, but no trailing padding.
  pub fn extend(&self, next: Layout) -> Result<(Layout, usize), LayoutError> { unimplemented!() }

  /// Creates a layout describing the record for self followed by next with no additional padding between the two. Since no padding is inserted, the alignment of next is irrelevant, and is not incorporated at all into the resulting layout.
  pub fn extend_packed(&self, next: Layout) -> Result<Layout, LayoutError> { unimplemented!() }

  /// Use `std::alloc::Layout::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Produces layout describing a record that could be used to allocate backing structure for T (which could be a trait or other unsized type like a slice).
  pub fn for_value(t: &T) -> Layoutwhere T: ?Sized, { unimplemented!() }

  /// Produces layout describing a record that could be used to allocate backing structure for T (which could be a trait or other unsized type like a slice).
  pub fn for_value_raw(val: *const T) -> Layoutwhere T: ?Sized, { unimplemented!() }

  /// Returns the argument unchanged.
  pub fn from(t: T) -> T { unimplemented!() }

  /// Constructs a Layout from a given size and align, or returns LayoutError if any of the following conditions are not met:
  pub fn from_size_align( size: usize, align: usize, ) -> Result<Layout, LayoutError> { unimplemented!() }

  /// Creates a layout, bypassing all checks.
  pub fn from_size_align_unchecked( size: usize, align: usize, ) -> Layout { unimplemented!() }

  /// Constructs a Layout from a given size and alignment, or returns LayoutError if any of the following conditions are not met:
  pub fn from_size_alignment( size: usize, alignment: Alignment, ) -> Result<Layout, LayoutError> { unimplemented!() }

  /// Creates a layout, bypassing all checks.
  pub fn from_size_alignment_unchecked( size: usize, alignment: Alignment, ) -> Layout { unimplemented!() }

  /// Use `std::alloc::Layout::hash(&self, state: &mut __H)` to obtain `()`.
  pub fn hash(&self, state: &mut __H) -> () { unimplemented!() }

  /// Use `std::alloc::Layout::hash_slice(data: &[Self], state: &mut H)` to obtain `()`.
  pub fn hash_slice(data: &[Self], state: &mut H) -> () { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Use `std::alloc::Layout::ne(&self, other: &Rhs)` to obtain `bool`.
  pub fn ne(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Constructs a Layout suitable for holding a value of type T.
  pub fn new() -> Layout { unimplemented!() }

  /// Creates a layout by rounding the size of this layout up to a multiple of the layout’s alignment.
  pub fn pad_to_align(&self) -> Layout { unimplemented!() }

  /// Returns the amount of padding we must insert after self to ensure that the following address will satisfy alignment.
  pub fn padding_needed_for(&self, alignment: Alignment) -> usize { unimplemented!() }

  /// Creates a layout describing the record for n instances of self, with a suitable amount of padding between each to ensure that each instance is given its requested size and alignment. On success, returns (k, offs) where k is the layout of the array and offs is the distance between the start of each element in the array.
  pub fn repeat(&self, n: usize) -> Result<(Layout, usize), LayoutError> { unimplemented!() }

  /// Creates a layout describing the record for n instances of self, with no padding between each instance.
  pub fn repeat_packed(&self, n: usize) -> Result<Layout, LayoutError> { unimplemented!() }

  /// The minimum size in bytes for a memory block of this layout.
  pub fn size(&self) -> usize { unimplemented!() }

  /// Use `std::alloc::Layout::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Use `std::alloc::Layout::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::alloc::Layout::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::alloc::Layout::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
