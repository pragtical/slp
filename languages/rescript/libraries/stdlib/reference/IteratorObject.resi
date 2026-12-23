/** Use `IteratorObject` from the ReScript standard library. */
module IteratorObject: {

  /** `asIterator(iteratorObject)` views `iteratorObject` as a bare `Iterator.t`. */
  let asIterator: (t<'yield, 'return, 'next>) => Stdlib_Iterator.t<'yield, 'return, 'next> =

  /** `asIterable(iteratorObject)` views `iteratorObject` as an `Iterable.t`. */
  let asIterable: (t<'yield, 'return, 'next>) => Stdlib_Iterable.t<'yield>

  /** `next(iteratorObject)` advances `iteratorObject` without sending a value back in. */
  let next: (t<'yield, 'return, 'next>) => Stdlib_Iterator.result<'yield, 'return>

  /** `nextValue(iteratorObject, value)` advances `iteratorObject`, sending `value` back into it. */
  let nextValue: (t<'yield, 'return, 'next>, 'next) => Stdlib_Iterator.result<'yield, 'return>

  /** `toArray(iteratorObject)` consumes `iteratorObject` and returns its yielded values as an array. */
  let toArray: (t<'yield, 'return, 'next>) => array<'yield>

  /** `toArrayWithMapper(iteratorObject, mapper)` consumes `iteratorObject`, applies `mapper` to each yielded value, and returns the mapped values as an array. */
  let toArrayWithMapper: (t<'yield, 'return, 'next>, 'yield => 'mapped) => array<'mapped> =

  /** `forEach(iteratorObject, f)` consumes `iteratorObject` and runs `f` for each yielded value. */
  let forEach: (t<'yield, 'return, 'next>, 'yield => unit) => unit

  /** `ignore(iteratorObject)` marks `iteratorObject` as intentionally unused. */
  let ignore: (t<'yield, 'return, 'next>) => unit

  /** `drop(iteratorObject, count)` returns a new iterator helper that skips the first `count` yielded values. */
  let drop: (t<'yield, 'return, 'next>, int) => t<'yield, unit, unknown>

  /** `every(iteratorObject, predicate)` returns `true` if `predicate` is true for every yielded value. */
  let every: (t<'yield, 'return, 'next>, 'yield => bool) => bool

  /** `filter(iteratorObject, predicate)` returns a new iterator helper containing only the yielded values that satisfy `predicate`. */
  let filter: (t<'yield, 'return, 'next>, 'yield => bool) => t<'yield, unit, unknown>

  /** `find(iteratorObject, predicate)` returns the first yielded value that satisfies `predicate`, or `None` if nothing matches. */
  let find: (t<'yield, 'return, 'next>, 'yield => bool) => option<'yield>

  /** `map(iteratorObject, f)` returns a new iterator helper whose yielded values are produced by applying `f`. */
  let map: (t<'yield, 'return, 'next>, 'yield => 'mapped) => t<'mapped, unit, unknown>

  /** `some(iteratorObject, predicate)` returns `true` if at least one yielded value satisfies `predicate`. */
  let some: (t<'yield, 'return, 'next>, 'yield => bool) => bool

  /** `take(iteratorObject, count)` returns a new iterator helper that yields at most `count` values. */
  let take: (t<'yield, 'return, 'next>, int) => t<'yield, unit, unknown>

}
