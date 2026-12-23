package kotlin.collections

/** Returns the key component of the map entry.
 * @see kotlin.collections.component1 */
fun <K, V> Map.Entry<K, V>.component1(): K

/** Returns the value component of the map entry.
 * @see kotlin.collections.component2 */
fun <K, V> Map.Entry<K, V>.component2(): V

/** Returns an immutable copy of this map entry with the same key and value.
 * @see kotlin.collections.copy */
fun <K, V> Map.Entry<K, V>.copy(): Map.Entry<K, V>

/** Returns the key of this key/value pair. */
val Map.Entry.key: K

/** Returns the value of this key/value pair. */
val Map.Entry.value: V

/** Converts this map entry to a Pair with its key being the first component and its value being the second.
 * @see kotlin.collections.toPair */
fun <K, V> Map.Entry<K, V>.toPair(): Pair<K, V>
