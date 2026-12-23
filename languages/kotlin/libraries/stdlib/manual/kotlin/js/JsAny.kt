package kotlin.js

/** Any JavaScript value except null or undefined */
typealias JsAny = Any

/** For a Dynamic value caught in JS, returns the corresponding Throwable if it was thrown from Kotlin, or null otherwise.
 * @see kotlin.js.toThrowableOrNull */
fun JsAny.toThrowableOrNull(): Throwable?

/** Use `JsAny.unsafeCast()` to obtain `T`.
 * @see kotlin.js.unsafeCast */
fun <T : JsAny> JsAny.unsafeCast(): T
