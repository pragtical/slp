/** Use `Generator` from the ReScript standard library. */
module Generator: {

  /** `asIterator(generator)` views `generator` as an `Iterator.t`. */
  let asIterator: (t<'yield, 'return, 'next>) => Stdlib_Iterator.t<'yield, 'return, 'next> =

  /** `asIterable(generator)` views `generator` as an `Iterable.t`. */
  let asIterable: (t<'yield, 'return, 'next>) => Stdlib_Iterable.t<'yield>

  /** `asIteratorObject(generator)` views `generator` as an `IteratorObject.t`. */
  let asIteratorObject: (t<'yield, 'return, 'next>) => Stdlib_IteratorObject.t<

  /** `next(generator)` advances `generator` without sending a value back in. */
  let next: (t<'yield, 'return, 'next>) => Stdlib_Iterator.result<'yield, 'return>

  /** `nextValue(generator, value)` advances `generator`, sending `value` back into it. */
  let nextValue: (t<'yield, 'return, 'next>, 'next) => Stdlib_Iterator.result<'yield, 'return>

  /** `returnValue(generator, value)` completes `generator` with the final return `value`. */
  let returnValue: (t<'yield, 'return, 'next>, 'return) => Stdlib_Iterator.result<'yield, 'return>

  /** `throwError(generator, error)` throws `error` into `generator`. */
  let throwError: (t<'yield, 'return, 'next>, exn) => Stdlib_Iterator.result<'yield, 'return>

}
