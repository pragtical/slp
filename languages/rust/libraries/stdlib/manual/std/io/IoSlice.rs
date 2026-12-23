use std::io::IoSlice;

/// A buffer type used with Write::write_vectored.
impl IoSlice {

  /// Advance the internal cursor of the slice.
  pub fn advance(&mut self, n: usize) -> () { unimplemented!() }

  /// Advance a slice of slices.
  pub fn advance_slices(bufs: &mut &mut [IoSlice<'a>], n: usize) -> () { unimplemented!() }

  /// Transmutes the slice to a slice of another type, ensuring alignment of the types is maintained.
  pub fn align_to(&self) -> (&[T], &[U], &[T]) { unimplemented!() }

  /// Returns an iterator over overlapping windows of N elements of a slice, starting at the beginning of the slice.
  pub fn array_windows(&self) -> ArrayWindows<'_, T, N> ⓘ { unimplemented!() }

  /// Gets a reference to the underlying array.
  pub fn as_array(&self) -> Option<&[T { unimplemented!() }

  /// If this slice is_ascii, returns it as a slice of ASCII characters, otherwise returns None.
  pub fn as_ascii(&self) -> Option<&[AsciiChar]> { unimplemented!() }

  /// Converts this slice of bytes into a slice of ASCII characters, without checking whether they’re valid.
  pub fn as_ascii_unchecked(&self) -> &[AsciiChar] { unimplemented!() }

  /// Splits the slice into a slice of N-element arrays, starting at the beginning of the slice, and a remainder slice with length strictly less than N.
  pub fn as_chunks(&self) -> (&[[T { unimplemented!() }

  /// Splits the slice into a slice of N-element arrays, assuming that there’s no remainder.
  pub fn as_chunks_unchecked(&self) -> &[[T { unimplemented!() }

  /// Returns a raw pointer to the slice’s buffer.
  pub fn as_ptr(&self) -> *const T { unimplemented!() }

  /// Returns the two raw pointers spanning the slice.
  pub fn as_ptr_range(&self) -> Range<*const T> ⓘ { unimplemented!() }

  /// Splits the slice into a slice of N-element arrays, starting at the end of the slice, and a remainder slice with length strictly less than N.
  pub fn as_rchunks(&self) -> (&[T], &[[T { unimplemented!() }

  /// Splits a slice into a prefix, a middle of aligned SIMD types, and a suffix.
  pub fn as_simd(&self) -> (&[T], &[Simd<T, LANES>], &[T])where Simd<T, LANES>: AsRef<[T { unimplemented!() }

  /// Get the underlying bytes as a slice with the original lifetime.
  pub fn as_slice(self) -> &'a [u8] ⓘ { unimplemented!() }

  /// Binary searches this slice for a given element. If the slice is not sorted, the returned result is unspecified and meaningless.
  pub fn binary_search(&self, x: &T) -> Result<usize, usize>where T: Ord, { unimplemented!() }

  /// Binary searches this slice with a comparator function.
  pub fn binary_search_by(&'a self, f: F) -> Result<usize, usize>where F: FnMut(&'a T) -> Ordering, { unimplemented!() }

  /// Binary searches this slice with a key extraction function.
  pub fn binary_search_by_key( &'a self, b: &B, f: F, ) -> Result<usize, usize>where F: FnMut(&'a T) -> B, B: Ord, { unimplemented!() }

  /// Use `std::io::IoSlice::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::io::IoSlice::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Returns an iterator over the slice producing non-overlapping runs of elements using the predicate to separate them.
  pub fn chunk_by(&self, pred: F) -> ChunkBy<'_, T, F> ⓘwhere F: FnMut(&T, &T) -> bool, { unimplemented!() }

  /// Returns an iterator over chunk_size elements of the slice at a time, starting at the beginning of the slice.
  pub fn chunks(&self, chunk_size: usize) -> Chunks<'_, T> ⓘ { unimplemented!() }

  /// Returns an iterator over chunk_size elements of the slice at a time, starting at the beginning of the slice.
  pub fn chunks_exact(&self, chunk_size: usize) -> ChunksExact<'_, T> ⓘ { unimplemented!() }

  /// Use `std::io::IoSlice::clone(&self)` to obtain `IoSlice<'a>`.
  pub fn clone(&self) -> IoSlice<'a> { unimplemented!() }

  /// Use `std::io::IoSlice::clone_from(&mut self, source: &Self)` to obtain `()`.
  pub fn clone_from(&mut self, source: &Self) -> () { unimplemented!() }

  /// Use `std::io::IoSlice::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `std::io::IoSlice::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Flattens a slice of T into a single value Self::Output.
  pub fn concat(&self) -> <[T] as Concat<Item>>::Output ⓘwhere [T]: Concat<Item>, Item: ?Sized, { unimplemented!() }

  /// Flattens a slice of T into a single value Self::Output, placing a given separator between each.
  pub fn connect( &self, sep: Separator, ) -> <[T] as Join<Separator>>::Output ⓘwhere [T]: Join<Separator>, { unimplemented!() }

  /// Returns true if the slice contains an element with the given value.
  pub fn contains(&self, x: &T) -> boolwhere T: PartialEq, { unimplemented!() }

  /// Use `std::io::IoSlice::deref(&self)` to obtain `&[u8] ⓘ`.
  pub fn deref(&self) -> &[u8] ⓘ { unimplemented!() }

  /// Returns the index that an element reference points to.
  pub fn element_offset(&self, element: &T) -> Option<usize> { unimplemented!() }

  /// Returns true if needle is a suffix of the slice or equal to the slice.
  pub fn ends_with(&self, needle: &[T]) -> boolwhere T: PartialEq, { unimplemented!() }

  /// Checks that two slices are an ASCII case-insensitive match.
  pub fn eq_ignore_ascii_case(&self, other: &[u8]) -> bool { unimplemented!() }

  /// Returns an iterator that produces an escaped version of this slice, treating it as an ASCII string.
  pub fn escape_ascii(&self) -> EscapeAscii<'_> ⓘ { unimplemented!() }

  /// Returns the first element of the slice, or None if it is empty.
  pub fn first(&self) -> Option<&T> { unimplemented!() }

  /// Returns an array reference to the first N items in the slice.
  pub fn first_chunk(&self) -> Option<&[T { unimplemented!() }

  /// Use `std::io::IoSlice::fmt(&self, fmt: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, fmt: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Returns the argument unchanged.
  pub fn from(t: T) -> T { unimplemented!() }

  /// Returns a reference to an element or subslice depending on the type of index.
  pub fn get(&self, index: I) -> Option<&<I as SliceIndex<[T]>>::Output>where I: SliceIndex<[T]>, { unimplemented!() }

  /// Returns a reference to an element or subslice, without doing bounds checking.
  pub fn get_unchecked( &self, index: I, ) -> &<I as SliceIndex<[T]>>::Outputwhere I: SliceIndex<[T]>, { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Checks if all bytes in this slice are within the ASCII range.
  pub fn is_ascii(&self) -> bool { unimplemented!() }

  /// Returns true if the slice has a length of 0.
  pub fn is_empty(&self) -> bool { unimplemented!() }

  /// Checks if the elements of this slice are sorted.
  pub fn is_sorted(&self) -> boolwhere T: PartialOrd, { unimplemented!() }

  /// Checks if the elements of this slice are sorted using the given comparator function.
  pub fn is_sorted_by(&'a self, compare: F) -> boolwhere F: FnMut(&'a T, &'a T) -> bool, { unimplemented!() }

  /// Checks if the elements of this slice are sorted using the given key extraction function.
  pub fn is_sorted_by_key(&'a self, f: F) -> boolwhere F: FnMut(&'a T) -> K, K: PartialOrd, { unimplemented!() }

  /// Returns an iterator over the slice.
  pub fn iter(&self) -> Iter<'_, T> ⓘ { unimplemented!() }

  /// Flattens a slice of T into a single value Self::Output, placing a given separator between each.
  pub fn join( &self, sep: Separator, ) -> <[T] as Join<Separator>>::Output ⓘwhere [T]: Join<Separator>, { unimplemented!() }

  /// Returns the last element of the slice, or None if it is empty.
  pub fn last(&self) -> Option<&T> { unimplemented!() }

  /// Returns an array reference to the last N items in the slice.
  pub fn last_chunk(&self) -> Option<&[T { unimplemented!() }

  /// Returns the number of elements in the slice.
  pub fn len(&self) -> usize { unimplemented!() }

  /// Creates a new IoSlice wrapping a byte slice.
  pub fn new(buf: &'a [u8]) -> IoSlice<'a> { unimplemented!() }

  /// Returns the index of the partition point according to the given predicate (the index of the first element of the second partition).
  pub fn partition_point(&self, pred: P) -> usizewhere P: FnMut(&T) -> bool, { unimplemented!() }

  /// Returns an iterator over chunk_size elements of the slice at a time, starting at the end of the slice.
  pub fn rchunks(&self, chunk_size: usize) -> RChunks<'_, T> ⓘ { unimplemented!() }

  /// Returns an iterator over chunk_size elements of the slice at a time, starting at the end of the slice.
  pub fn rchunks_exact(&self, chunk_size: usize) -> RChunksExact<'_, T> ⓘ { unimplemented!() }

  /// Creates a vector by copying a slice n times.
  pub fn repeat(&self, n: usize) -> Vec<T>where T: Copy, { unimplemented!() }

  /// Returns an iterator over subslices separated by elements that match pred, starting at the end of the slice and working backwards. The matched element is not contained in the subslices.
  pub fn rsplit(&self, pred: F) -> RSplit<'_, T, F> ⓘwhere F: FnMut(&T) -> bool, { unimplemented!() }

  /// Splits the slice on the last element that matches the specified predicate.
  pub fn rsplit_once(&self, pred: F) -> Option<(&[T], &[T])>where F: FnMut(&T) -> bool, { unimplemented!() }

  /// Returns an iterator over subslices separated by elements that match pred limited to returning at most n items. This starts at the end of the slice and works backwards. The matched element is not contained in the subslices.
  pub fn rsplitn(&self, n: usize, pred: F) -> RSplitN<'_, T, F> ⓘwhere F: FnMut(&T) -> bool, { unimplemented!() }

  /// Returns an iterator over subslices separated by elements that match pred. The matched element is not contained in the subslices.
  pub fn split(&self, pred: F) -> Split<'_, T, F> ⓘwhere F: FnMut(&T) -> bool, { unimplemented!() }

  /// Splits a byte slice by ASCII whitespace.
  pub fn split_ascii_whitespace(&self) -> SplitAsciiWhitespace<'_> ⓘ { unimplemented!() }

  /// Divides one slice into two at an index.
  pub fn split_at(&self, mid: usize) -> (&[T], &[T]) { unimplemented!() }

  /// Divides one slice into two at an index, returning None if the slice is too short.
  pub fn split_at_checked(&self, mid: usize) -> Option<(&[T], &[T])> { unimplemented!() }

  /// Divides one slice into two at an index, without doing bounds checking.
  pub fn split_at_unchecked(&self, mid: usize) -> (&[T], &[T]) { unimplemented!() }

  /// Returns the first and all the rest of the elements of the slice, or None if it is empty.
  pub fn split_first(&self) -> Option<(&T, &[T])> { unimplemented!() }

  /// Returns an array reference to the first N items in the slice and the remaining slice.
  pub fn split_first_chunk(&self) -> Option<(&[T { unimplemented!() }

  /// Returns an iterator over subslices separated by elements that match pred. The matched element is contained in the end of the previous subslice as a terminator.
  pub fn split_inclusive(&self, pred: F) -> SplitInclusive<'_, T, F> ⓘwhere F: FnMut(&T) -> bool, { unimplemented!() }

  /// Returns the last and all the rest of the elements of the slice, or None if it is empty.
  pub fn split_last(&self) -> Option<(&T, &[T])> { unimplemented!() }

  /// Returns an array reference to the last N items in the slice and the remaining slice.
  pub fn split_last_chunk(&self) -> Option<(&[T], &[T { unimplemented!() }

  /// Splits the slice on the first element that matches the specified predicate.
  pub fn split_once(&self, pred: F) -> Option<(&[T], &[T])>where F: FnMut(&T) -> bool, { unimplemented!() }

  /// Returns an iterator over subslices separated by elements that match pred, limited to returning at most n items. The matched element is not contained in the subslices.
  pub fn splitn(&self, n: usize, pred: F) -> SplitN<'_, T, F> ⓘwhere F: FnMut(&T) -> bool, { unimplemented!() }

  /// Returns true if needle is a prefix of the slice or equal to the slice.
  pub fn starts_with(&self, needle: &[T]) -> boolwhere T: PartialEq, { unimplemented!() }

  /// Returns a subslice with the prefix and suffix removed.
  pub fn strip_circumfix(&self, prefix: &P, suffix: &S) -> Option<&[T]>where T: PartialEq, S: SlicePattern<Item = T> + ?Sized, P: SlicePattern<Item = T> + ?Sized, { unimplemented!() }

  /// Returns a subslice with the prefix removed.
  pub fn strip_prefix(&self, prefix: &P) -> Option<&[T]>where P: SlicePattern<Item = T> + ?Sized, T: PartialEq, { unimplemented!() }

  /// Returns a subslice with the suffix removed.
  pub fn strip_suffix(&self, suffix: &P) -> Option<&[T]>where P: SlicePattern<Item = T> + ?Sized, T: PartialEq, { unimplemented!() }

  /// Returns the range of indices that a subslice points to.
  pub fn subslice_range(&self, subslice: &[T]) -> Option<Range<usize>> { unimplemented!() }

  /// Returns a vector containing a copy of this slice where each byte is mapped to its ASCII lower case equivalent.
  pub fn to_ascii_lowercase(&self) -> Vec<u8> ⓘ { unimplemented!() }

  /// Returns a vector containing a copy of this slice where each byte is mapped to its ASCII upper case equivalent.
  pub fn to_ascii_uppercase(&self) -> Vec<u8> ⓘ { unimplemented!() }

  /// Use `std::io::IoSlice::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Copies self into a new Vec.
  pub fn to_vec(&self) -> Vec<T>where T: Clone, { unimplemented!() }

  /// Copies self into a new Vec with an allocator.
  pub fn to_vec_in(&self, alloc: A) -> Vec<T, A>where A: Allocator, T: Clone, { unimplemented!() }

  /// Returns a byte slice with leading and trailing ASCII whitespace bytes removed.
  pub fn trim_ascii(&self) -> &[u8] ⓘ { unimplemented!() }

  /// Returns a byte slice with trailing ASCII whitespace bytes removed.
  pub fn trim_ascii_end(&self) -> &[u8] ⓘ { unimplemented!() }

  /// Returns a byte slice with leading ASCII whitespace bytes removed.
  pub fn trim_ascii_start(&self) -> &[u8] ⓘ { unimplemented!() }

  /// Returns a subslice with the optional prefix removed.
  pub fn trim_prefix(&self, prefix: &P) -> &[T]where P: SlicePattern<Item = T> + ?Sized, T: PartialEq, { unimplemented!() }

  /// Returns a subslice with the optional suffix removed.
  pub fn trim_suffix(&self, suffix: &P) -> &[T]where P: SlicePattern<Item = T> + ?Sized, T: PartialEq, { unimplemented!() }

  /// Use `std::io::IoSlice::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::io::IoSlice::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::io::IoSlice::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

  /// Creates an iterator over the contiguous valid UTF-8 ranges of this slice, and the non-UTF-8 fragments in between.
  pub fn utf8_chunks(&self) -> Utf8Chunks<'_> ⓘ { unimplemented!() }

  /// Returns an iterator over all contiguous windows of length size. The windows overlap. If the slice is shorter than size, the iterator returns no values.
  pub fn windows(&self, size: usize) -> Windows<'_, T> ⓘ { unimplemented!() }

}
