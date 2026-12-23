/** Use `Result` from the ReScript standard library. */
module Result: {

  /** `getOrThrow(res, ~message=?)` returns `n` if `res` is `Ok(n)`, otherwise throws an exception with the message provided, or a generic message if no message was provided. */
  let getOrThrow: (result<'a, 'b>, ~message: string=?) => 'a

  /** `mapOr(res, default, f)`: When res is `Ok(n)`, returns `f(n)`, otherwise `default`. */
  let mapOr: (result<'a, 'c>, 'b, 'a => 'b) => 'b

  /** `map(res, f)`: When res is `Ok(n)`, returns `Ok(f(n))`. Otherwise returns res unchanged. Function `f` takes a value of the same type as `n` and returns an ordinary value. */
  let map: (result<'a, 'c>, 'a => 'b) => result<'b, 'c>

  /** `flatMap(res, f)`: When res is `Ok(n)`, returns `f(n)`. Otherwise, returns res unchanged. Function `f` takes a value of the same type as `n` and returns a `Result`. */
  let flatMap: (result<'a, 'c>, 'a => result<'b, 'c>) => result<'b, 'c>

  /** `getOr(res, defaultValue)`: If `res` is `Ok(n)`, returns `n`, otherwise `default` */
  let getOr: (result<'a, 'b>, 'a) => 'a

  /** `isOk(res)`: Returns `true` if `res` is of the form `Ok(n)`, `false` if it is the `Error(e)` variant. */
  let isOk: (result<'a, 'b>) => bool

  /** `isError(res)`: Returns `true` if `res` is of the form `Error(e)`, `false` if it is the `Ok(n)` variant. */
  let isError: (result<'a, 'b>) => bool

  /** `equal(res1, res2, eqOk, eqError)`: Determine if two `Result` variables are equal with respect to equality functions. If `res1` and `res2` are of the form `Ok(n)` and `Ok(m)`, return the result of `eqOk(n, m)`. If one of `res1` and `res2` are of the form `Error(e)`, return false If both `res1` and `res2` are of the form `Error(e)`, return the result of `eqError(e1, e2)`. */
  let equal: (result<'a, 'c>, result<'b, 'd>, ('a, 'b) => bool, ('c, 'd) => bool) => bool

  /** `forEach(res, f)` runs the provided function `f` on the `Ok` value. If `res` is `Error`, nothing happens. */
  let forEach: (result<'a, 'b>, 'a => unit) => unit

  /** `mapError(r, f)` generates a new `result` by applying the function `f` to the `Error` value. If the source is `Ok`, return it as-is. */
  let mapError: (result<'a, 'b>, 'b => 'c) => result<'a, 'c>

  /** `all(results)` returns a result of array if all options are Ok, otherwise returns Error. ## Examples ```rescript Result.all([Ok(1), Ok(2), Ok(3)]) == Ok([1, 2, 3]) Result.all([Ok(1), Error(1)]) == Error(1) ``` */
  let all: (array<result<'a, 'b>>) => result<array<'a>, 'b>

  /** `all2((r1, r2))`. Like `all()`, but with a fixed size tuple of 2 */
  let all2: ((result<'r1, 'e>, result<'r2, 'e>)) => result<('r1, 'r2), 'e>

  /** `all3((r1, r2, r3))`. Like `all()`, but with a fixed size tuple of 2 */
  let all3: ((result<'r1, 'e>, result<'r2, 'e>, result<'r3, 'e>)) => result<('r1, 'r2, 'r3), 'e>

  /** `all4((r1, r2, r3, r4))`. Like `all()`, but with a fixed size tuple of 2 */
  let all4: ((result<'r1, 'e>, result<'r2, 'e>, result<'r3, 'e>, result<'r4, 'e>)) => result<

  /** `ignore(result)` ignores the provided result and returns unit. */
  let ignore: (result<'res, 'err>) => unit

}
