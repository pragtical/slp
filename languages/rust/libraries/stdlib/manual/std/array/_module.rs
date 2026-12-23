use std::array::from_fn;
/// Creates an array where each element is produced by calling f with that element’s index while walking forward through the array.
pub fn from_fn(f: F) -> [T { unimplemented!() }

use std::array::from_mut;
/// Converts a mutable reference to T into a mutable reference to an array of length 1 (without copying).
pub fn from_mut(s: &mut T) -> &mut [T { unimplemented!() }

use std::array::from_ref;
/// Converts a reference to T into a reference to an array of length 1 (without copying).
pub fn from_ref(s: &T) -> &[T { unimplemented!() }

use std::array::repeat;
/// Creates an array of type [T; N] by repeatedly cloning a value.
pub fn repeat(val: T) -> [T { unimplemented!() }

use std::array::try_from_fn;
/// Creates an array [T; N] where each fallible array element T is returned by the cb call. Unlike from_fn, where the element creation can’t fail, this version will return an error if any element creation was unsuccessful.
pub fn try_from_fn( cb: F, ) -> <<R as Try>::Residual as Residual<[<R as Try>::Output { unimplemented!() }
