package kotlin.collections

/** Returns true if all entries match the given predicate.
 * @see kotlin.collections.all */
fun <K, V> Map<out K, V>.all(predicate: (Map.Entry<K, V>) -> Boolean): Boolean

/** Returns true if map has at least one entry.
 * @see kotlin.collections.any */
fun <K, V> Map<out K, V>.any(): Boolean

/** Returns true if at least one entry matches the given predicate.
 * @see kotlin.collections.any */
fun <K, V> Map<out K, V>.any(predicate: (Map.Entry<K, V>) -> Boolean): Boolean

/** Creates an Iterable instance that wraps the original map returning its entries when being iterated.
 * @see kotlin.collections.asIterable */
fun <K, V> Map<out K, V>.asIterable(): Iterable<Map.Entry<K, V>>

/** Creates a Sequence instance that wraps the original map returning its entries when being iterated.
 * @see kotlin.collections.asSequence */
fun <K, V> Map<out K, V>.asSequence(): Sequence<Map.Entry<K, V>>

/** Checks if the map contains the given key.
 * @see kotlin.collections.contains */
fun <K, V> Map<out K, V>.contains(key: K): Boolean

/** Returns true if the map contains the specified key.
 * @see kotlin.collections.containsKey */
fun <K> Map<out K, *>.containsKey(key: K): Boolean

/** Returns true if the map maps one or more keys to the specified value.
 * @see kotlin.collections.containsValue */
fun <K, V> Map<K, V>.containsValue(value: V): Boolean

/** Returns the number of entries in this map.
 * @see kotlin.collections.count */
fun <K, V> Map<out K, V>.count(): Int

/** Returns the number of entries matching the given predicate.
 * @see kotlin.collections.count */
fun <K, V> Map<out K, V>.count(predicate: (Map.Entry<K, V>) -> Boolean): Int

/** Returns a new map containing all key-value pairs matching the given predicate.
 * @see kotlin.collections.filter */
fun <K, V> Map<out K, V>.filter(predicate: (Map.Entry<K, V>) -> Boolean): Map<K, V>

/** Returns a map containing all key-value pairs with keys matching the given predicate.
 * @see kotlin.collections.filterKeys */
fun <K, V> Map<out K, V>.filterKeys(predicate: (K) -> Boolean): Map<K, V>

/** Returns a new map containing all key-value pairs not matching the given predicate.
 * @see kotlin.collections.filterNot */
fun <K, V> Map<out K, V>.filterNot(predicate: (Map.Entry<K, V>) -> Boolean): Map<K, V>

/** Appends all entries not matching the given predicate into the given destination.
 * @see kotlin.collections.filterNotTo */
fun <K, V, M : MutableMap<in K, in V>> Map<out K, V>.filterNotTo(destination: M, predicate: (Map.Entry<K, V>) -> Boolean): M

/** Appends all entries matching the given predicate into the mutable map given as destination parameter.
 * @see kotlin.collections.filterTo */
fun <K, V, M : MutableMap<in K, in V>> Map<out K, V>.filterTo(destination: M, predicate: (Map.Entry<K, V>) -> Boolean): M

/** Returns a map containing all key-value pairs with values matching the given predicate.
 * @see kotlin.collections.filterValues */
fun <K, V> Map<out K, V>.filterValues(predicate: (V) -> Boolean): Map<K, V>

/** Returns the first non-null value produced by transform function being applied to entries of this map in iteration order, or throws NoSuchElementException if no non-null value was produced.
 * @see kotlin.collections.firstNotNullOf */
fun <K, V, R : Any> Map<out K, V>.firstNotNullOf(transform: (Map.Entry<K, V>) -> R?): R

/** Returns the first non-null value produced by transform function being applied to entries of this map in iteration order, or null if no non-null value was produced.
 * @see kotlin.collections.firstNotNullOfOrNull */
