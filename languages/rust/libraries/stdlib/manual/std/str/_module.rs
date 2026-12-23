use std::str::from_boxed_utf8_unchecked;
/// Converts a boxed slice of bytes to a boxed string slice without checking that the string contains valid UTF-8.
pub fn from_boxed_utf8_unchecked(v: Box<[u8]>) -> Box<str> { unimplemented!() }

use std::str::from_raw_parts;
/// Creates a &str from a pointer and a length.
pub fn from_raw_parts(ptr: *const u8, len: usize) -> &'a str { unimplemented!() }

use std::str::from_raw_parts_mut;
/// Creates a &mut str from a pointer and a length.
pub fn from_raw_parts_mut( ptr: *mut u8, len: usize, ) -> &'a mut str { unimplemented!() }

use std::str::from_utf8;
/// Converts a slice of bytes to a string slice.
pub fn from_utf8(v: &[u8]) -> Result<&str, Utf8Error> { unimplemented!() }

use std::str::from_utf8_mut;
/// Converts a mutable slice of bytes to a mutable string slice.
pub fn from_utf8_mut(v: &mut [u8]) -> Result<&mut str, Utf8Error> { unimplemented!() }

use std::str::from_utf8_unchecked;
/// Converts a slice of bytes to a string slice without checking that the string contains valid UTF-8.
pub fn from_utf8_unchecked(v: &[u8]) -> &str { unimplemented!() }

use std::str::from_utf8_unchecked_mut;
/// Converts a slice of bytes to a string slice without checking that the string contains valid UTF-8; mutable version.
pub fn from_utf8_unchecked_mut(v: &mut [u8]) -> &mut str { unimplemented!() }
