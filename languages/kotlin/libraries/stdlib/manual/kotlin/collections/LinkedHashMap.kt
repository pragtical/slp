package kotlin.collections

/** A hash table implementation of MutableMap that maintains insertion order. */
class LinkedHashMap<K, V> : MutableMap<K, V> {
}

/** Removes all elements from this map. */
fun LinkedHashMap.clear(): Unit

/** Returns true if the map contains the specified key. */
fun LinkedHashMap.containsKey(key: K): Boolean

/** Returns true if the map maps one or more keys to the specified value. */
fun LinkedHashMap.containsValue(value: V): Boolean

/** Returns a MutableSet of all key/value pairs in this map. */
val LinkedHashMap.entries: MutableSet<MutableMap.MutableEntry<K, V>>

/** Returns the value corresponding to the given key, or null if such a key is not present in the map. */
fun LinkedHashMap.get(key: K): V?

/** Returns true if the map is empty (contains no elements), false otherwise. */
fun LinkedHashMap.isEmpty(): Boolean

/** Returns a MutableSet of all keys in this map. */
val LinkedHashMap.keys: MutableSet<K>

/** Creates a new empty LinkedHashMap. */
class LinkedHashMap() {
}

/** Creates a new empty LinkedHashMap with the specified initial capacity. */
class LinkedHashMap(initialCapacity: Int) {
}

/** Creates a new empty LinkedHashMap with the specified initial capacity and load factor. */
class LinkedHashMap(initialCapacity: Int, loadFactor: Float) {
}

/** Creates a new LinkedHashMap filled with the contents of the specified original map. */
class LinkedHashMap(original: Map<out K, V>) {
}

/** Associates the specified value with the specified key in the map. */
fun LinkedHashMap.put(key: K, value: V): V?

/** Updates this map with key/value pairs from the specified map from. */
fun LinkedHashMap.putAll(from: Map<out K, V>): Unit

/** Removes the specified key and its corresponding value from this map. */
fun LinkedHashMap.remove(key: K): V?

/** Returns the number of key/value pairs in the map. */
val LinkedHashMap.size: Int

/** Returns a MutableCollection of all values in this map. Note that this collection may contain duplicate values. */
val LinkedHashMap.values: MutableCollection<V>
