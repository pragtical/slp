/** Use `AsyncIterator` from the ReScript standard library. */
module AsyncIterator: {

  /** Low-level raw JavaScript async iterator result shape. */
  let normalizeResult: (rawResult<'yield, 'return>) => result<'yield, 'return>

  /** `value(value)` creates a yielded iterator result. */
  let value: ('yield) => result<'yield, 'return>

  /** `done()` creates a completed iterator result with `unit` as the final value. */
  let done: (unit) => result<'yield, unit>

  /** `doneWithValue(value)` creates a completed iterator result with the provided final value. */
  let doneWithValue: ('return) => result<'yield, 'return>

  /** `nextRaw(asyncIterator)` advances `asyncIterator` and returns a promise for the raw JavaScript iterator result object. */
  let nextRaw: (t<'yield, 'return, 'next>) => promise<rawResult<'yield, 'return>>

  /** `next(asyncIterator)` advances `asyncIterator` without sending a value back in. */
  let next: (t<'yield, 'return, 'next>) => promise<result<'yield, 'return>>

  /** `nextValueRaw(asyncIterator, value)` advances `asyncIterator`, sends `value` back into it, and returns a promise for the raw JavaScript iterator result object. */
  let nextValueRaw: (t<'yield, 'return, 'next>, 'next) => promise<rawResult<'yield, 'return>>

  /** `nextValue(asyncIterator, value)` advances `asyncIterator`, sending `value` back into it. */
  let nextValue: (t<'yield, 'return, 'next>, 'next) => promise<result<'yield, 'return>>

  /** `forEach(asyncIterator, f)` consumes all yielded values in `asyncIterator` and runs `f` for each yielded value. */
  let forEach: (t<'yield, 'return, 'next>, 'yield => unit) => promise<unit>

  /** `make(nextFn)` creates an async iterator protocol object from a function returning the next result. */
  let make: (unit => promise<result<'yield, 'return>>) => t<'yield, 'return, unit>

  /** `ignore(asyncIterator)` marks `asyncIterator` as intentionally unused. */
  let ignore: (t<'yield, 'return, 'next>) => unit

}
