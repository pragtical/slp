use std::bstr::ByteStr;

/// A wrapper for &[u8] representing a human-readable string that’s conventionally, but not always, UTF-8.
impl ByteStr {

  /// Transmutes the slice to a slice of another type, ensuring alignment of the types is maintained.
  pub fn align_to(&self) -> (&[T], &[U], &[T]) { unimplemented!() }

  /// Transmutes the mutable slice to a mutable slice of another type, ensuring alignment of the types is maintained.
  pub fn align_to_mut(&mut self) -> (&mut [T], &mut [U], &mut [T]) { unimplemented!() }

  /// Returns an iterator over overlapping windows of N elements of a slice, starting at the beginning of the slice.
  pub fn array_windows(&self) -> ArrayWindows<'_, T, N> ⓘ { unimplemented!() }

  /// Gets a reference to the underlying array.
  pub fn as_array(&self) -> Option<&[T { unimplemented!() }

  /// If this slice is_ascii, returns it as a slice of ASCII characters, otherwise returns None.
  pub fn as_ascii(&self) -> Option<&[AsciiChar]> { unimplemented!() }

  /// Converts this slice of bytes into a slice of ASCII characters, without checking whether they’re valid.
  pub fn as_ascii_unchecked(&self) -> &[AsciiChar] { unimplemented!() }

  /// Returns the same string as &ByteStr.
  pub fn as_byte_str(&self) -> &ByteStr { unimplemented!() }

  /// Splits the slice into a slice of N-element arrays, starting at the beginning of the slice, and a remainder slice with length strictly less than N.
  pub fn as_chunks(&self) -> (&[[T { unimplemented!() }

  /// Splits the slice into a slice of N-element arrays, starting at the beginning of the slice, and a remainder slice with length strictly less than N.
  pub fn as_chunks_mut(&mut self) -> (&mut [[T { unimplemented!() }

  /// Splits the slice into a slice of N-element arrays, assuming that there’s no remainder.
  pub fn as_chunks_unchecked(&self) -> &[[T { unimplemented!() }

  /// Splits the slice into a slice of N-element arrays, assuming that there’s no remainder.
  pub fn as_chunks_unchecked_mut( &mut self, ) -> &mut [[T { unimplemented!() }

  /// Use `std::bstr::ByteStr::as_mut(&mut self)` to obtain `&mut ByteStr`.
  pub fn as_mut(&mut self) -> &mut ByteStr { unimplemented!() }

  /// Gets a mutable reference to the slice’s underlying array.
  pub fn as_mut_array(&mut self) -> Option<&mut [T { unimplemented!() }

  /// Returns the same string as &mut ByteStr.
  pub fn as_mut_byte_str(&mut self) -> &mut ByteStr { unimplemented!() }

  /// Returns an unsafe mutable pointer to the slice’s buffer.
  pub fn as_mut_ptr(&mut self) -> *mut T { unimplemented!() }

  /// Returns the two unsafe mutable pointers spanning the slice.
  pub fn as_mut_ptr_range(&mut self) -> Range<*mut T> ⓘ { unimplemented!() }

  /// Returns the same slice &mut [T].
  pub fn as_mut_slice(&mut self) -> &mut [T] { unimplemented!() }

  /// Returns a raw pointer to the slice’s buffer.
  pub fn as_ptr(&self) -> *const T { unimplemented!() }

  /// Returns the two raw pointers spanning the slice.
  pub fn as_ptr_range(&self) -> Range<*const T> ⓘ { unimplemented!() }

  /// Splits the slice into a slice of N-element arrays, starting at the end of the slice, and a remainder slice with length strictly less than N.
  pub fn as_rchunks(&self) -> (&[T], &[[T { unimplemented!() }

  /// Splits the slice into a slice of N-element arrays, starting at the end of the slice, and a remainder slice with length strictly less than N.
  pub fn as_rchunks_mut(&mut self) -> (&mut [T], &mut [[T { unimplemented!() }

  /// Use `std::bstr::ByteStr::as_ref(&self)` to obtain `&ByteStr`.
  pub fn as_ref(&self) -> &ByteStr { unimplemented!() }

  /// Splits a slice into a prefix, a middle of aligned SIMD types, and a suffix.
  pub fn as_simd(&self) -> (&[T], &[Simd<T, LANES>], &[T])where Simd<T, LANES>: AsRef<[T { unimplemented!() }

  /// Splits a mutable slice into a mutable prefix, a middle of aligned SIMD types, and a mutable suffix.
  pub fn as_simd_mut( &mut self, ) -> (&mut [T], &mut [Simd<T, LANES>], &mut [T])where Simd<T, LANES>: AsMut<[T { unimplemented!() }

  /// Returns the same slice &[T].
  pub fn as_slice(&self) -> &[T] { unimplemented!() }

  /// Binary searches this slice for a given element. If the slice is not sorted, the returned result is unspecified and meaningless.
  pub fn binary_search(&self, x: &T) -> Result<usize, usize>where T: Ord, { unimplemented!() }

  /// Binary searches this slice with a comparator function.
  pub fn binary_search_by(&'a self, f: F) -> Result<usize, usize>where F: FnMut(&'a T) -> Ordering, { unimplemented!() }

  /// Binary searches this slice with a key extraction function.
  pub fn binary_search_by_key( &'a self, b: &B, f: F, ) -> Result<usize, usize>where F: FnMut(&'a T) -> B, B: Ord, { unimplemented!() }

  /// Use `std::bstr::ByteStr::borrow(&self)` to obtain `&ByteStr`.
  pub fn borrow(&self) -> &ByteStr { unimplemented!() }

  /// Use `std::bstr::ByteStr::borrow_mut(&mut self)` to obtain `&mut ByteStr`.
  pub fn borrow_mut(&mut self) -> &mut ByteStr { unimplemented!() }

  /// Returns an iterator over the slice producing non-overlapping runs of elements using the predicate to separate them.
  pub fn chunk_by(&self, pred: F) -> ChunkBy<'_, T, F> ⓘwhere F: FnMut(&T, &T) -> bool, { unimplemented!() }

  /// Returns an iterator over the slice producing non-overlapping mutable runs of elements using the predicate to separate them.
  pub fn chunk_by_mut(&mut self, pred: F) -> ChunkByMut<'_, T, F> ⓘwhere F: FnMut(&T, &T) -> bool, { unimplemented!() }

  /// Returns an iterator over chunk_size elements of the slice at a time, starting at the beginning of the slice.
  pub fn chunks(&self, chunk_size: usize) -> Chunks<'_, T> ⓘ { unimplemented!() }

  /// Returns an iterator over chunk_size elements of the slice at a time, starting at the beginning of the slice.
  pub fn chunks_exact(&self, chunk_size: usize) -> ChunksExact<'_, T> ⓘ { unimplemented!() }

  /// Returns an iterator over chunk_size elements of the slice at a time, starting at the beginning of the slice.
  pub fn chunks_exact_mut(&mut self, chunk_size: usize) -> ChunksExactMut<'_, T> ⓘ { unimplemented!() }

  /// Returns an iterator over chunk_size elements of the slice at a time, starting at the beginning of the slice.
  pub fn chunks_mut(&mut self, chunk_size: usize) -> ChunksMut<'_, T> ⓘ { unimplemented!() }

  /// Use `std::bstr::ByteStr::clone(&self)` to obtain `Box<ByteStr, A>`.
  pub fn clone(&self) -> Box<ByteStr, A> { unimplemented!() }

  /// Use `std::bstr::ByteStr::clone_from(&mut self, source: &Self)` to obtain `()`.
  pub fn clone_from(&mut self, source: &Self) -> () { unimplemented!() }

  /// Copies the elements from src into self.
  pub fn clone_from_slice(&mut self, src: &[T]) -> () { unimplemented!() }

  /// Use `std::bstr::ByteStr::clone_into(&self, target: &mut Self::Owned)` to obtain `()`.
  pub fn clone_into(&self, target: &mut Self::Owned) -> () { unimplemented!() }

  /// Use `std::bstr::ByteStr::clone_to_uninit(&self, dst: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dst: *mut u8) -> () { unimplemented!() }

  /// Use `std::bstr::ByteStr::cmp(&self, other: &ByteStr)` to obtain `Ordering`.
  pub fn cmp(&self, other: &ByteStr) -> Ordering { unimplemented!() }

  /// Flattens a slice of T into a single value Self::Output.
  pub fn concat(&self) -> <[T] as Concat<Item>>::Output ⓘwhere [T]: Concat<Item>, Item: ?Sized, { unimplemented!() }

  /// Flattens a slice of T into a single value Self::Output, placing a given separator between each.
  pub fn connect( &self, sep: Separator, ) -> <[T] as Join<Separator>>::Output ⓘwhere [T]: Join<Separator>, { unimplemented!() }

  /// Returns true if the slice contains an element with the given value.
  pub fn contains(&self, x: &T) -> boolwhere T: PartialEq, { unimplemented!() }

  /// Copies all elements from src into self, using a memcpy.
  pub fn copy_from_slice(&mut self, src: &[T]) -> () { unimplemented!() }

  /// Copies elements from one part of the slice to another part of itself, using a memmove.
  pub fn copy_within(&mut self, src: R, dest: usize) -> () { unimplemented!() }

  /// Use `std::bstr::ByteStr::default()` to obtain `&'a ByteStr`.
  pub fn default() -> &'a ByteStr { unimplemented!() }

  /// Use `std::bstr::ByteStr::deref(&self)` to obtain `&[u8] ⓘ`.
  pub fn deref(&self) -> &[u8] ⓘ { unimplemented!() }

  /// Use `std::bstr::ByteStr::deref_mut(&mut self)` to obtain `&mut [u8] ⓘ`.
  pub fn deref_mut(&mut self) -> &mut [u8] ⓘ { unimplemented!() }

  /// Returns the index that an element reference points to.
  pub fn element_offset(&self, element: &T) -> Option<usize> { unimplemented!() }

  /// Returns true if needle is a suffix of the slice or equal to the slice.
  pub fn ends_with(&self, needle: &[T]) -> boolwhere T: PartialEq, { unimplemented!() }

  /// Use `std::bstr::ByteStr::eq(&self, other: &ByteStr)` to obtain `bool`.
  pub fn eq(&self, other: &ByteStr) -> bool { unimplemented!() }

  /// Checks that two slices are an ASCII case-insensitive match.
  pub fn eq_ignore_ascii_case(&self, other: &[u8]) -> bool { unimplemented!() }

  /// Returns an iterator that produces an escaped version of this slice, treating it as an ASCII string.
  pub fn escape_ascii(&self) -> EscapeAscii<'_> ⓘ { unimplemented!() }

  /// Fills self with elements by cloning value.
  pub fn fill(&mut self, value: T) -> () { unimplemented!() }

  /// Fills self with elements returned by calling a closure repeatedly.
  pub fn fill_with(&mut self, f: F) -> () { unimplemented!() }

  /// Returns the first element of the slice, or None if it is empty.
  pub fn first(&self) -> Option<&T> { unimplemented!() }

  /// Returns an array reference to the first N items in the slice.
  pub fn first_chunk(&self) -> Option<&[T { unimplemented!() }

  /// Returns a mutable array reference to the first N items in the slice.
  pub fn first_chunk_mut(&mut self) -> Option<&mut [T { unimplemented!() }

  /// Returns a mutable reference to the first element of the slice, or None if it is empty.
  pub fn first_mut(&mut self) -> Option<&mut T> { unimplemented!() }

  /// Use `std::bstr::ByteStr::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Use `std::bstr::ByteStr::from(s: &'a ByteStr)` to obtain `ByteString`.
  pub fn from(s: &'a ByteStr) -> ByteString { unimplemented!() }

  /// Use `std::bstr::ByteStr::from_iter(iter: I)` to obtain `ByteStringwhere I: IntoIterator<Item = &'a ByteStr>,`.
  pub fn from_iter(iter: I) -> ByteStringwhere I: IntoIterator<Item = &'a ByteStr>, { unimplemented!() }

  /// Use `std::bstr::ByteStr::ge(&self, other: &Rhs)` to obtain `bool`.
  pub fn ge(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Returns a reference to an element or subslice depending on the type of index.
  pub fn get(&self, index: I) -> Option<&<I as SliceIndex<[T]>>::Output>where I: SliceIndex<[T]>, { unimplemented!() }

  /// Returns mutable references to many indices at once.
  pub fn get_disjoint_mut( &mut self, indices: [I; N], ) -> Result<[&mut <I as SliceIndex<[T]>>::Output { unimplemented!() }

  /// Returns mutable references to many indices at once, without doing any checks.
  pub fn get_disjoint_unchecked_mut( &mut self, indices: [I; N], ) -> [&mut <I as SliceIndex<[T]>>::Output { unimplemented!() }

  /// Returns a mutable reference to an element or subslice depending on the type of index (see get) or None if the index is out of bounds.
  pub fn get_mut( &mut self, index: I, ) -> Option<&mut <I as SliceIndex<[T]>>::Output>where I: SliceIndex<[T]>, { unimplemented!() }

  /// Returns a reference to an element or subslice, without doing bounds checking.
  pub fn get_unchecked( &self, index: I, ) -> &<I as SliceIndex<[T]>>::Outputwhere I: SliceIndex<[T]>, { unimplemented!() }

  /// Returns a mutable reference to an element or subslice, without doing bounds checking.
  pub fn get_unchecked_mut( &mut self, index: I, ) -> &mut <I as SliceIndex<[T]>>::Outputwhere I: SliceIndex<[T]>, { unimplemented!() }

  /// Use `std::bstr::ByteStr::gt(&self, other: &Rhs)` to obtain `bool`.
  pub fn gt(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::bstr::ByteStr::hash(&self, state: &mut H)` to obtain `()`.
  pub fn hash(&self, state: &mut H) -> () { unimplemented!() }

  /// Use `std::bstr::ByteStr::index(&self, index: I)` to obtain `&<I as SliceIndex<ByteStr>>::Output`.
  pub fn index(&self, index: I) -> &<I as SliceIndex<ByteStr>>::Output { unimplemented!() }

  /// Use `std::bstr::ByteStr::index_mut(&mut self, index: I)` to obtain `&mut <I as SliceIndex<ByteStr>>::Output`.
  pub fn index_mut(&mut self, index: I) -> &mut <I as SliceIndex<ByteStr>>::Output { unimplemented!() }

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

  /// Returns an iterator that allows modifying each value.
  pub fn iter_mut(&mut self) -> IterMut<'_, T> ⓘ { unimplemented!() }

  /// Flattens a slice of T into a single value Self::Output, placing a given separator between each.
  pub fn join( &self, sep: Separator, ) -> <[T] as Join<Separator>>::Output ⓘwhere [T]: Join<Separator>, { unimplemented!() }

  /// Returns the last element of the slice, or None if it is empty.
  pub fn last(&self) -> Option<&T> { unimplemented!() }

  /// Returns an array reference to the last N items in the slice.
  pub fn last_chunk(&self) -> Option<&[T { unimplemented!() }

  /// Returns a mutable array reference to the last N items in the slice.
  pub fn last_chunk_mut(&mut self) -> Option<&mut [T { unimplemented!() }

  /// Returns a mutable reference to the last item in the slice, or None if it is empty.
  pub fn last_mut(&mut self) -> Option<&mut T> { unimplemented!() }

  /// Use `std::bstr::ByteStr::le(&self, other: &Rhs)` to obtain `bool`.
  pub fn le(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Returns the number of elements in the slice.
  pub fn len(&self) -> usize { unimplemented!() }

  /// Use `std::bstr::ByteStr::lt(&self, other: &Rhs)` to obtain `bool`.
  pub fn lt(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Converts this slice to its ASCII lower case equivalent in-place.
  pub fn make_ascii_lowercase(&mut self) -> () { unimplemented!() }

  /// Converts this slice to its ASCII upper case equivalent in-place.
  pub fn make_ascii_uppercase(&mut self) -> () { unimplemented!() }

  /// Use `std::bstr::ByteStr::ne(&self, other: &Rhs)` to obtain `bool`.
  pub fn ne(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Creates a ByteStr slice from anything that can be converted to a byte slice.
  pub fn new(bytes: &B) -> &ByteStrwhere B: AsRef<[u8]> + ?Sized, { unimplemented!() }

  /// Use `std::bstr::ByteStr::partial_cmp(&self, other: &ByteStr)` to obtain `Option<Ordering>`.
  pub fn partial_cmp(&self, other: &ByteStr) -> Option<Ordering> { unimplemented!() }

  /// Partially sorts the slice in ascending order without preserving the initial order of equal elements.
  pub fn partial_sort_unstable(&mut self, range: R) -> () { unimplemented!() }

  /// Partially sorts the slice in ascending order with a comparison function, without preserving the initial order of equal elements.
  pub fn partial_sort_unstable_by(&mut self, range: R, compare: F) -> () { unimplemented!() }

  /// Partially sorts the slice in ascending order with a key extraction function, without preserving the initial order of equal elements.
  pub fn partial_sort_unstable_by_key(&mut self, range: R, f: F) -> () { unimplemented!() }

  /// Moves all consecutive repeated elements to the end of the slice according to the PartialEq trait implementation.
  pub fn partition_dedup(&mut self) -> (&mut [T], &mut [T])where T: PartialEq, { unimplemented!() }

  /// Moves all but the first of consecutive elements to the end of the slice that are “equal” according to the given predicate function.
  pub fn partition_dedup_by(&mut self, same_bucket: F) -> (&mut [T], &mut [T])where F: FnMut(&mut T, &mut T) -> bool, { unimplemented!() }

  /// Moves all but the first of consecutive elements to the end of the slice that resolve to the same key.
  pub fn partition_dedup_by_key(&mut self, key: F) -> (&mut [T], &mut [T])where F: FnMut(&mut T) -> K, K: PartialEq, { unimplemented!() }

  /// Returns the index of the partition point according to the given predicate (the index of the first element of the second partition).
  pub fn partition_point(&self, pred: P) -> usizewhere P: FnMut(&T) -> bool, { unimplemented!() }

  /// Returns an iterator over chunk_size elements of the slice at a time, starting at the end of the slice.
  pub fn rchunks(&self, chunk_size: usize) -> RChunks<'_, T> ⓘ { unimplemented!() }

  /// Returns an iterator over chunk_size elements of the slice at a time, starting at the end of the slice.
  pub fn rchunks_exact(&self, chunk_size: usize) -> RChunksExact<'_, T> ⓘ { unimplemented!() }

  /// Returns an iterator over chunk_size elements of the slice at a time, starting at the end of the slice.
  pub fn rchunks_exact_mut(&mut self, chunk_size: usize) -> RChunksExactMut<'_, T> ⓘ { unimplemented!() }

  /// Returns an iterator over chunk_size elements of the slice at a time, starting at the end of the slice.
  pub fn rchunks_mut(&mut self, chunk_size: usize) -> RChunksMut<'_, T> ⓘ { unimplemented!() }

  /// Creates a vector by copying a slice n times.
  pub fn repeat(&self, n: usize) -> Vec<T>where T: Copy, { unimplemented!() }

  /// Reverses the order of elements in the slice, in place.
  pub fn reverse(&mut self) -> () { unimplemented!() }

  /// Rotates the slice in-place such that the first mid elements of the slice move to the end while the last self.len() - mid elements move to the front.
  pub fn rotate_left(&mut self, mid: usize) -> () { unimplemented!() }

  /// Rotates the slice in-place such that the first self.len() - k elements of the slice move to the end while the last k elements move to the front.
  pub fn rotate_right(&mut self, k: usize) -> () { unimplemented!() }

  /// Returns an iterator over subslices separated by elements that match pred, starting at the end of the slice and working backwards. The matched element is not contained in the subslices.
  pub fn rsplit(&self, pred: F) -> RSplit<'_, T, F> ⓘwhere F: FnMut(&T) -> bool, { unimplemented!() }

  /// Returns an iterator over mutable subslices separated by elements that match pred, starting at the end of the slice and working backwards. The matched element is not contained in the subslices.
  pub fn rsplit_mut(&mut self, pred: F) -> RSplitMut<'_, T, F> ⓘwhere F: FnMut(&T) -> bool, { unimplemented!() }

  /// Splits the slice on the last element that matches the specified predicate.
  pub fn rsplit_once(&self, pred: F) -> Option<(&[T], &[T])>where F: FnMut(&T) -> bool, { unimplemented!() }

  /// Returns an iterator over subslices separated by elements that match pred limited to returning at most n items. This starts at the end of the slice and works backwards. The matched element is not contained in the subslices.
  pub fn rsplitn(&self, n: usize, pred: F) -> RSplitN<'_, T, F> ⓘwhere F: FnMut(&T) -> bool, { unimplemented!() }

  /// Returns an iterator over subslices separated by elements that match pred limited to returning at most n items. This starts at the end of the slice and works backwards. The matched element is not contained in the subslices.
  pub fn rsplitn_mut(&mut self, n: usize, pred: F) -> RSplitNMut<'_, T, F> ⓘwhere F: FnMut(&T) -> bool, { unimplemented!() }

  /// Reorders the slice such that the element at index is at a sort-order position. All elements before index will be <= to this value, and all elements after will be >= to it.
  pub fn select_nth_unstable( &mut self, index: usize, ) -> (&mut [T], &mut T, &mut [T])where T: Ord, { unimplemented!() }

  /// Reorders the slice with a comparator function such that the element at index is at a sort-order position. All elements before index will be <= to this value, and all elements after will be >= to it, according to the comparator function.
  pub fn select_nth_unstable_by( &mut self, index: usize, compare: F, ) -> (&mut [T], &mut T, &mut [T])where F: FnMut(&T, &T) -> Ordering, { unimplemented!() }

  /// Reorders the slice with a key extraction function such that the element at index is at a sort-order position. All elements before index will have keys <= to the key at index, and all elements after will have keys >= to it.
  pub fn select_nth_unstable_by_key( &mut self, index: usize, f: F, ) -> (&mut [T], &mut T, &mut [T])where F: FnMut(&T) -> K, K: Ord, { unimplemented!() }

  /// Moves the elements of this slice N places to the left, returning the ones that “fall off” the front, and putting inserted at the end.
  pub fn shift_left(&mut self, inserted: [T; N]) -> [T { unimplemented!() }

  /// Moves the elements of this slice N places to the right, returning the ones that “fall off” the back, and putting inserted at the beginning.
  pub fn shift_right(&mut self, inserted: [T; N]) -> [T { unimplemented!() }

  /// Use `std::bstr::ByteStr::sort(&mut self)` to obtain `()`.
  pub fn sort(&mut self) -> () { unimplemented!() }

  /// Sorts the slice in ascending order with a comparison function, preserving initial order of equal elements.
  pub fn sort_by(&mut self, compare: F) -> () { unimplemented!() }

  /// Sorts the slice in ascending order with a key extraction function, preserving initial order of equal elements.
  pub fn sort_by_cached_key(&mut self, f: F) -> () { unimplemented!() }

  /// Sorts the slice in ascending order with a key extraction function, preserving initial order of equal elements.
  pub fn sort_by_key(&mut self, f: F) -> () { unimplemented!() }

  /// Sorts the slice in ascending order without preserving the initial order of equal elements.
  pub fn sort_unstable(&mut self) -> () { unimplemented!() }

  /// Sorts the slice in ascending order with a comparison function, without preserving the initial order of equal elements.
  pub fn sort_unstable_by(&mut self, compare: F) -> () { unimplemented!() }

  /// Sorts the slice in ascending order with a key extraction function, without preserving the initial order of equal elements.
  pub fn sort_unstable_by_key(&mut self, f: F) -> () { unimplemented!() }

  /// Returns an iterator over subslices separated by elements that match pred. The matched element is not contained in the subslices.
  pub fn split(&self, pred: F) -> Split<'_, T, F> ⓘwhere F: FnMut(&T) -> bool, { unimplemented!() }

  /// Splits a byte slice by ASCII whitespace.
  pub fn split_ascii_whitespace(&self) -> SplitAsciiWhitespace<'_> ⓘ { unimplemented!() }

  /// Divides one slice into two at an index.
  pub fn split_at(&self, mid: usize) -> (&[T], &[T]) { unimplemented!() }

  /// Divides one slice into two at an index, returning None if the slice is too short.
  pub fn split_at_checked(&self, mid: usize) -> Option<(&[T], &[T])> { unimplemented!() }

  /// Divides one mutable slice into two at an index.
  pub fn split_at_mut(&mut self, mid: usize) -> (&mut [T], &mut [T]) { unimplemented!() }

  /// Divides one mutable slice into two at an index, returning None if the slice is too short.
  pub fn split_at_mut_checked( &mut self, mid: usize, ) -> Option<(&mut [T], &mut [T])> { unimplemented!() }

  /// Divides one mutable slice into two at an index, without doing bounds checking.
  pub fn split_at_mut_unchecked( &mut self, mid: usize, ) -> (&mut [T], &mut [T]) { unimplemented!() }

  /// Divides one slice into two at an index, without doing bounds checking.
  pub fn split_at_unchecked(&self, mid: usize) -> (&[T], &[T]) { unimplemented!() }

  /// Returns the first and all the rest of the elements of the slice, or None if it is empty.
  pub fn split_first(&self) -> Option<(&T, &[T])> { unimplemented!() }

  /// Returns an array reference to the first N items in the slice and the remaining slice.
  pub fn split_first_chunk(&self) -> Option<(&[T { unimplemented!() }

  /// Returns a mutable array reference to the first N items in the slice and the remaining slice.
  pub fn split_first_chunk_mut( &mut self, ) -> Option<(&mut [T { unimplemented!() }

  /// Returns the first and all the rest of the elements of the slice, or None if it is empty.
  pub fn split_first_mut(&mut self) -> Option<(&mut T, &mut [T])> { unimplemented!() }

  /// Returns an iterator over subslices separated by elements that match pred. The matched element is contained in the end of the previous subslice as a terminator.
  pub fn split_inclusive(&self, pred: F) -> SplitInclusive<'_, T, F> ⓘwhere F: FnMut(&T) -> bool, { unimplemented!() }

  /// Returns an iterator over mutable subslices separated by elements that match pred. The matched element is contained in the previous subslice as a terminator.
  pub fn split_inclusive_mut(&mut self, pred: F) -> SplitInclusiveMut<'_, T, F> ⓘwhere F: FnMut(&T) -> bool, { unimplemented!() }

  /// Returns the last and all the rest of the elements of the slice, or None if it is empty.
  pub fn split_last(&self) -> Option<(&T, &[T])> { unimplemented!() }

  /// Returns an array reference to the last N items in the slice and the remaining slice.
  pub fn split_last_chunk(&self) -> Option<(&[T], &[T { unimplemented!() }

  /// Returns a mutable array reference to the last N items in the slice and the remaining slice.
  pub fn split_last_chunk_mut( &mut self, ) -> Option<(&mut [T], &mut [T { unimplemented!() }

  /// Returns the last and all the rest of the elements of the slice, or None if it is empty.
  pub fn split_last_mut(&mut self) -> Option<(&mut T, &mut [T])> { unimplemented!() }

  /// Returns an iterator over mutable subslices separated by elements that match pred. The matched element is not contained in the subslices.
  pub fn split_mut(&mut self, pred: F) -> SplitMut<'_, T, F> ⓘwhere F: FnMut(&T) -> bool, { unimplemented!() }

  /// Removes the subslice corresponding to the given range and returns a reference to it.
  pub fn split_off(self: &mut &'a [T], range: R) -> Option<&'a [T]>where R: OneSidedRange<usize>, { unimplemented!() }

  /// Removes the first element of the slice and returns a reference to it.
  pub fn split_off_first(self: &mut &'a [T]) -> Option<&'a T> { unimplemented!() }

  /// Removes the first element of the slice and returns a mutable reference to it.
  pub fn split_off_first_mut(self: &mut &'a mut [T]) -> Option<&'a mut T> { unimplemented!() }

  /// Removes the last element of the slice and returns a reference to it.
  pub fn split_off_last(self: &mut &'a [T]) -> Option<&'a T> { unimplemented!() }

  /// Removes the last element of the slice and returns a mutable reference to it.
  pub fn split_off_last_mut(self: &mut &'a mut [T]) -> Option<&'a mut T> { unimplemented!() }

  /// Removes the subslice corresponding to the given range and returns a mutable reference to it.
  pub fn split_off_mut( self: &mut &'a mut [T], range: R, ) -> Option<&'a mut [T]>where R: OneSidedRange<usize>, { unimplemented!() }

  /// Splits the slice on the first element that matches the specified predicate.
  pub fn split_once(&self, pred: F) -> Option<(&[T], &[T])>where F: FnMut(&T) -> bool, { unimplemented!() }

  /// Returns an iterator over subslices separated by elements that match pred, limited to returning at most n items. The matched element is not contained in the subslices.
  pub fn splitn(&self, n: usize, pred: F) -> SplitN<'_, T, F> ⓘwhere F: FnMut(&T) -> bool, { unimplemented!() }

  /// Returns an iterator over mutable subslices separated by elements that match pred, limited to returning at most n items. The matched element is not contained in the subslices.
  pub fn splitn_mut(&mut self, n: usize, pred: F) -> SplitNMut<'_, T, F> ⓘwhere F: FnMut(&T) -> bool, { unimplemented!() }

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

  /// Swaps two elements in the slice.
  pub fn swap(&mut self, a: usize, b: usize) -> () { unimplemented!() }

  /// Swaps two elements in the slice, without doing bounds checking.
  pub fn swap_unchecked(&mut self, a: usize, b: usize) -> () { unimplemented!() }

  /// Swaps all elements in self with those in other.
  pub fn swap_with_slice(&mut self, other: &mut [T]) -> () { unimplemented!() }

  /// Returns a vector containing a copy of this slice where each byte is mapped to its ASCII lower case equivalent.
  pub fn to_ascii_lowercase(&self) -> Vec<u8> ⓘ { unimplemented!() }

  /// Returns a vector containing a copy of this slice where each byte is mapped to its ASCII upper case equivalent.
  pub fn to_ascii_uppercase(&self) -> Vec<u8> ⓘ { unimplemented!() }

  /// Use `std::bstr::ByteStr::to_owned(&self)` to obtain `ByteString`.
  pub fn to_owned(&self) -> ByteString { unimplemented!() }

  /// Try to get a String representation of the &ByteStr, if it is valid UTF-8.
  pub fn to_string(&self) -> Result<String, Utf8Error> { unimplemented!() }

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

  /// Use `std::bstr::ByteStr::try_from( s: &'a ByteStr, )` to obtain `Result<&'a str, <&'a str as TryFrom<&'a ByteStr>>::Error>`.
  pub fn try_from( s: &'a ByteStr, ) -> Result<&'a str, <&'a str as TryFrom<&'a ByteStr>>::Error> { unimplemented!() }

  /// Use `std::bstr::ByteStr::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

  /// Creates an iterator over the contiguous valid UTF-8 ranges of this slice, and the non-UTF-8 fragments in between.
  pub fn utf8_chunks(&self) -> Utf8Chunks<'_> ⓘ { unimplemented!() }

  /// Returns an iterator over all contiguous windows of length size. The windows overlap. If the slice is shorter than size, the iterator returns no values.
  pub fn windows(&self, size: usize) -> Windows<'_, T> ⓘ { unimplemented!() }

}
