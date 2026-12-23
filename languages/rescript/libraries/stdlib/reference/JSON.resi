/** Use `JSON` from the ReScript standard library. */
module JSON: {

  /** `parseOrThrow(string, ~reviver=?)` */
  let parseOrThrow: (string, ~reviver: (string, t) => t=?) => t

  /** `stringify(json, ~replacer=?, ~space=?)` */
  let stringify: (t, ~replacer: replacer=?, ~space: int=?) => string

  /** `stringifyAny(any, ~replacer=?, ~space=?)` */
  let stringifyAny: ('a, ~replacer: replacer=?, ~space: int=?) => option<string> =

  /** Returns a boolean as JSON. */
  let bool: (bool) => t

  /** Returns a string as JSON. */
  let string: (string) => t

  /** Returns an int as JSON. */
  let int: (int) => t

  /** Returns a float as JSON. */
  let float: (float) => t

  /** Returns a dict as a JSON object. */
  let object: (dict<t>) => t

  /** Returns an array as JSON. */
  let array: (array<t>) => t

  /** Returns an array of strings as a JSON object. */
  let stringArray: (array<string>) => t

  /** Returns an array of floats as a JSON object. */
  let floatArray: (array<float>) => t

  /** Returns an array of integers as a JSON object. */
  let intArray: (array<int>) => t

  /** Returns an array of booleans as a JSON object. */
  let boolArray: (array<bool>) => t

  /** Returns an array of objects as a JSON object. */
  let objectArray: (array<dict<t>>) => t

  /** Decodes a single JSON value. If the value is a bool, it will return `Some(bool)` - otherwise it will return `None`. */
  let bool: (t) => option<bool>

  /** Decodes a single JSON value. If the value is null, it will return `Some(Null.t)` - otherwise it will return `None`. */
  let null: (t) => option<Stdlib_Null.t<'a>>

  /** Decodes a single JSON value. If the value is a string, it will return `Some(string)` - otherwise it will return `None`. */
  let string: (t) => option<string>

  /** Decodes a single JSON value. If the value is a float, it will return `Some(float)` - otherwise it will return `None`. */
  let float: (t) => option<float>

  /** Decodes a single JSON value. If the value is an object, it will return `Some(dict)` - otherwise it will return `None`. */
  let object: (t) => option<dict<t>>

  /** Decodes a single JSON value. If the value is an array, it will return `Some(array)` - otherwise it will return `None`. */
  let array: (t) => option<array<t>>

  /** `ignore(json)` ignores the provided json and returns unit. */
  let ignore: (t) => unit

}
