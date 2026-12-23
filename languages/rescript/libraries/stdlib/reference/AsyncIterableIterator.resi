/** Use `AsyncIterableIterator` from the ReScript standard library. */
module AsyncIterableIterator: {

  /** `make(nextFn)` creates an async iterable iterator from a function returning the next result. */
  let make: (unit => promise<Stdlib_Iterator.result<'yield, 'return>>) => t<'yield, 'return, unit>

  /** `asAsyncIterable(value)` views `value` as an `AsyncIterable.t`. */
  let asAsyncIterable: (t<'yield, 'return, 'next>) => Stdlib_AsyncIterable.t<'yield>

  /** `asAsyncIterator(value)` views `value` as an `AsyncIterator.t`. */
  let asAsyncIterator: (t<'yield, 'return, 'next>) => Stdlib_AsyncIterator.t<

  /** `next(iterator)` advances `iterator` without sending a value back in. */
  let next: (t<'yield, 'return, 'next>) => promise<Stdlib_Iterator.result<'yield, 'return>>

  /** `forEach(iterator, f)` consumes all yielded values in `iterator` and runs `f` for each yielded value. */
  let forEach: (t<'yield, 'return, 'next>, 'yield => unit) => promise<unit>

  /** `ignore(iterator)` marks `iterator` as intentionally unused. */
  let ignore: (t<'yield, 'return, 'next>) => unit

}
