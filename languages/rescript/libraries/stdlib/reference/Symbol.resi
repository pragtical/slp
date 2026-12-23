/** Use `Symbol` from the ReScript standard library. */
module Symbol: {

  /** `make(key)` */
  let make: (string) => t

  /** `getFor(key)` */
  let getFor: (string) => option<t>

  /** `keyFor(key)` */
  let keyFor: (t) => option<string>

  /** `description` */
  let description: (t) => option<string>

  /** `toString` */
  let toString: (t) => string

  /** `ignore(symbol)` ignores the provided symbol and returns unit. */
  let ignore: (t) => unit

}
