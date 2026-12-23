package kotlin.js

/** A wrapper for an exception thrown by a JavaScript code. All exceptions thrown by JS code are signalled to Wasm code as JsException. */
typealias JsException = Throwable

/** the detail message string. */
val JsException.message: String?

/** Use `JsException.thrownValue` to obtain `JsAny?`. */
val JsException.thrownValue: JsAny?
