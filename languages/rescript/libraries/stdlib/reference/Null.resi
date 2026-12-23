/** Use `Null` from the ReScript standard library. */
module Null: {

  /** Converts a `Null.t` into a `Nullable.t`. */
  let asNullable: (t<'a>) => Stdlib_Nullable.t<'a>

  /** Creates a new `Null.t` from the provided value. This means the compiler will enforce null checks for the new value. */
  let make: ('a) => t<'a>

  /** `equal(a, b, eq)` checks if `a` and `b` are equal. If both are `Null.Value`, it will use function `eq` to check if the values are equal. */
  let equal: (t<'a>, t<'b>, ('a, 'b) => bool) => bool

  /** `compare(a, b, cmp)` compares `a` and `b`. If both are `Null.Value`, it will use function `cmp` to compare the values. */
  let compare: (t<'a>, t<'b>, ('a, 'b) => Stdlib_Ordering.t) => Stdlib_Ordering.t

  /** Converts a nullable value into an option, so it can be pattern matched on. Will convert `null` to `None`, and a present value to `Some(value)`. */
  let toOption: (t<'a>) => option<'a>

  /** Turns an `option` into a `Null.t`. `None` will be converted to `null`. `None` compiles to `undefined`, but after calling `Null.fromOption`, the result will be `null` instead of `undefined`. */
  let fromOption: (option<'a>) => t<'a>

  /** `getOr(value, default)` returns `value` if not `null`, otherwise return `default`. */
  let getOr: (t<'a>, 'a) => 'a

  /** `getOrThrow(value)` throws an exception if `null`, otherwise returns the value. */
  let getOrThrow: (t<'a>) => 'a

  /** `getUnsafe(value)` returns `value`. */
  let getUnsafe: (t<'a>) => 'a

  /** `forEach(value, f)` call `f` on `value`. if `value` is not `null`, then if calls `f`, otherwise returns `unit`. */
  let forEach: (t<'a>, 'a => unit) => unit

  /** `map(value, f)` returns `f(value)` if `value` is not `null`, otherwise returns `value` unchanged. */
  let map: (t<'a>, 'a => 'b) => t<'b>

  /** `mapOr(value, default, f)` returns `f(value)` if `value` is not `null`, otherwise returns `default`. */
  let mapOr: (t<'a>, 'b, 'a => 'b) => 'b

  /** `flatMap(value, f)` returns `f(value)` if `value` is not `null`, otherwise returns `value` unchanged. */
  let flatMap: (t<'a>, 'a => t<'b>) => t<'b>

  /** `ignore(null)` ignores the provided null and returns unit. */
  let ignore: (t<'a>) => unit

}