fun <K, V, R : Any> Map<out K, V>.firstNotNullOfOrNull(transform: (Map.Entry<K, V>) -> R?): R?

/** Returns a single list of all elements yielded from results of transform function being invoked on each entry of original map.
 * @see kotlin.collections.flatMap */
fun <K, V, R> Map<out K, V>.flatMap(transform: (Map.Entry<K, V>) -> Iterable<R>): List<R>

/** Returns a single list of all elements yielded from results of transform function being invoked on each entry of original map.
 * @see kotlin.collections.flatMap */
fun <K, V, R> Map<out K, V>.flatMap(transform: (Map.Entry<K, V>) -> Sequence<R>): List<R>

/** Appends all elements yielded from results of transform function being invoked on each entry of original map, to the given destination.
 * @see kotlin.collections.flatMapTo */
fun <K, V, R, C : MutableCollection<in R>> Map<out K, V>.flatMapTo(destination: C, transform: (Map.Entry<K, V>) -> Iterable<R>): C

/** Appends all elements yielded from results of transform function being invoked on each entry of original map, to the given destination.
 * @see kotlin.collections.flatMapTo */
fun <K, V, R, C : MutableCollection<in R>> Map<out K, V>.flatMapTo(destination: C, transform: (Map.Entry<K, V>) -> Sequence<R>): C

/** Performs the given action on each entry.
 * @see kotlin.collections.forEach */
fun <K, V> Map<out K, V>.forEach(action: (Map.Entry<K, V>) -> Unit): Unit

/** Returns the value corresponding to the given key, or null if such a key is not present in the map.
 * @see kotlin.collections.get */
fun <K, V> Map<out K, V>.get(key: K): V?

/** Returns the value to which the specified key is mapped, or defaultValue if this map contains no mapping for the key.
 * @see kotlin.collections.getOrDefault */
fun <K, V> Map<out K, V>.getOrDefault(key: K, defaultValue: V): V

/** Returns the value for the given key if the value is present and not null. Otherwise, returns the result of the defaultValue function.
 * @see kotlin.collections.getOrElse */
fun <K, V> Map<K, V>.getOrElse(key: K, defaultValue: () -> V): V

/** Returns the value for the given key if the value is present. Otherwise, returns the result of the defaultValue function.
 * @see kotlin.collections.getOrElseIfMissing */
fun <K, V> Map<K, V>.getOrElseIfMissing(key: K, defaultValue: () -> V): V

/** Returns the value for the given key if the value is present and not null. Otherwise, returns the result of the defaultValue function.
 * @see kotlin.collections.getOrElseIfNull */
fun <K, V> Map<K, V>.getOrElseIfNull(key: K, defaultValue: () -> V): V

/** Returns the value of the property for the given object from this read-only map.
 * @see kotlin.collections.getValue */
fun <V, V1 : V> Map<in String, V>.getValue(thisRef: Any?, property: KProperty<*>): V1

/** Returns the value for the given key or throws an exception if there is no such key in the map.
 * @see kotlin.collections.getValue */
fun <K, V> Map<K, V>.getValue(key: K): V

/** Returns true if this map is not empty.
 * @see kotlin.collections.isNotEmpty */
fun <K, V> Map<out K, V>.isNotEmpty(): Boolean

/** Returns true if this nullable map is either null or empty.
 * @see kotlin.collections.isNullOrEmpty */
fun <K, V> Map<out K, V>?.isNullOrEmpty(): Boolean

/** Returns an Iterator over the entries in the Map.
 * @see kotlin.collections.iterator */
fun <K, V> Map<out K, V>.iterator(): Iterator<Map.Entry<K, V>>

/** Returns a list containing the results of applying the given transform function to each entry in the original map.
 * @see kotlin.collections.map */
fun <K, V, R> Map<out K, V>.map(transform: (Map.Entry<K, V>) -> R): List<R>

