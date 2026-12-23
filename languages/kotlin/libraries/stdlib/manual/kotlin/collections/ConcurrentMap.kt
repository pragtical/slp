package kotlin.collections

/** Returns the value for the given key if the value is present. Otherwise, returns the result of the defaultValue function.
 * @see kotlin.collections.getOrElseIfMissing */
fun <K, V> ConcurrentMap<K, V>.getOrElseIfMissing(key: K, defaultValue: () -> V): V

/** Returns the value for the given key if the value is present and not null. Otherwise, calls the defaultValue function, puts its result into the map under the given key, and returns the call result.
 * @see kotlin.collections.getOrPut */
fun <K, V> ConcurrentMap<K, V>.getOrPut(key: K, defaultValue: () -> V): V

/** Returns the value for the given key if the value is present. Otherwise, calls the defaultValue function, puts its result into the map under the given key, and returns the call result.
 * @see kotlin.collections.getOrPutIfMissing */
fun <K, V> ConcurrentMap<K, V>.getOrPutIfMissing(key: K, crossinline defaultValue: () -> V): V

/** Returns the value for the given key if the value is present and not null. Otherwise, calls the defaultValue function, puts its result into the map under the given key, and returns the call result.
 * @see kotlin.collections.getOrPutIfNull */
fun <K, V> ConcurrentMap<K, V>.getOrPutIfNull(key: K, crossinline defaultValue: () -> V): V
