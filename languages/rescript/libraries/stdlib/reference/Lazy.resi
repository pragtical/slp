/** Use `Lazy` from the ReScript standard library. */
module Lazy: {

  /** `Lazy.make(f)` creates a lazy value from `f` which is the computation to be deferred of type `unit => 'a`. The function returns a lazy value of type `Lazy.t<'a>`. The computation is not executed until the lazy value is accessed. */
  let make: (unit => 'a) => t<'a>

  /** `Lazy.get(x)` forces the suspension `x` and returns its result. If `x` has already been forced, `Lazy.get(x)` returns the same value again without recomputing it. If it threw an exception, the same exception is thrown again. Throw `Undefined` if the forcing of `x` tries to force `x` itself recursively. This is a runtime error. */
  let get: (t<'a>) => 'a

  /** `Lazy.isEvaluated(x)` returns `true` if the suspension `x` has already been forced and did not throw an exception. Otherwise, it returns `false`. This is useful for checking if a lazy value has been computed before accessing it. */
  let isEvaluated: (t<'a>) => bool

  /** `ignore(lazyValue)` ignores the provided lazy value and returns unit. */
  let ignore: (t<'a>) => unit

}
