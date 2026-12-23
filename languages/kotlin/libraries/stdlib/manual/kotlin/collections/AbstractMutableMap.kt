package kotlin.collections

/** Provides a skeletal implementation of the MutableMap interface. */
class AbstractMutableMap<K, V> : MutableMap<K, V> {
}

/** Construct `AbstractMutableMap` with `AbstractMutableMap()`. */
class AbstractMutableMap() {
}

/** Removes all elements from this map. */
fun AbstractMutableMap.clear(): Unit

/** Returns true if the map contains the specified key. */
fun AbstractMutableMap.containsKey(key: K): Boolean

/** Returns true if the map maps one or more keys to the specified value. */
fun AbstractMutableMap.containsValue(value: V): Boolean

/** Returns a MutableSet of all key/value pairs in this map. */
val AbstractMutableMap.entries: MutableSet<MutableMap.MutableEntry<K, V>>

/** Returns the value corresponding to the given key, or null if such a key is not present in the map. */
fun AbstractMutableMap.get(key: K): V?

/** Returns true if the map is empty (contains no elements), false otherwise. */
fun AbstractMutableMap.isEmpty(): Boolean

/** Returns a MutableSet of all keys in this map. */
val AbstractMutableMap.keys: MutableSet<K>

/** Associates the specified value with the specified key in the map. */
fun AbstractMutableMap.put(key: K, value: V): V?

/** Updates this map with key/value pairs from the specified map from. */
fun AbstractMutableMap.putAll(from: Map<out K, V>): Unit

/** Removes the specified key and its corresponding value from this map. */
fun AbstractMutableMap.remove(key: K): V?

/** Returns the number of key/value pairs in the map. */
val AbstractMutableMap.size: Int

/** Returns a MutableCollection of all values in this map. Note that this collection may contain duplicate values. */
val AbstractMutableMap.values: MutableCollection<V>
