use std::cmp::largest;
/// Compares and returns the maximum of the provided values.
pub fn largest(v1: T, …: impl LargestArgs<T>) -> Twhere T: Ord, { unimplemented!() }

use std::cmp::max;
/// Compares and returns the maximum of two values.
pub fn max(v1: T, v2: T) -> Twhere T: Ord, { unimplemented!() }

use std::cmp::max_by;
/// Returns the maximum of two values with respect to the specified comparison function.
pub fn max_by(v1: T, v2: T, compare: F) -> Twhere F: FnOnce(&T, &T) -> Ordering, { unimplemented!() }

use std::cmp::max_by_key;
/// Returns the element that gives the maximum value from the specified function.
pub fn max_by_key(v1: T, v2: T, f: F) -> Twhere F: FnMut(&T) -> K, K: Ord, { unimplemented!() }

use std::cmp::min;
/// Compares and returns the minimum of two values.
pub fn min(v1: T, v2: T) -> Twhere T: Ord, { unimplemented!() }

use std::cmp::min_by;
/// Returns the minimum of two values with respect to the specified comparison function.
pub fn min_by(v1: T, v2: T, compare: F) -> Twhere F: FnOnce(&T, &T) -> Ordering, { unimplemented!() }

use std::cmp::min_by_key;
/// Returns the element that gives the minimum value from the specified function.
pub fn min_by_key(v1: T, v2: T, f: F) -> Twhere F: FnMut(&T) -> K, K: Ord, { unimplemented!() }

use std::cmp::minmax;
/// Compares and sorts two values, returning minimum and maximum.
pub fn minmax(v1: T, v2: T) -> [T { unimplemented!() }

use std::cmp::minmax_by;
/// Returns minimum and maximum values with respect to the specified comparison function.
pub fn minmax_by(v1: T, v2: T, compare: F) -> [T { unimplemented!() }

use std::cmp::minmax_by_key;
/// Returns minimum and maximum values with respect to the specified key function.
pub fn minmax_by_key(v1: T, v2: T, f: F) -> [T { unimplemented!() }

use std::cmp::smallest;
/// Compares and returns the minimum of the provided values.
pub fn smallest(v1: T, …: impl SmallestArgs<T>) -> Twhere T: Ord, { unimplemented!() }
