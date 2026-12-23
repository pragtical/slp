/** Use `Float` from the ReScript standard library. */
module Float: {

  /** Checks if two floating point numbers are equal. */
  let equal: (float, float) => bool

  /** Compares two floating point numbers, returns an `Ordering.t` value. */
  let compare: (float, float) => Stdlib_Ordering.t

  /** `isNaN(v)` tests if the given `v` is `NaN`. See [`isNaN`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/Number/isNaN) on MDN. */
  let isNaN: (float) => bool

  /** `isFinite(v)` tests if the given `v` is finite. See [`isFinite`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/isFinite) on MDN. */
  let isFinite: (float) => bool

  /** `parseFloat(v)` parse the given `v` and returns a float. Leading whitespace in `v` is ignored. Returns `NaN` if `v` can't be parsed. Use \[`fromString`\] to ensure it returns a valid float and not `NaN`. See [`parseFloat`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/parseFloat) on MDN. */
  let parseFloat: (string) => float

  /** `parseInt(v, ~radix=?)` parse the given `v` and returns a float. Leading whitespace in this argument `v`is ignored. `radix` specifies the radix base to use for the formatted number. The value must be in the range \[2, 36\] (inclusive). Returns `NaN` if `v` can't be parsed and `radix` is smaller than 2 or bigger than 36. See [`parseInt`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/parseInt) on MDN. */
  let parseInt: ('a, ~radix: int=?) => float

  /** `toExponential(v, ~digits=?)` return a `string` representing the given value in exponential notation. `digits` specifies how many digits should appear after the decimal point. See [`Number.toExponential`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/Number/toExponential) on MDN. */
  let toExponential: (float, ~digits: int=?) => string

  /** `toFixed(v, ~digits=?)` return a `string` representing the given value using fixed-point notation. `digits` specifies how many digits should appear after the decimal point. See [`Number.toFixed`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/Number/toFixed) on MDN. */
  let toFixed: (float, ~digits: int=?) => string

  /** `toPrecision(v, ~digits=?)` return a `string` representing the giver value with precision. `digits` specifies the number of significant digits. See [`Number.toPrecision`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/Number/toPrecision) on MDN. */
  let toPrecision: (float, ~digits: int=?) => string

  /** `toString(v)` return a `string` representing the given value. See [`Number.toString`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/Number/toString) on MDN. */
  let toString: (float, ~radix: int=?) => string

  /** `toLocaleString(v)` return a `string` with language-sensitive representing the given value. See [`Number.toLocaleString`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/Number/toLocaleString) on MDN. */
  let toLocaleString: (float) => string

  /** `fromString(str)` return an `option<int>` representing the given value `str`. */
  let fromString: (string) => option<float>

  /** `toInt(v)` returns an int to given float `v`. */
  let toInt: (float) => int

  /** `fromInt(v)` returns a float to given int `v`. */
  let fromInt: (int) => float

  /** `mod(n1, n2)` calculates the modulo (remainder after division) of two floats. */
  let mod: (float, float) => float

  /** `clamp(~min=?, ~max=?, value)` returns `value`, optionally bounded by `min` and `max`. */
  let clamp: (~min: float=?, ~max: float=?, float) => float

  /** `ignore(float)` ignores the provided float and returns unit. */
  let ignore: (float) => unit

}
