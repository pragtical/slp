/** Use `Int` from the ReScript standard library. */
module Int: {

  /** The largest positive number represented in JavaScript. See [`Number.MAX_VALUE`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/Number/MAX_VALUE) on MDN. */
  let equal: (int, int) => bool

  /** Order two integers. For example, `Int.compare(2, 5)` returns the ordering for a smaller first argument. */
  let compare: (int, int) => Stdlib_Ordering.t

  /** `toExponential(n, ~digits=?)` return a `string` representing the given value in exponential notation. `digits` specifies how many digits should appear after the decimal point. See [`Number.toExponential`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/Number/toExponential) */
  let toExponential: (int, ~digits: int=?) => string

  /** `toFixed(n, ~digits=?)` return a `string` representing the given value using fixed-point notation. `digits` specifies how many digits should appear after the decimal point. See [`Number.toFixed`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/Number/toFixed) on MDN. */
  let toFixed: (int, ~digits: int=?) => string

  /** `toPrecision(n, ~digits=?)` return a `string` representing the giver value with precision. `digits` specifies the number of significant digits. See [`Number.toPrecision`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/Number/toPrecision) on MDN. */
  let toPrecision: (int, ~digits: int=?) => string

  /** `toString(n, ~radix=?)` return a `string` representing the given value. `~radix` specifies the radix base to use for the formatted number. See [`Number.toString`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/Number/toString) on MDN. */
  let toString: (int, ~radix: int=?) => string

  /** `toLocaleString(n)` return a `string` with language-sensitive representing the given value. See [`Number.toLocaleString`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/Number/toLocaleString) on MDN. */
  let toLocaleString: (int) => string

  /** `toFloat(n)` return a `float` representing the given value. */
  let toFloat: (int) => float

  /** `fromFloat(n)` return an `int` representing the given value. The conversion is done by truncating the decimal part. */
  let fromFloat: (float) => int

  /** `fromString(str)` return an `option<int>` representing the given value `str`. Hexadecimal, binary and exponential notation is supported. */
  let fromString: (string) => option<int>

  /** `mod(n1, n2)` calculates the modulo (remainder after division) of two integers. */
  let mod: (int, int) => int

  /** `range(start, end, ~options=?)` returns an int array of the sequence of integers in the range `[start, end)`. That is, including `start` but excluding `end`. */
  let range: (int, int, ~options: rangeOptions=?) => array<int>

  /** `clamp(~min=?, ~max=?, value)` returns `value`, optionally bounded by `min` and `max`. */
  let clamp: (~min: int=?, ~max: int=?, int) => int

  /** `bitwiseAnd(n1, n2)` calculates the bitwise AND of two integers. */
  let bitwiseAnd: (int, int) => int

  /** `bitwiseOr(n1, n2)` calculates the bitwise OR of two integers. */
  let bitwiseOr: (int, int) => int

  /** `bigwiseXor(n1, n2)` calculates the bitwise XOR of two integers. */
  let bitwiseXor: (int, int) => int

  /** `bitwiseNot(n)` calculates the bitwise NOT of an integer. */
  let bitwiseNot: (int) => int

  /** `shiftLeft(n, length)` calculates the shifted value of an integer `n` by `length` bits to the left. */
  let shiftLeft: (int, int) => int

  /** `shiftRight(n, length)` calculates the shifted value of an integer `n` by `length` bits to the right. */
  let shiftRight: (int, int) => int

  /** `shiftRightUnsigned(n, length)` calculates the shifted value of an integer `n` by `length` bits to the right. Excess bits shifted off to the right are discarded, and zero bits are shifted in from the left. */
  let shiftRightUnsigned: (int, int) => int

  /** `ignore(int)` ignores the provided int and returns unit. */
  let ignore: (int) => unit

}
