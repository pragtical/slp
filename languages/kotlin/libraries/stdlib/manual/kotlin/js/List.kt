package kotlin.js

/** Use `List<T>.toJsArray()` to obtain `JsArray<T>`.
 * @see kotlin.js.toJsArray */
fun <T> List<T>.toJsArray(): JsArray<T>

/** Returns a new JsArray containing all the elements of this List.
 * @see kotlin.js.toJsArray */
fun <T : JsAny?> List<T>.toJsArray(): JsArray<T>
