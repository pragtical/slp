package kotlin.collections

/** Returns this map if it's not empty or the result of calling defaultValue function if the map is empty.
 * @see kotlin.collections.ifEmpty */
fun <M : Map<*, *>, R, R> M.ifEmpty(defaultValue: () -> R): R

/** Performs the given action on each entry and returns the map itself afterwards.
 * @see kotlin.collections.onEach */
fun <K, V, M : Map<out K, V>> M.onEach(action: (Map.Entry<K, V>) -> Unit): M

/** Performs the given action on each entry, providing sequential index with the entry, and returns the map itself afterwards.
 * @see kotlin.collections.onEachIndexed */
fun <K, V, M : Map<out K, V>> M.onEachIndexed(action: (index: Int, Map.Entry<K, V>) -> Unit): M
