/** Use `Option` from the ReScript standard library. */
module Option: {

  /** `filter(opt, f)` applies `f` to `opt`, if `f` returns `true`, then it returns `Some(value)`, otherwise returns `None`. */
  let filter: (option<'a>, 'a => bool) => option<'a>

  /** `forEach(opt, f)` call `f` on `opt`. if `opt` is `Some(value)`, then if calls `f`, otherwise returns `unit`. */
  let forEach: (option<'a>, 'a => unit) => unit

  /** `getOrThrow(opt, ~message=?)` returns `value` if `opt` is `Some(value)`, otherwise throws an exception with the message provided, or a generic message if no message was provided. */
  let getOrThrow: (option<'a>, ~message: string=?) => 'a

  /** `getUnsafe(opt)` returns `value` if `opt` is `Some(value)`, otherwise `undefined`. */
  let getUnsafe: (option<'a>) => 'a

  /** `mapOr(opt, default, f)` returns `f(value)` if `opt` is `Some(value)`, otherwise `default`. */
  let mapOr: (option<'a>, 'b, 'a => 'b) => 'b

  /** `map(opt, f)` returns `Some(f(value))` if `opt` is `Some(value)`, otherwise `None`. */
  let map: (option<'a>, 'a => 'b) => option<'b>

  /** `flatMap(opt, f)` returns `f(value)` if `opt` is `Some(value)`, otherwise `None`. */
  let flatMap: (option<'a>, 'a => option<'b>) => option<'b>

  /** `getOr(opt, default)` returns `value` if `opt` is `Some(value)`, otherwise `default`. */
  let getOr: (option<'a>, 'a) => 'a

  /** `orElse(opt1, opt2)` returns `opt2` if `opt1` is `None`, otherwise `opt1`. */
  let orElse: (option<'a>, option<'a>) => option<'a>

  /** `isSome(opt)` returns `true` if `opt` is `Some(value)`, otherwise returns `false`. */
  let isSome: (option<'a>) => bool

  /** `isNone(opt)` returns `true` if `opt` is `None`, false otherwise. */
  let isNone: (option<'a>) => bool

  /** `equal(opt1, opt2, f)` evaluates two optional values for equality with respect to a predicate function `f`. If both `opt1` and `opt2` are `None`, returns `true`. If one of the arguments is `Some(value)` and the other is `None`, returns `false`. If arguments are `Some(value1)` and `Some(value2)`, returns the result of `f(value1, value2)`, the predicate function `f` must return a bool. */
  let equal: (option<'a>, option<'b>, ('a, 'b) => bool) => bool

  /** `compare(opt1, opt2, f)` compares two optional values with respect to given `f`. */
  let compare: (option<'a>, option<'b>, ('a, 'b) => Stdlib_Ordering.t) => Stdlib_Ordering.t

  /** `all(options)` returns an option of array if all options are Some, otherwise returns None. */
  let all: (array<option<'a>>) => option<array<'a>>

  /** `all2((o1, o2))`. Like `all()`, but with a fixed size tuple of 2 */
  let all2: ((option<'a>, option<'b>)) => option<('a, 'b)>

  /** `all3((o1, o2, o3))`. Like `all()`, but with a fixed size tuple of 3 */
  let all3: ((option<'a>, option<'b>, option<'c>)) => option<('a, 'b, 'c)>

  /** `all4((o1, o2, o3, o4))`. Like `all()`, but with a fixed size tuple of 4 */
  let all4: ((option<'a>, option<'b>, option<'c>, option<'d>)) => option<('a, 'b, 'c, 'd)>

  /** `all5((o1, o2, o3, o4, o5))`. Like `all()`, but with a fixed size tuple of 5 */
  let all5: ((option<'a>, option<'b>, option<'c>, option<'d>, option<'e>)) => option<(

  /** `all6((o1, o2, o3, o4, o5, o6))`. Like `all()`, but with a fixed size tuple of 6 */
  let all6: ((option<'a>, option<'b>, option<'c>, option<'d>, option<'e>, option<'f>)) => option<(

  /** `ignore(option)` ignores the provided option and returns unit. */
  let ignore: (option<'a>) => unit

}
