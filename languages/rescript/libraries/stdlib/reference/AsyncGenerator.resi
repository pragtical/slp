/** Use `AsyncGenerator` from the ReScript standard library. */
module AsyncGenerator: {

  /** `asAsyncIterable(generator)` views `generator` as an `AsyncIterable.t`. */
  let asAsyncIterable: (t<'yield, 'return, 'next>) => Stdlib_AsyncIterable.t<'yield>

  /** `asAsyncIterableIterator(generator)` views `generator` as an `AsyncIterableIterator.t`. */
  let asAsyncIterableIterator: (t<'yield, 'return, 'next>) => Stdlib_AsyncIterableIterator.t<

  /** `asAsyncIterator(generator)` views `generator` as an `AsyncIterator.t`. */
  let asAsyncIterator: (t<'yield, 'return, 'next>) => Stdlib_AsyncIterator.t<

  /** `next(generator)` advances `generator` without sending a value back in. */
  let next: (t<'yield, 'return, 'next>) => promise<Stdlib_AsyncIterator.result<'yield, 'return>>

}
