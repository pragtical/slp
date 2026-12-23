use std::task::local_waker_fn;
/// Converts a closure into a LocalWaker.
pub fn local_waker_fn(f: F) -> LocalWakerwhere F: Fn() + Send + Sync + 'static, { unimplemented!() }

use std::task::waker_fn;
/// Converts a closure into a Waker.
pub fn waker_fn(f: F) -> Wakerwhere F: Fn() + Send + Sync + 'static, { unimplemented!() }
