/** Use `Nullable` from the ReScript standard library. */
module Nullable: {

  /** `isNullable(a)` returns `true` if `a` is null or undefined, `false` otherwise. */
  let isNullable: (t<'a>) => bool

  /** Creates a new nullable value from the provided value. This means the compiler will enforce null checks for the new value. */
  let make: ('a) => t<'a>

  /** Test two nullable values. Supply a predicate for comparing two present values, such as `Int.equal`. */
  let equal: (t<'a>, t<'b>, ('a, 'b) => bool) => bool

  /** Order two nullable values. Pass a comparison function such as `Int.compare` for non-null payloads. */
  let compare: (t<'a>, t<'b>, ('a, 'b) => Stdlib_Ordering.t) => Stdlib_Ordering.t

  /** Converts a nullable value into an option, so it can be pattern matched on. Will convert both `null` and `undefined` to `None`, and a present value to `Some(value)`. */
  let toOption: (t<'a>) => option<'a>

  /** Turns an `option` into a `Nullable.t`. `None` compiles to `undefined` and after running `Nullable.fromOption` on it, it will continue to be `undefined`. */
  let fromOption: (option<'a>) => t<'a>

  /** `getOr(value, default)` returns `value` if not `null` or `undefined`, otherwise return `default`. */
  let getOr: (t<'a>, 'a) => 'a

  /** `getOrThrow(value)` throws an exception if `null` or `undefined`, otherwise returns the value. */
  let getOrThrow: (t<'a>) => 'a

  /** `getUnsafe(value)` returns `value`. */
  let getUnsafe: (t<'a>) => 'a

  /** `forEach(value, f)` call `f` on `value`. if `value` is not `null` or `undefined`, then if calls `f`, otherwise returns `unit`. */
  let forEach: (t<'a>, 'a => unit) => unit

  /** `map(value, f)` returns `f(value)` if `value` is not `null` or `undefined`, otherwise returns `value` unchanged. */
  let map: (t<'a>, 'a => 'b) => t<'b>

  /** `mapOr(value, default, f)` returns `f(value)` if `value` is not `null` or `undefined`, otherwise returns `default`. */
  let mapOr: (t<'a>, 'b, 'a => 'b) => 'b

  /** `flatMap(value, f)` returns `f(value)` if `value` is not `null` or `undefined`, otherwise returns `value` unchanged. */
  let flatMap: (t<'a>, 'a => t<'b>) => t<'b>

  /** `ignore(nullable)` ignores the provided nullable and returns unit. */
  let ignore: (t<'a>) => unit

}