/** A collection that holds pairs of objects (keys and values) and supports retrieving the value corresponding to each key, checking if a collection holds a particular key or a value. Maps also allow iterating over keys, values or key-value pairs (entries). Complex operations are built upon this functionality and provided in form of kotlin.collections extension functions. */
interface Map<K, out V> {
}

/** Returns a view with the JsReadonlyMap methods to consume it in JavaScript as a regular readonly Map. Structural changes in the base map are synchronized with the view. */
fun Map.asJsReadonlyMapView(): JsReadonlyMap<K, V>

/** Returns true if the map contains the specified key. */
fun Map.containsKey(key: K): Boolean

/** Returns true if the map maps one or more keys to the specified value. */
fun Map.containsValue(value: V): Boolean

/** Returns a read-only Set of all key/value pairs in this map. */
val Map.entries: Set<Map.Entry<K, V>>

/** Represents a key/value pair held by a Map. */
interface Map.Entry<out K, out V> {
}

/** Returns the value corresponding to the given key, or null if such a key is not present in the map. */
fun Map.get(key: K): V?

/** Returns true if the map is empty (contains no elements), false otherwise. */
fun Map.isEmpty(): Boolean

/** Returns a read-only Set of all keys in this map. */
val Map.keys: Set<K>

/** Returns the number of key/value pairs in the map. */
val Map.size: Int

/** Returns a read-only Collection of all values in this map. Note that this collection may contain duplicate values. */
val Map.values: Collection<V>

/** Returns a new Map with entries having the keys obtained by applying the transform function to each entry in this Map and the values of this map.
 * @see kotlin.collections.mapKeys */
fun <K, V, R> Map<out K, V>.mapKeys(transform: (Map.Entry<K, V>) -> R): Map<R, V>

/** Populates the given destination map with entries having the keys obtained by applying the transform function to each entry in this Map and the values of this map.
 * @see kotlin.collections.mapKeysTo */
fun <K, V, R, M : MutableMap<in R, in V>> Map<out K, V>.mapKeysTo(destination: M, transform: (Map.Entry<K, V>) -> R): M

/** Returns a list containing only the non-null results of applying the given transform function to each entry in the original map.
 * @see kotlin.collections.mapNotNull */
fun <K, V, R : Any> Map<out K, V>.mapNotNull(transform: (Map.Entry<K, V>) -> R?): List<R>

/** Applies the given transform function to each entry in the original map and appends only the non-null results to the given destination.
 * @see kotlin.collections.mapNotNullTo */
fun <K, V, R : Any, C : MutableCollection<in R>> Map<out K, V>.mapNotNullTo(destination: C, transform: (Map.Entry<K, V>) -> R?): C

/** Applies the given transform function to each entry of the original map and appends the results to the given destination.
 * @see kotlin.collections.mapTo */
fun <K, V, R, C : MutableCollection<in R>> Map<out K, V>.mapTo(destination: C, transform: (Map.Entry<K, V>) -> R): C

/** Returns a new map with entries having the keys of this map and the values obtained by applying the transform function to each entry in this Map.
 * @see kotlin.collections.mapValues */
fun <K, V, R> Map<out K, V>.mapValues(transform: (Map.Entry<K, V>) -> R): Map<K, R>

/** Populates the given destination map with entries having the keys of this map and the values obtained by applying the transform function to each entry in this Map.
 * @see kotlin.collections.mapValuesTo */
fun <K, V, R, M : MutableMap<in K, in R>> Map<out K, V>.mapValuesTo(destination: M, transform: (Map.Entry<K, V>) -> R): M

/** Returns the first entry yielding the largest value of the given selector function.
 * @see kotlin.collections.maxBy */
fun <K, V, R : Comparable<R>> Map<out K, V>.maxBy(selector: (Map.Entry<K, V>) -> R): Map.Entry<K, V>

/** Warning since 1.4
 * @see kotlin.collections.maxBy */
