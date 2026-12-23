package kotlin.js.collections

/** Exposes the TypeScript ReadonlyArray to Kotlin. */
interface JsReadonlyArray<out E> {
}

/** Use `JsReadonlyArray<E>.toList()` to obtain `List<E>`.
 * @see kotlin.js.collections.toList */
fun <E> JsReadonlyArray<E>.toList(): List<E>

/** Use `JsReadonlyArray<E>.toMutableList()` to obtain `MutableList<E>`.
 * @see kotlin.js.collections.toMutableList */
fun <E> JsReadonlyArray<E>.toMutableList(): MutableList<E>
