/** Use `JsError` from the ReScript standard library. */
module JsError: {

  /** `stack(error)` retrieves the `stack` property of the error, if it exists. The stack is a list of what functions were called, and what files they are defined in, prior to the error happening. */
  let stack: (t) => option<string>

  /** `message(error)` retrieves the `message` property of the error. */
  let message: (t) => string

  /** `name(error)` retrieves the `name` property of the error. */
  let name: (t) => string

  /** `fileName(error)` retrieves the `fileName` property of the error, if it exists. */
  let fileName: (t) => option<string>

  /** `make(message)` creates a new error, setting its `message` to the provided value. */
  let make: (string) => t

  /** Creates a new `EvalError` with the provided `message`. */
  let make: (string) => t

  /** Creates a new `EvalError` with the provided `message` and throws it. */
  let throwWithMessage: (string) => 'a

  /** Creates a new `RangeError` with the provided `message`. */
  let make: (string) => t

  /** Creates a new `RangeError` with the provided `message` and throws it. `JsError.RangeError.throwWithMessage("message")` is equivalent to `JsError.RangeError.make("message")->JsError.throw`. */
  let throwWithMessage: (string) => 'a

  /** Creates a new `ReferenceError` with the provided `message`. */
  let make: (string) => t

  /** Creates a new `ReferenceError` with the provided `message` and throws it. */
  let throwWithMessage: (string) => 'a

  /** Creates a new `SyntaxError` with the provided `message`. */
  let make: (string) => t

  /** Creates a new `SyntaxError` with the provided `message` and throws it. `JsError.SyntaxError.throwWithMessage("message")` is equivalent to `JsError.SyntaxError.make("message")->JsError.throw`. See [`SyntaxError`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/SyntaxError) on MDN. */
  let throwWithMessage: (string) => 'a

  /** Creates a new `TypeError` with the provided `message`. */
  let make: (string) => t

  /** Creates a new `TypeError` with the provided `message` and throws it. */
  let throwWithMessage: (string) => 'a

  /** Creates a new `URIError` with the provided `message`. */
  let make: (string) => t

  /** Creates a new `URIError` with the provided `message` and throws it. */
  let throwWithMessage: (string) => 'a

  /** Throws the given error, terminating execution unless caught by a surrounding try/catch block. */
  let throw: (t) => 'a

  /** Creates a new `Error` with the provided `message` and throws it. */
  let throwWithMessage: (string) => 'a

  /** Throws a panic exception with the given message. */
  let panic: (string) => 'a

  /** Casts a `JsError.t` to a `JsExn.t`. */
  let toJsExn: (t) => Stdlib_JsExn.t

  /** `ignore(error)` ignores the provided error and returns unit. */
  let ignore: (t) => unit

}
