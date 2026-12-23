/** Use `Dict` from the ReScript standard library. */
module Dict: {

  /** `getUnsafe(dict, key)` Returns the `value` at the provided `key`. */
  let getUnsafe: (dict<'a>, string) => 'a

  /** Returns the value at the provided key, if it exists. Returns an option. */
  let get: (dict<'a>, string) => option<'a>

  /** `set(dictionary, key, value)` sets the value at the provided key to the provided value. */
  let set: (dict<'a>, string, 'a) => unit

  /** `delete(dictionary, key)` deletes the value at `key`, if it exists. */
  let delete: (dict<'a>, string) => unit

  /** `make()` creates a new, empty dictionary. */
  let make: (unit) => dict<'a>

  /** `fromArray(entries)` creates a new dictionary from the provided array of key/value pairs. */
  let fromArray: (array<(string, 'a)>) => dict<'a>

  /** `fromIterable(entries)` creates a new dictionary from the provided iterable of key/value pairs. */
  let fromIterable: (Stdlib_Iterable.t<(string, 'a)>) => dict<'a>

  /** `toArray(dictionary)` returns an array of all the key/value pairs of the dictionary. */
  let toArray: (dict<'a>) => array<(string, 'a)>

  /** `keysToArray(dictionary)` returns an array of all the keys of the dictionary. */
  let keysToArray: (dict<'a>) => array<string>

  /** `size(dictionary)` returns the number of key/value pairs in the dictionary. */
  let size: (dict<'a>) => int

  /** `isEmpty(dictionary)` returns `true` if the dictionary is empty (has no key/value pairs), `false` otherwise. */
  let isEmpty: (dict<'a>) => bool

  /** `valuesToArray(dictionary)` returns an array of all the values of the dictionary. */
  let valuesToArray: (dict<'a>) => array<'a>

  /** `assign(dictionary1, dictionary2)` [shallowly](https://developer.mozilla.org/en-US/docs/Glossary/Shallow_copy) merges dictionary2 into dictionary1, and returns dictionary1. */
  let assign: (dict<'a>, dict<'a>) => dict<'a>

  /** `assignMany(target, sources)` [shallowly](https://developer.mozilla.org/en-US/docs/Glossary/Shallow_copy) merges each dictionary in `sources` into `target`, and returns `target`. */
  let assignMany: (dict<'a>, array<dict<'a>>) => dict<'a>

  /** `concat(dictionary1, dictionary2)` [shallowly](https://developer.mozilla.org/en-US/docs/Glossary/Shallow_copy) merges `dictionary1` and `dictionary2` into a fresh dictionary, and returns the new dictionary. */
  let concat: (@as(json`{}`) _, dict<'a>, dict<'a>) => dict<'a>

  /** `concatMany(target, sources)` [shallowly](https://developer.mozilla.org/en-US/docs/Glossary/Shallow_copy) merges `target` and each dictionary in `sources` into a fresh dictionary, and returns the new dictionary. */
  let concatMany: (@as(json`{}`) _, dict<'a>, array<dict<'a>>) => dict<'a>

  /** `concatAll(dictionaries)` [shallowly](https://developer.mozilla.org/en-US/docs/Glossary/Shallow_copy) merges all dictionaries in `dictionaries` into a fresh dictionary, and returns the new dictionary. */
  let concatAll: (@as(json`{}`) _, array<dict<'a>>) => dict<'a>

  /** `copy(dictionary)` [shallowly copies](https://developer.mozilla.org/en-US/docs/Glossary/Shallow_copy) the provided dictionary to a new dictionary. */
  let copy: (@as(json`{}`) _, dict<'a>) => dict<'a>

  /** `forEach(dictionary, f)` iterates through all values of the dict. */
  let forEach: (dict<'a>, 'a => unit) => unit

  /** `forEachWithKey(dictionary, f)` iterates through all values of the dict, including the key for each value. */
  let forEachWithKey: (dict<'a>, ('a, string) => unit) => unit

  /** `mapValues(dictionary, f)` returns a new dictionary with the same keys, and `f` applied to each value in the original dictionary. */
  let mapValues: (dict<'a>, 'a => 'b) => dict<'b>

  /** `has(dictionary, "key")` returns true if the "key" is present in the dictionary. */
  let has: (dict<'a>, string) => bool

  /** `ignore(dict)` ignores the provided dict and returns unit. */
  let ignore: (dict<'a>) => unit

}
