package kotlin.collections

/** A hash table implementation of MutableMap. */
class HashMap<K, V> : MutableMap<K, V> {
}

/** Removes all elements from this map. */
fun HashMap.clear(): Unit

/** Returns true if the map contains the specified key. */
fun HashMap.containsKey(key: K): Boolean

/** Returns true if the map maps one or more keys to the specified value. */
fun HashMap.containsValue(value: V): Boolean

/** Returns a MutableSet of all key/value pairs in this map. */
val HashMap.entries: MutableSet<MutableMap.MutableEntry<K, V>>

/** Indicates whether some other object is "equal to" this one. */
fun HashMap.equals(other: Any?): Boolean

/** Returns the value corresponding to the given key, or null if such a key is not present in the map. */
fun HashMap.get(key: K): V?

/** Returns a hash code value for the object. */
fun HashMap.hashCode(): Int

/** Creates a new empty HashMap. */
class HashMap() {
}

/** Creates a new empty HashMap with the specified initial capacity. */
class HashMap(initialCapacity: Int) {
}

/** Creates a new empty HashMap with the specified initial capacity and load factor. */
class HashMap(initialCapacity: Int, loadFactor: Float) {
}

/** Creates a new HashMap filled with the contents of the specified original map. */
class HashMap(original: Map<out K, V>) {
}

/** Returns true if the map is empty (contains no elements), false otherwise. */
fun HashMap.isEmpty(): Boolean

/** Returns a MutableSet of all keys in this map. */
val HashMap.keys: MutableSet<K>

/** Associates the specified value with the specified key in the map. */
fun HashMap.put(key: K, value: V): V?

/** Updates this map with key/value pairs from the specified map from. */
fun HashMap.putAll(from: Map<out K, V>): Unit

/** Removes the specified key and its corresponding value from this map. */
fun HashMap.remove(key: K): V?

/** Returns the number of key/value pairs in the map. */
val HashMap.size: Int

/** Returns a string representation of the object. */
fun HashMap.toString(): String

/** Returns a MutableCollection of all values in this map. Note that this collection may contain duplicate values. */
val HashMap.values: MutableCollection<V>
