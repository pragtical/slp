/** Use `Map` from the ReScript standard library. */
module Map: {

  /** `asIterable(map)` views `map` as an `Iterable.t` of key/value pairs. */
  let asIterable: (t<'k, 'v>) => Stdlib_Iterable.t<('k, 'v)>

  /** Creates a new, mutable JavaScript `Map`. A `Map` can have any values as both keys and values. */
  let make: (unit) => t<'k, 'v>

  /** Turns an array of key/value pairs into a Map. */
  let fromArray: (array<('k, 'v)>) => t<'k, 'v>

  /** Turns an iterable in the shape of `('key, 'value)` into a `Map`. */
  let fromIterable: (Stdlib_Iterable.t<('k, 'v)>) => t<'k, 'v>

  /** Returns the size, the number of key/value pairs, of the map. */
  let size: (t<'k, 'v>) => int

  /** `isEmpty(map)` returns `true` if the map has no key/value pairs, `false` otherwise. */
  let isEmpty: (t<'k, 'v>) => bool

  /** Clears all entries in the map. */
  let clear: (t<'k, 'v>) => unit

  /** Iterates through all values of the map. */
  let forEach: (t<'k, 'v>, 'v => unit) => unit

  /** Iterates through all values of the map, including the key for each value. */
  let forEachWithKey: (t<'k, 'v>, ('v, 'k) => unit) => unit

  /** Returns the value for a key, if a value exists at that key. */
  let get: (t<'k, 'v>, 'k) => option<'v>

  /** Checks whether the map has a specific key. */
  let has: (t<'k, 'v>, 'k) => bool

  /** Sets the provided `value` to the provided `key`. */
  let set: (t<'k, 'v>, 'k, 'v) => unit

  /** Deletes the provided `key` and its value from the map. Returns a `bool` for whether the key existed, and was deleted. */
  let delete: (t<'k, 'v>, 'k) => bool

  /** Returns an iterator that holds all keys of the map. */
  let keys: (t<'k, 'v>) => Stdlib_IteratorObject.t<'k, unit, unknown>

  /** Returns an iterator that holds all values of the map. */
  let values: (t<'k, 'v>) => Stdlib_IteratorObject.t<'v, unit, unknown>

  /** Returns an iterator that holds all entries of the map. An entry is represented as a tuple of `('key, 'value)`, */
  let entries: (t<'k, 'v>) => Stdlib_IteratorObject.t<('k, 'v), unit, unknown>

  /** `ignore(map)` ignores the provided map and returns unit. */
  let ignore: (t<'k, 'v>) => unit

}
