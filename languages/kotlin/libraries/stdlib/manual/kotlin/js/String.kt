package kotlin.js

/** Use toJsString instead
 * @see kotlin.js.asDynamic */
fun String.asDynamic(): JsString

/** Use `String.toJsString()` to obtain `JsString`.
 * @see kotlin.js.toJsString */
fun String.toJsString(): JsString
