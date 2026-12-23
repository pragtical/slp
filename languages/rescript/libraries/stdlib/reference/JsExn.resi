/** Use `JsExn` from the ReScript standard library. */
module JsExn: {

  /** Represents a JS exception */
  let fromException: (exn) => option<t>

  /** `anyToExnInternal(obj)` will take any value `obj` and wrap it in a JsExn if given value is not an exn already. If `obj` is an exn, it will return `obj` without any changes. */
  let anyToExnInternal: ('a) => exn

  /** `stack(jsExn)` retrieves the `stack` property of the exception, if it exists. The stack is a list of what functions were called, and what files they are defined in, prior to the error happening. */
  let stack: (t) => option<string>

  /** `message(error)` retrieves the `message` property of the error, if it exists. */
  let message: (t) => option<string>

  /** `name(error)` retrieves the `name` property of the error, if it exists. */
  let name: (t) => option<string>

  /** `fileName(error)` retrieves the `fileName` property of the error, if it exists. */
  let fileName: (t) => option<string>

  /** Throws the given value, terminating execution unless caught by a surrounding try/catch block. */
  let throw: ('a) => 'b

  /** `ignore(jsExn)` ignores the provided JS exception and returns unit. */
  let ignore: (t) => unit

}
