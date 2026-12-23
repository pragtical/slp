package kotlin.js

/** Reinterprets this value as a value of the /docs/reference/dynamic-type.html.
 * @see kotlin.js.asDynamic */
fun Any?.asDynamic(): dynamic

/** If value is a subtype of JsAny, use JsAny instead. Otherwise, use toJsReference
 * @see kotlin.js.asDynamic */
fun Any.asDynamic(): JsAny

/** Reinterprets this value as a value of the specified type T without any actual type checking.
 * @see kotlin.js.unsafeCast */
fun <T> Any?.unsafeCast(): T
