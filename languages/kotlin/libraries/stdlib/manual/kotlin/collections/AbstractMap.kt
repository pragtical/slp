package kotlin.collections

/** Provides a skeletal implementation of the read-only Map interface. */
class AbstractMap<K, out V> : Map<K, V> {
}

/** the type of map keys. The map is invariant in its key type. */
class AbstractMap() {
}

/** Returns true if the map contains the specified key. */
fun AbstractMap.containsKey(key: K): Boolean

/** Returns true if the map maps one or more keys to the specified value. */
fun AbstractMap.containsValue(value: V): Boolean

/** Compares this map with other instance with the ordered structural equality. */
fun AbstractMap.equals(other: Any?): Boolean

/** Returns the value corresponding to the given key, or null if such a key is not present in the map. */
fun AbstractMap.get(key: K): V?

/** Returns the hash code value for this map. */
fun AbstractMap.hashCode(): Int

/** Returns true if the map is empty (contains no elements), false otherwise. */
fun AbstractMap.isEmpty(): Boolean

/** Returns a read-only Set of all keys in this map. */
val AbstractMap.keys: Set<K>

/** Returns the number of key/value pairs in the map. */
val AbstractMap.size: Int

/** Returns a string representation of the object. */
fun AbstractMap.toString(): String

/** Returns a read-only Collection of all values in this map. */
val AbstractMap.values: Collection<V>
