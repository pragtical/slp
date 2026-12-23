use std::error::request_ref;
/// Requests a reference of type T from the given impl Error.
pub fn request_ref(err: &'a (impl Error + ?Sized)) -> Option<&'a T>where T: 'static + ?Sized, { unimplemented!() }

use std::error::request_value;
/// Requests a value of type T from the given impl Error.
pub fn request_value(err: &'a (impl Error + ?Sized)) -> Option<T>where T: 'static, { unimplemented!() }
