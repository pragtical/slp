use std::slice::from_mut;
/// Converts a reference to T into a slice of length 1 (without copying).
pub fn from_mut(s: &mut T) -> &mut [T] { unimplemented!() }

use std::slice::from_mut_ptr_range;
/// Forms a mutable slice from a pointer range.
pub fn from_mut_ptr_range( range: Range<*mut T>, ) -> &'a mut [T] { unimplemented!() }

use std::slice::from_ptr_range;
/// Forms a slice from a pointer range.
pub fn from_ptr_range(range: Range<*const T>) -> &'a [T] { unimplemented!() }

use std::slice::from_raw_parts;
/// Forms a slice from a pointer and a length.
pub fn from_raw_parts(data: *const T, len: usize) -> &'a [T] { unimplemented!() }

use std::slice::from_raw_parts_mut;
/// Performs the same functionality as from_raw_parts, except that a mutable slice is returned.
pub fn from_raw_parts_mut( data: *mut T, len: usize, ) -> &'a mut [T] { unimplemented!() }

use std::slice::from_ref;
/// Converts a reference to T into a slice of length 1 (without copying).
pub fn from_ref(s: &T) -> &[T] { unimplemented!() }

use std::slice::range;
/// Performs bounds checking of a range.
pub fn range(range: R, bounds: RangeTo<usize>) -> Range<usize> ⓘwhere R: RangeBounds<usize>, { unimplemented!() }

use std::slice::try_range;
/// Performs bounds checking of a range without panicking.
pub fn try_range(range: R, bounds: RangeTo<usize>) -> Option<Range<usize>>where R: RangeBounds<usize>, { unimplemented!() }
