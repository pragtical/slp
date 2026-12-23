use std::iter::chain;
/// Converts the arguments to iterators and links them together, in a chain.
pub fn chain( a: A, b: B, ) -> Chain<<A as IntoIterator>::IntoIter, <B as IntoIterator>::IntoIter> ⓘwhere A: IntoIterator, B: IntoIterator<Item = <A as IntoIterator>::Item>, { unimplemented!() }

use std::iter::empty;
/// Creates an iterator that yields nothing.
pub fn empty() -> Empty<T> ⓘ { unimplemented!() }

use std::iter::from_coroutine;
/// Creates a new iterator where each iteration calls the provided coroutine.
pub fn from_coroutine(coroutine: G) -> FromCoroutine<G> ⓘwhere G: Coroutine<Return = ()> + Unpin, { unimplemented!() }

use std::iter::from_fn;
/// Creates an iterator with the provided closure F: FnMut() -> Option<T> as its next method.
pub fn from_fn(f: F) -> FromFn<F> ⓘwhere F: FnMut() -> Option<T>, { unimplemented!() }

use std::iter::once;
/// Creates an iterator that yields an element exactly once.
pub fn once(value: T) -> Once<T> ⓘ { unimplemented!() }

use std::iter::once_with;
/// Creates an iterator that lazily generates a value exactly once by invoking the provided closure.
pub fn once_with(make: F) -> OnceWith<F> ⓘwhere F: FnOnce() -> A, { unimplemented!() }

use std::iter::repeat;
/// Creates a new iterator that endlessly repeats a single element.
pub fn repeat(elt: T) -> Repeat<T> ⓘwhere T: Clone, { unimplemented!() }

use std::iter::repeat_n;
/// Creates a new iterator that repeats a single element a given number of times.
pub fn repeat_n(element: T, count: usize) -> RepeatN<T> ⓘwhere T: Clone, { unimplemented!() }

use std::iter::repeat_with;
/// Creates a new iterator that repeats elements of type A endlessly by applying the provided closure, the repeater, F: FnMut() -> A.
pub fn repeat_with(repeater: F) -> RepeatWith<F> ⓘwhere F: FnMut() -> A, { unimplemented!() }

use std::iter::successors;
/// Creates an iterator which, starting from an initial item, computes each successive item from the preceding one.
pub fn successors(first: Option<T>, succ: F) -> Successors<T, F> ⓘwhere F: FnMut(&T) -> Option<T>, { unimplemented!() }

use std::iter::zip;
/// Converts the arguments to iterators and zips them.
pub fn zip( a: A, b: B, ) -> Zip<<A as IntoIterator>::IntoIter, <B as IntoIterator>::IntoIter> ⓘwhere A: IntoIterator, B: IntoIterator, { unimplemented!() }
