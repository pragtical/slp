package kotlin.js

/** Use `Array<T>.toJsArray()` to obtain `JsArray<T>`.
 * @see kotlin.js.toJsArray */
fun <T> Array<T>.toJsArray(): JsArray<T>

/** Returns a new JsArray containing all the elements of this Array.
 * @see kotlin.js.toJsArray */
fun <T : JsAny?> Array<T>.toJsArray(): JsArray<T>
