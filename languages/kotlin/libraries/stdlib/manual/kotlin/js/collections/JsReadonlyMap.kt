package kotlin.js.collections

/** Exposes the TypeScript ReadonlyMap to Kotlin. */
interface JsReadonlyMap<K, out V> {
}

/** Use `JsReadonlyMap<K, V>.toMap()` to obtain `Map<K, V>`.
 * @see kotlin.js.collections.toMap */
fun <K, V> JsReadonlyMap<K, V>.toMap(): Map<K, V>

/** Use `JsReadonlyMap<K, V>.toMutableMap()` to obtain `MutableMap<K, V>`.
 * @see kotlin.js.collections.toMutableMap */
fun <K, V> JsReadonlyMap<K, V>.toMutableMap(): MutableMap<K, V>
