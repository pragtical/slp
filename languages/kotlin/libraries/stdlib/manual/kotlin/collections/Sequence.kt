package kotlin.collections

/** Returns a new map containing all key-value pairs from the given sequence of pairs.
 * @see kotlin.collections.toMap */
fun <K, V> Sequence<Pair<K, V>>.toMap(): Map<K, V>

/** Populates and returns the destination mutable map with key-value pairs from the given sequence of pairs.
 * @see kotlin.collections.toMap */
fun <K, V, M : MutableMap<in K, in V>> Sequence<Pair<K, V>>.toMap(destination: M): M