fun <K, V, R : Comparable<R>> Map<out K, V>.maxBy(selector: (Map.Entry<K, V>) -> R): Map.Entry<K, V>?

/** Returns the first entry yielding the largest value of the given selector function or null if there are no entries.
 * @see kotlin.collections.maxByOrNull */
fun <K, V, R : Comparable<R>> Map<out K, V>.maxByOrNull(selector: (Map.Entry<K, V>) -> R): Map.Entry<K, V>?

/** Use `Map<out K, V>.maxOf(selector: (Map.Entry<K, V>) -> Double)` to obtain `Double`.
 * @see kotlin.collections.maxOf */
fun <K, V> Map<out K, V>.maxOf(selector: (Map.Entry<K, V>) -> Double): Double

/** Returns the largest value among all values produced by selector function applied to each entry in the map.
 * @see kotlin.collections.maxOf */
fun <K, V> Map<out K, V>.maxOf(selector: (Map.Entry<K, V>) -> Float): Float

/** Returns the largest value among all values produced by selector function applied to each entry in the map.
 * @see kotlin.collections.maxOf */
fun <K, V, R : Comparable<R>> Map<out K, V>.maxOf(selector: (Map.Entry<K, V>) -> R): R

/** Use `Map<out K, V>.maxOfOrNull(selector: (Map.Entry<K, V>) -> Double)` to obtain `Double?`.
 * @see kotlin.collections.maxOfOrNull */
fun <K, V> Map<out K, V>.maxOfOrNull(selector: (Map.Entry<K, V>) -> Double): Double?

/** Returns the largest value among all values produced by selector function applied to each entry in the map or null if the map is empty.
 * @see kotlin.collections.maxOfOrNull */
fun <K, V> Map<out K, V>.maxOfOrNull(selector: (Map.Entry<K, V>) -> Float): Float?

/** Returns the largest value among all values produced by selector function applied to each entry in the map or null if the map is empty.
 * @see kotlin.collections.maxOfOrNull */
fun <K, V, R : Comparable<R>> Map<out K, V>.maxOfOrNull(selector: (Map.Entry<K, V>) -> R): R?

/** Returns the largest value according to the provided comparator among all values produced by selector function applied to each entry in the map.
 * @see kotlin.collections.maxOfWith */
fun <K, V, R> Map<out K, V>.maxOfWith(comparator: Comparator<in R>, selector: (Map.Entry<K, V>) -> R): R

/** Returns the largest value according to the provided comparator among all values produced by selector function applied to each entry in the map or null if the map is empty.
 * @see kotlin.collections.maxOfWithOrNull */
fun <K, V, R> Map<out K, V>.maxOfWithOrNull(comparator: Comparator<in R>, selector: (Map.Entry<K, V>) -> R): R?

/** Returns the first entry having the largest value according to the provided comparator.
 * @see kotlin.collections.maxWith */
fun <K, V> Map<out K, V>.maxWith(comparator: Comparator<in Map.Entry<K, V>>): Map.Entry<K, V>

/** Warning since 1.4
 * @see kotlin.collections.maxWith */
fun <K, V> Map<out K, V>.maxWith(comparator: Comparator<in Map.Entry<K, V>>): Map.Entry<K, V>?

/** Returns the first entry having the largest value according to the provided comparator or null if there are no entries.
 * @see kotlin.collections.maxWithOrNull */
fun <K, V> Map<out K, V>.maxWithOrNull(comparator: Comparator<in Map.Entry<K, V>>): Map.Entry<K, V>?

/** Returns the first entry yielding the smallest value of the given selector function.
 * @see kotlin.collections.minBy */
fun <K, V, R : Comparable<R>> Map<out K, V>.minBy(selector: (Map.Entry<K, V>) -> R): Map.Entry<K, V>

/** Warning since 1.4
 * @see kotlin.collections.minBy */
