use std::char::decode_utf16;
/// replaced by the decode_utf16 method on char
pub fn decode_utf16(iter: I) -> DecodeUtf16<<I as IntoIterator>::IntoIter> ⓘwhere I: IntoIterator<Item = u16>, { unimplemented!() }

use std::char::from_digit;
/// replaced by the from_digit method on char
pub fn from_digit(num: u32, radix: u32) -> Option<char> { unimplemented!() }

use std::char::from_u32;
/// replaced by the from_u32 method on char
pub fn from_u32(i: u32) -> Option<char> { unimplemented!() }

use std::char::from_u32_unchecked;
/// replaced by the from_u32_unchecked method on char
pub fn from_u32_unchecked(i: u32) -> char { unimplemented!() }
