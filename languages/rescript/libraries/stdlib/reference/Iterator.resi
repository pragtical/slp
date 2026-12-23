/** Use `Iterator` from the ReScript standard library. */
module Iterator: {

  /** Low-level raw JavaScript iterator result shape. */
  let normalizeResult: (rawResult<'yield, 'return>) => result<'yield, 'return>

  /** `value(value)` creates a yielded iterator result. */
  let value: ('yield) => result<'yield, 'return>

  /** `done()` creates a completed iterator result with `unit` as the final value. */
  let done: (unit) => result<'yield, unit>

  /** `doneWithValue(value)` creates a completed iterator result with the provided final value. */
  let doneWithValue: ('return) => result<'yield, 'return>

  /** `nextRaw(iterator)` advances `iterator` and returns the raw JavaScript iterator result object. */
  let nextRaw: (t<'yield, 'return, 'next>) => rawResult<'yield, 'return>

  /** `next(iterator)` advances `iterator` without sending a value back in. */
  let next: (t<'yield, 'return, 'next>) => result<'yield, 'return>

  /** `nextValueRaw(iterator, value)` advances `iterator`, sending `value` back into it, and returns the raw JavaScript iterator result object. */
  let nextValueRaw: (t<'yield, 'return, 'next>, 'next) => rawResult<'yield, 'return>

  /** `nextValue(iterator, value)` advances `iterator`, sending `value` back into it. */
  let nextValue: (t<'yield, 'return, 'next>, 'next) => result<'yield, 'return>

  /** `make(nextFn)` creates a bare iterator protocol object from a function returning the next result. */
  let make: (unit => result<'yield, 'return>) => t<'yield, 'return, unit>

  /** `ignore(iterator)` marks `iterator` as intentionally unused. */
  let ignore: (t<'yield, 'return, 'next>) => unit

}
