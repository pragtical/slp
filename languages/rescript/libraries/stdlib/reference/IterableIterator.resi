/** Use `IterableIterator` from the ReScript standard library. */
module IterableIterator: {

  /** `make(nextFn)` creates an iterable iterator from a function returning the next result. */
  let make: (unit => Stdlib_Iterator.result<'yield, 'return>) => t<'yield, 'return, unit>

  /** `asIterator(value)` views an iterable iterator as an `Iterator.t`. */
  let asIterator: (t<'yield, 'return, 'next>) => Stdlib_Iterator.t<'yield, 'return, 'next> =

  /** `asIterable(value)` views an iterable iterator as an `Iterable.t`. */
  let asIterable: (t<'yield, 'return, 'next>) => Stdlib_Iterable.t<'yield>

  /** `next(iterator)` advances `iterator` without sending a value back in. */
  let next: (t<'yield, 'return, 'next>) => Stdlib_Iterator.result<'yield, 'return>

  /** `nextValue(iterator, value)` advances `iterator`, sending `value` back into it. */
  let nextValue: (t<'yield, 'return, 'next>, 'next) => Stdlib_Iterator.result<'yield, 'return>

  /** `toArrayWithMapper(iterator, mapper)` consumes `iterator`, applies `mapper` to each yielded value, and returns the mapped values as an array. */
  let toArrayWithMapper: (t<'yield, 'return, 'next>, 'yield => 'mapped) => array<'mapped> =

  /** `ignore(iterator)` marks `iterator` as intentionally unused. */
  let ignore: (t<'yield, 'return, 'next>) => unit

}
