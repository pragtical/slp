package kotlin.js

/** Use `JsReference<T>.get()` to obtain `T`.
 * @see kotlin.js.get */
fun <T : Any> JsReference<T>.get(): T

/** Use `JsReference` from `kotlin.js`. See the [Kotlin reference](https://kotlinlang.org/api/core/kotlin-stdlib/kotlin.js/-js-reference/index.html). */
interface JsReference<out T : Any> : Any> {
}
