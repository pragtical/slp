package kotlin.js

/** Use `JsPromiseError.asJsException()` to obtain `Throwable`.
 * @see kotlin.js.asJsException */
fun JsPromiseError.asJsException(): Throwable

/** Use `JsPromiseError.asJsException()` to obtain `JsException`.
 * @see kotlin.js.asJsException */
fun JsPromiseError.asJsException(): JsException

/** Use `JsPromiseError` from `kotlin.js`. See the [Kotlin reference](https://kotlinlang.org/api/core/kotlin-stdlib/kotlin.js/-js-promise-error/index.html). */
typealias JsPromiseError = Throwable
