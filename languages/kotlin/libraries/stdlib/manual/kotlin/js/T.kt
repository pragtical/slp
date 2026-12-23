package kotlin.js

/** Use `T.toJsReference()` to obtain `JsReference<T>`.
 * @see kotlin.js.toJsReference */
fun <T : Any> T.toJsReference(): JsReference<T>