fun <K, V, R : Comparable<R>> Map<out K, V>.minBy(selector: (Map.Entry<K, V>) -> R): Map.Entry<K, V>?

/** Returns the first entry yielding the smallest value of the given selector function or null if there are no entries.
 * @see kotlin.collections.minByOrNull */
fun <K, V, R : Comparable<R>> Map<out K, V>.minByOrNull(selector: (Map.Entry<K, V>) -> R): Map.Entry<K, V>?

/** Use `Map<out K, V>.minOf(selector: (Map.Entry<K, V>) -> Double)` to obtain `Double`.
 * @see kotlin.collections.minOf */
fun <K, V> Map<out K, V>.minOf(selector: (Map.Entry<K, V>) -> Double): Double

/** Returns the smallest value among all values produced by selector function applied to each entry in the map.
 * @see kotlin.collections.minOf */
fun <K, V> Map<out K, V>.minOf(selector: (Map.Entry<K, V>) -> Float): Float

/** Returns the smallest value among all values produced by selector function applied to each entry in the map.
 * @see kotlin.collections.minOf */
fun <K, V, R : Comparable<R>> Map<out K, V>.minOf(selector: (Map.Entry<K, V>) -> R): R

/** Use `Map<out K, V>.minOfOrNull(selector: (Map.Entry<K, V>) -> Double)` to obtain `Double?`.
 * @see kotlin.collections.minOfOrNull */
fun <K, V> Map<out K, V>.minOfOrNull(selector: (Map.Entry<K, V>) -> Double): Double?

/** Returns the smallest value among all values produced by selector function applied to each entry in the map or null if the map is empty.
 * @see kotlin.collections.minOfOrNull */
fun <K, V> Map<out K, V>.minOfOrNull(selector: (Map.Entry<K, V>) -> Float): Float?

/** Returns the smallest value among all values produced by selector function applied to each entry in the map or null if the map is empty.
 * @see kotlin.collections.minOfOrNull */
fun <K, V, R : Comparable<R>> Map<out K, V>.minOfOrNull(selector: (Map.Entry<K, V>) -> R): R?

/** Returns the smallest value according to the provided comparator among all values produced by selector function applied to each entry in the map.
 * @see kotlin.collections.minOfWith */
fun <K, V, R> Map<out K, V>.minOfWith(comparator: Comparator<in R>, selector: (Map.Entry<K, V>) -> R): R

/** Returns the smallest value according to the provided comparator among all values produced by selector function applied to each entry in the map or null if the map is empty.
 * @see kotlin.collections.minOfWithOrNull */
fun <K, V, R> Map<out K, V>.minOfWithOrNull(comparator: Comparator<in R>, selector: (Map.Entry<K, V>) -> R): R?

/** Returns a map containing all entries of the original map except the entry with the given key.
 * @see kotlin.collections.minus */
fun <K, V> Map<out K, V>.minus(key: K): Map<K, V>

/** Returns a map containing all entries of the original map except those entries the keys of which are contained in the given keys collection.
 * @see kotlin.collections.minus */
fun <K, V> Map<out K, V>.minus(keys: Iterable<K>): Map<K, V>

/** Returns a map containing all entries of the original map except those entries the keys of which are contained in the given keys array.
 * @see kotlin.collections.minus */
fun <K, V> Map<out K, V>.minus(keys: Array<out K>): Map<K, V>

/** Returns a map containing all entries of the original map except those entries the keys of which are contained in the given keys sequence.
 * @see kotlin.collections.minus */
fun <K, V> Map<out K, V>.minus(keys: Sequence<K>): Map<K, V>

/** Returns the first entry having the smallest value according to the provided comparator.
 * @see kotlin.collections.minWith */
fun <K, V> Map<out K, V>.minWith(comparator: Comparator<in Map.Entry<K, V>>): Map.Entry<K, V>

/** Warning since 1.4
 * @see kotlin.collections.minWith */
