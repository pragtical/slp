/** Use `Bool` from the ReScript standard library. */
module Bool: {

  /** Converts a boolean to a string. */
  let toString: (bool) => string

  /** Converts a string to a boolean. */
  let fromString: (string) => option<bool>

  /** Converts a string to a boolean. Throws an `Invalid_argument` exception if the string is not a valid boolean. */
  let fromStringOrThrow: (string) => bool

  /** Compares two booleans, returns an `Ordering.t` value. */
  let compare: (bool, bool) => Stdlib_Ordering.t

  /** Checks if two booleans are equal and have the same value. */
  let equal: (bool, bool) => bool

  /** `ignore(bool)` ignores the provided boolean and returns unit. */
  let ignore: (bool) => unit

}
