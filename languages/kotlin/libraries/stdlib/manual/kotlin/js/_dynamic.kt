package kotlin.js

/** Allows to iterate this dynamic object in the following cases:
 * @see kotlin.js.iterator */
fun dynamic.iterator(): Iterator<dynamic>

/** Reinterprets this dynamic value as a value of the specified type T without any actual type checking.
 * @see kotlin.js.unsafeCast */
fun <T> dynamic.unsafeCast(): T
