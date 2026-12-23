use std::future::async_drop_in_place;
/// Async drop.
pub fn async_drop_in_place(_to_drop: &mut T) -> () { unimplemented!() }

use std::future::pending;
/// Creates a future which never resolves, representing a computation that never finishes.
pub fn pending() -> Pending<T> ⓘ { unimplemented!() }

use std::future::poll_fn;
/// Creates a future that wraps a function returning Poll.
pub fn poll_fn(f: F) -> PollFn<F> ⓘwhere F: FnMut(&mut Context<'_>) -> Poll<T>, { unimplemented!() }

use std::future::ready;
/// Creates a future that is immediately ready with a value.
pub fn ready(t: T) -> Ready<T> ⓘ { unimplemented!() }
