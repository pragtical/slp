package kotlin.js.collections

/** Exposes the TypeScript ReadonlySet to Kotlin. */
interface JsReadonlySet<out E> {
}

/** Use `JsReadonlySet<E>.toMutableSet()` to obtain `MutableSet<E>`.
 * @see kotlin.js.collections.toMutableSet */
fun <E> JsReadonlySet<E>.toMutableSet(): MutableSet<E>

/** Use `JsReadonlySet<E>.toSet()` to obtain `Set<E>`.
 * @see kotlin.js.collections.toSet */
fun <E> JsReadonlySet<E>.toSet(): Set<E>
