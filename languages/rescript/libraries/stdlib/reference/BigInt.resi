/** Use `BigInt` from the ReScript standard library. */
module BigInt: {

  /** `asIntN(~width, bigint)` returns a bigint value truncated to the given number of bits as a signed integer. */
  let asIntN: (~width: int, bigint) => bigint

  /** `asUintN(~width, bigint)` returns a bigint value truncated to the given number of bits as an unsigned integer. */
  let asUintN: (~width: int, bigint) => bigint

  /** Parses the given `string` into a `bigint` using JavaScript semantics. Return the number as a `bigint` if successfully parsed. Throws a syntax exception otherwise. */
  let fromStringOrThrow: (string) => bigint

  /** Parses the given `string` into a `bigint` using JavaScript semantics. Returns `Some(bigint)` if the string can be parsed, `None` otherwise. */
  let fromString: (string) => option<bigint>

  /** `fromInt(int)` converts an `int` to a `bigint`. */
  let fromInt: (int) => bigint

  /** Converts a `float` to a `bigint` using JavaScript semantics. Throws an exception if the float is not an integer or is infinite/NaN. */
  let fromFloatOrThrow: (float) => bigint

  /** `fromFloat(float)` converts a `float` to a `bigint` using JavaScript semantics. Returns `Some(bigint)` if the float is a valid `bigint`, `None` otherwise. */
  let fromFloat: (float) => option<bigint>

  /** Formats a `bigint` as a string. Return a `string` representing the given value. See [`toString`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/Number/toString) on MDN. */
  let toString: (bigint, ~radix: int=?) => string

  /** Returns a string with a language-sensitive representation of this BigInt value. */
  let toLocaleString: (bigint) => string

  /** `toFloat(bigint)` converts a `bigint` to a `float`. */
  let toFloat: (bigint) => float

  /** `toInt(bigint)` converts a `bigint` to an `int`. */
  let toInt: (bigint) => int

  /** `add(a, b)` calculates the sum of two bigints. */
  let add: (bigint, bigint) => bigint

  /** `sub(a, b)` calculates the difference of two bigints. */
  let sub: (bigint, bigint) => bigint

  /** `mul(a, b)` calculates the product of two bigints. */
  let mul: (bigint, bigint) => bigint

  /** `div(a, b)` calculates the quotient of two bigints. */
  let div: (bigint, bigint) => bigint

  /** `mod(a, b)` calculates the remainder of dividing two bigints. */
  let mod: (bigint, bigint) => bigint

  /** `bitwiseAnd(a, b)` calculates the bitwise AND of two bigints. */
  let bitwiseAnd: (bigint, bigint) => bigint

  /** `bitwiseOr(a, b)` calculates the bitwise OR of two bigints. */
  let bitwiseOr: (bigint, bigint) => bigint

  /** `bitwiseXor(a, b)` calculates the bitwise XOR of two bigints. */
  let bitwiseXor: (bigint, bigint) => bigint

  /** `bitwiseNot(bigint)` calculates the bitwise NOT of a bigint. */
  let bitwiseNot: (bigint) => bigint

  /** `shiftLeft(bigint, amount)` calculates the shifted value of a bigint by `amount` bits to the left. */
  let shiftLeft: (bigint, bigint) => bigint

  /** `shiftRight(bigint, amount)` calculates the shifted value of a bigint by `amount` bits to the right. */
  let shiftRight: (bigint, bigint) => bigint

  /** `ignore(bigint)` ignores the provided bigint and returns unit. */
  let ignore: (bigint) => unit

}
