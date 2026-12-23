use std::async_iter::from_iter;
/// Converts an iterator into an async iterator.
pub fn from_iter(iter: I) -> FromIter<<I as IntoIterator>::IntoIter>where I: IntoIterator, { unimplemented!() }
