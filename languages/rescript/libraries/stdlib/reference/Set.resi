/** Use `Set` from the ReScript standard library. */
module Set: {

  /** `asIterable(set)` views `set` as an `Iterable.t`. */
  let asIterable: (t<'a>) => Stdlib_Iterable.t<'a>

  /** Creates a new, mutable JavaScript `Set`. A `Set` is a collection of unique values. */
  let make: (unit) => t<'a>

  /** Turns an array of values into a Set. Meaning only unique values are preserved. */
  let fromArray: (array<'a>) => t<'a>

  /** Turns an iterable into a `Set`. */
  let fromIterable: (Stdlib_Iterable.t<'a>) => t<'a>

  /** Returns the size, the number of unique values, of the set. */
  let size: (t<'a>) => int

  /** `isEmpty(set)` returns `true` if the set has no values, `false` otherwise. */
  let isEmpty: (t<'a>) => bool

  /** Clears all entries in the set. */
  let clear: (t<'a>) => unit

  /** Adds a new value to the set. */
  let add: (t<'a>, 'a) => unit

  /** Deletes the provided `value` from the set. Returns a `bool` for whether the value existed, and was deleted. */
  let delete: (t<'a>, 'a) => bool

  /** Checks whether the set has a specific value. */
  let has: (t<'a>, 'a) => bool

  /** Iterates through all values of the set. */
  let forEach: (t<'a>, 'a => unit) => unit

  /** Returns an iterator that holds all values of the set. */
  let values: (t<'a>) => Stdlib_IteratorObject.t<'a, unit, unknown>

  /** Returns a new set with the values of the set that are not in the other set. */
  let difference: (t<'a>, t<'a>) => t<'a>

  /** Returns a new set with the values containing the values which are in either the set, but not in both. */
  let symmetricDifference: (t<'a>, t<'a>) => t<'a>

  /** Returns a new set with the values containing the values which are in both the set and the other set. */
  let intersection: (t<'a>, t<'a>) => t<'a>

  /** Returns a bool indicating if this set has no elements in common with the given set. */
  let isDisjointFrom: (t<'a>, t<'a>) => bool

  /** Returns a bool indicating if the all values in the set are in the given set. */
  let isSubsetOf: (t<'a>, t<'a>) => bool

  /** Returns a bool indicating if the all values in the given set are in the set. */
  let isSupersetOf: (t<'a>, t<'a>) => bool

  /** Returns a new set with the values of the set that are in both the set and the other set. */
  let union: (t<'a>, t<'a>) => t<'a>

  /** `toArray(set)` returns an array of all values of the set. */
  let toArray: (t<'a>) => array<'a>

  /** `ignore(set)` ignores the provided set and returns unit. */
  let ignore: (t<'a>) => unit

}