fun <K, V> Map<out K, V>.minWith(comparator: Comparator<in Map.Entry<K, V>>): Map.Entry<K, V>?

/** Returns the first entry having the smallest value according to the provided comparator or null if there are no entries.
 * @see kotlin.collections.minWithOrNull */
fun <K, V> Map<out K, V>.minWithOrNull(comparator: Comparator<in Map.Entry<K, V>>): Map.Entry<K, V>?

/** Returns true if the map has no entries.
 * @see kotlin.collections.none */
fun <K, V> Map<out K, V>.none(): Boolean

/** Returns true if no entries match the given predicate.
 * @see kotlin.collections.none */
fun <K, V> Map<out K, V>.none(predicate: (Map.Entry<K, V>) -> Boolean): Boolean

/** Returns the Map if its not null, or the empty Map otherwise.
 * @see kotlin.collections.orEmpty */
fun <K, V> Map<K, V>?.orEmpty(): Map<K, V>

/** Creates a new read-only map by replacing or adding an entry to this map from a given key-value pair.
 * @see kotlin.collections.plus */
fun <K, V> Map<out K, V>.plus(pair: Pair<K, V>): Map<K, V>

/** Creates a new read-only map by replacing or adding entries to this map from a given collection of key-value pairs.
 * @see kotlin.collections.plus */
fun <K, V> Map<out K, V>.plus(pairs: Iterable<Pair<K, V>>): Map<K, V>

/** Creates a new read-only map by replacing or adding entries to this map from a given array of key-value pairs.
 * @see kotlin.collections.plus */
fun <K, V> Map<out K, V>.plus(pairs: Array<out Pair<K, V>>): Map<K, V>

/** Creates a new read-only map by replacing or adding entries to this map from a given sequence of key-value pairs.
 * @see kotlin.collections.plus */
fun <K, V> Map<out K, V>.plus(pairs: Sequence<Pair<K, V>>): Map<K, V>

/** Creates a new read-only map by replacing or adding entries to this map from another map.
 * @see kotlin.collections.plus */
fun <K, V> Map<out K, V>.plus(map: Map<out K, V>): Map<K, V>

/** Returns a List containing all key-value pairs.
 * @see kotlin.collections.toList */
fun <K, V> Map<out K, V>.toList(): List<Pair<K, V>>

/** Returns a new read-only map containing all key-value pairs from the original map.
 * @see kotlin.collections.toMap */
fun <K, V> Map<out K, V>.toMap(): Map<K, V>

/** Populates and returns the destination mutable map with key-value pairs from the given map.
 * @see kotlin.collections.toMap */
fun <K, V, M : MutableMap<in K, in V>> Map<out K, V>.toMap(destination: M): M

/** Returns a new mutable map containing all key-value pairs from the original map.
 * @see kotlin.collections.toMutableMap */
fun <K, V> Map<out K, V>.toMutableMap(): MutableMap<K, V>

/** Converts this Map to a Properties object.
 * @see kotlin.collections.toProperties */
fun Map<String, String>.toProperties(): Properties

/** Converts this Map to a SortedMap. The resulting SortedMap determines the equality and order of keys according to their natural sorting order.
 * @see kotlin.collections.toSortedMap */
fun <K : Comparable<K>, V> Map<out K, V>.toSortedMap(): SortedMap<K, V>

/** Converts this Map to a SortedMap. The resulting SortedMap determines the equality and order of keys according to the sorting order provided by the given comparator.
 * @see kotlin.collections.toSortedMap */
fun <K, V> Map<out K, V>.toSortedMap(comparator: Comparator<in K>): SortedMap<K, V>

/** Returns a wrapper of this read-only map, having the implicit default value provided with the specified function defaultValue.
 * @see kotlin.collections.withDefault */
fun <K, V> Map<K, V>.withDefault(defaultValue: (key: K) -> V): Map<K, V>
