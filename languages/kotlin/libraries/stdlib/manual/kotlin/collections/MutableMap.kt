package kotlin.collections

/** Returns the value for the given key if the value is present and not null. Otherwise, calls the defaultValue function, puts its result into the map under the given key, and returns the call result.
 * @see kotlin.collections.getOrPut */
fun <K, V> MutableMap<K, V>.getOrPut(key: K, defaultValue: () -> V): V

/** Returns the value for the given key if the value is present. Otherwise, calls the defaultValue function, puts its result into the map under the given key, and returns the call result.
 * @see kotlin.collections.getOrPutIfMissing */
fun <K, V> MutableMap<K, V>.getOrPutIfMissing(key: K, crossinline defaultValue: () -> V): V

/** Returns the value for the given key if the value is present and not null. Otherwise, calls the defaultValue function, puts its result into the map under the given key, and returns the call result.
 * @see kotlin.collections.getOrPutIfNull */
fun <K, V> MutableMap<K, V>.getOrPutIfNull(key: K, crossinline defaultValue: () -> V): V

/** Returns the value of the property for the given object from this mutable map.
 * @see kotlin.collections.getValue */
fun <V, V1 : V> MutableMap<in String, out V>.getValue(thisRef: Any?, property: KProperty<*>): V1

/** Returns a MutableIterator over the mutable entries in the MutableMap.
 * @see kotlin.collections.iterator */
fun <K, V> MutableMap<K, V>.iterator(): MutableIterator<MutableMap.MutableEntry<K, V>>

/** Removes the entry with the given key from this mutable map.
 * @see kotlin.collections.minusAssign */
fun <K, V> MutableMap<K, V>.minusAssign(key: K): Unit

/** Removes all entries the keys of which are contained in the given keys collection from this mutable map.
 * @see kotlin.collections.minusAssign */
fun <K, V> MutableMap<K, V>.minusAssign(keys: Iterable<K>): Unit

/** Removes all entries the keys of which are contained in the given keys array from this mutable map.
 * @see kotlin.collections.minusAssign */
fun <K, V> MutableMap<K, V>.minusAssign(keys: Array<out K>): Unit

/** Removes all entries from the keys of which are contained in the given keys sequence from this mutable map.
 * @see kotlin.collections.minusAssign */
fun <K, V> MutableMap<K, V>.minusAssign(keys: Sequence<K>): Unit

/** A collection that holds pairs of objects (keys and values) and supports retrieving the value corresponding to each key, as well as adding new, removing or updating existing pairs. */
interface MutableMap<K, V> : Map<K, V> {
}

/** Returns a view with the JsMap methods to consume it in JavaScript as a regular Map. Structural changes in the base map are synchronized with the view, and vice versa. */
fun MutableMap.asJsMapView(): JsMap<K, V>

/** Removes all elements from this map. */
fun MutableMap.clear(): Unit

/** Returns a MutableSet of all key/value pairs in this map. */
val MutableMap.entries: MutableSet<MutableMap.MutableEntry<K, V>>

/** Returns a MutableSet of all keys in this map. */
val MutableMap.keys: MutableSet<K>

/** Represents a key/value pair held by a MutableMap. */
interface MutableMap.MutableEntry<K, V> : Map.Entry<K, V> {
}

/** Associates the specified value with the specified key in the map. */
fun MutableMap.put(key: K, value: V): V?

/** Updates this map with key/value pairs from the specified map from. */
fun MutableMap.putAll(from: Map<out K, V>): Unit

/** Removes the specified key and its corresponding value from this map. */
fun MutableMap.remove(key: K): V?

/** Returns a MutableCollection of all values in this map. Note that this collection may contain duplicate values. */
val MutableMap.values: MutableCollection<V>

/** Appends or replaces the given pair in this mutable map.
 * @see kotlin.collections.plusAssign */
fun <K, V> MutableMap<in K, in V>.plusAssign(pair: Pair<K, V>): Unit

/** Appends or replaces all pairs from the given collection of pairs in this mutable map.
 * @see kotlin.collections.plusAssign */
fun <K, V> MutableMap<in K, in V>.plusAssign(pairs: Iterable<Pair<K, V>>): Unit

/** Appends or replaces all pairs from the given array of pairs in this mutable map.
 * @see kotlin.collections.plusAssign */
fun <K, V> MutableMap<in K, in V>.plusAssign(pairs: Array<out Pair<K, V>>): Unit

/** Appends or replaces all pairs from the given sequence of pairs in this mutable map.
 * @see kotlin.collections.plusAssign */
fun <K, V> MutableMap<in K, in V>.plusAssign(pairs: Sequence<Pair<K, V>>): Unit

/** Appends or replaces all entries from the given map in this mutable map.
 * @see kotlin.collections.plusAssign */
fun <K, V> MutableMap<in K, in V>.plusAssign(map: Map<K, V>): Unit

/** Puts all the given pairs into this MutableMap with the first component in the pair being the key and the second the value.
 * @see kotlin.collections.putAll */
fun <K, V> MutableMap<in K, in V>.putAll(pairs: Array<out Pair<K, V>>): Unit

/** Puts all the elements of the given collection into this MutableMap with the first component in the pair being the key and the second the value.
 * @see kotlin.collections.putAll */
fun <K, V> MutableMap<in K, in V>.putAll(pairs: Iterable<Pair<K, V>>): Unit

/** Puts all the elements of the given sequence into this MutableMap with the first component in the pair being the key and the second the value.
 * @see kotlin.collections.putAll */
fun <K, V> MutableMap<in K, in V>.putAll(pairs: Sequence<Pair<K, V>>): Unit

/** Removes the specified key and its corresponding value from this map.
 * @see kotlin.collections.remove */
fun <K, V> MutableMap<out K, V>.remove(key: K): V?

/** Removes the entry for the specified key only if it is currently mapped to the specified value.
 * @see kotlin.collections.remove */
fun <K, V> MutableMap<out K, out V>.remove(key: K, value: V): Boolean

/** Allows to use the index operator for storing values in a mutable map.
 * @see kotlin.collections.set */
fun <K, V> MutableMap<K, V>.set(key: K, value: V): Unit

/** Stores the value of the property for the given object in this mutable map.
 * @see kotlin.collections.setValue */
fun <V> MutableMap<in String, in V>.setValue(thisRef: Any?, property: KProperty<*>, value: V): Unit

/** Returns a wrapper of this mutable map, having the implicit default value provided with the specified function defaultValue.
 * @see kotlin.collections.withDefault */
fun <K, V> MutableMap<K, V>.withDefault(defaultValue: (key: K) -> V): MutableMap<K, V>
