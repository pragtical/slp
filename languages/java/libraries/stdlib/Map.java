import java.util.Map;

/**
 * An object that maps keys to values.
 */
public interface Map {

  /**
   * Returns the number of key-value mappings in this map.
   * @return the number of key-value mappings in this map
   */
  public int size();

  /**
   * Returns `true` if this map contains no key-value mappings.
   * @return `true` if this map contains no key-value mappings
   */
  public boolean isEmpty();

  /**
   * Returns `true` if this map contains a mapping for the specified key.
   * @param key key whose presence in this map is to be tested
   * @return `true` if this map contains a mapping for the specified key
   * @throws ClassCastException if the key is of an inappropriate type for this map (`optional`)
   * @throws NullPointerException if the specified key is null and this map does not permit null keys (`optional`)
   */
  public boolean containsKey(Object key);

  /**
   * Returns `true` if this map maps one or more keys to the specified value.
   * @param value value whose presence in this map is to be tested
   * @return `true` if this map maps one or more keys to the specified value
   * @throws ClassCastException if the value is of an inappropriate type for this map (`optional`)
   * @throws NullPointerException if the specified value is null and this map does not permit null values (`optional`)
   */
  public boolean containsValue(Object value);

  /**
   * Returns the value to which the specified key is mapped, or `null` if this map contains no mapping for the key.
   * @param key the key whose associated value is to be returned
   * @return the value to which the specified key is mapped, or `null` if this map contains no mapping for the key
   * @throws ClassCastException if the key is of an inappropriate type for this map (`optional`)
   * @throws NullPointerException if the specified key is null and this map does not permit null keys (`optional`)
   */
  public V get(Object key);

  /**
   * Associates the specified value with the specified key in this map (optional operation).
   * @param key key with which the specified value is to be associated
   * @param value value to be associated with the specified key
   * @return the previous value associated with `key`, or `null` if there was no mapping for `key`. (A `null` return can also indicate that the map previously associated `null` with `key`, if the implementation supports `null` values.)
   * @throws UnsupportedOperationException if the `put` operation is not supported by this map
   * @throws ClassCastException if the class of the specified key or value prevents it from being stored in this map
   * @throws NullPointerException if the specified key or value is null and this map does not permit null keys or values
   * @throws IllegalArgumentException if some property of the specified key or value prevents it from being stored in this map
   */
  public V put(K key, V value);

  /**
   * Removes the mapping for a key from this map if it is present (optional operation).
   * @param key key whose mapping is to be removed from the map
   * @return the previous value associated with `key`, or `null` if there was no mapping for `key`.
   * @throws UnsupportedOperationException if the `remove` operation is not supported by this map
   * @throws ClassCastException if the key is of an inappropriate type for this map (`optional`)
   * @throws NullPointerException if the specified key is null and this map does not permit null keys (`optional`)
   */
  public V remove(Object key);

  /**
   * Copies all of the mappings from the specified map to this map (optional operation).
   * @param m mappings to be stored in this map
   * @throws UnsupportedOperationException if the `putAll` operation is not supported by this map
   * @throws ClassCastException if the class of a key or value in the specified map prevents it from being stored in this map
   * @throws NullPointerException if the specified map is null, or if this map does not permit null keys or values, and the specified map contains null keys or values
   * @throws IllegalArgumentException if some property of a key or value in the specified map prevents it from being stored in this map
   */
  public void putAll(Map<? extends K, ? extends V> m);

  /**
   * Removes all of the mappings from this map (optional operation).
   * @throws UnsupportedOperationException if the `clear` operation is not supported by this map
   */
  public void clear();

  /**
   * Returns a `Set` view of the keys contained in this map.
   * @return a set view of the keys contained in this map
   */
  public Set<K> keySet();

  /**
   * Returns a `Collection` view of the values contained in this map.
   * @return a collection view of the values contained in this map
   */
  public Collection<V> values();

  /**
   * Returns a `Set` view of the mappings contained in this map.
   * @return a set view of the mappings contained in this map
   */
  public Set<Map.Entry<K, V>> entrySet();

  /**
   * Compares the specified object with this map for equality.
   * @param o object to be compared for equality with this map
   * @return `true` if the specified object is equal to this map
   */
  public boolean equals(Object o);

  /**
   * Returns the hash code value for this map.
   * @return the hash code value for this map
   */
  public int hashCode();

  /**
   * Returns the value to which the specified key is mapped, or `defaultValue` if this map contains no mapping for the key.
   * @param key the key whose associated value is to be returned
   * @param defaultValue the default mapping of the key
   * @return the value to which the specified key is mapped, or `defaultValue` if this map contains no mapping for the key
   * @throws ClassCastException if the key is of an inappropriate type for this map (`optional`)
   * @throws NullPointerException if the specified key is null and this map does not permit null keys (`optional`)
   */
  public V getOrDefault(Object key, V defaultValue);

  /**
   * Performs the given action for each entry in this map until all entries have been processed or the action throws an exception.
   * @param action The action to be performed for each entry
   * @throws NullPointerException if the specified action is null
   * @throws ConcurrentModificationException if an entry is found to be removed during iteration
   */
  public void forEach(BiConsumer<? super K, ? super V> action);

  /**
   * Replaces each entry's value with the result of invoking the given function on that entry until all entries have been processed or the function throws an exception (optional operation).
   * @param function the function to apply to each entry
   * @throws UnsupportedOperationException if the `replaceAll` operation is not supported by this map (`optional`)
   * @throws ClassCastException if the class of a replacement value prevents it from being stored in this map (`optional`)
   * @throws NullPointerException if the specified function is null, or if a replacement value is null and this map does not permit null values (`optional`)
   * @throws IllegalArgumentException if some property of a replacement value prevents it from being stored in this map (`optional`)
   * @throws ConcurrentModificationException if an entry is found to be removed during iteration
   */
  public void replaceAll(BiFunction<? super K, ? super V, ? extends V> function);

  /**
   * If the specified key is not already associated with a value (or is mapped to `null`) associates it with the given value and returns `null`, else returns the current value (optional operation).
   * @param key key with which the specified value is to be associated
   * @param value value to be associated with the specified key
   * @return the previous value associated with the specified key, or `null` if there was no mapping for the key. (A `null` return can also indicate that the map previously associated `null` with the key, if the implementation supports null values.)
   * @throws UnsupportedOperationException if the `putIfAbsent` operation is not supported by this map (`optional`)
   * @throws ClassCastException if the key or value is of an inappropriate type for this map (`optional`)
   * @throws NullPointerException if the specified key or value is null, and this map does not permit null keys or values (`optional`)
   * @throws IllegalArgumentException if some property of the specified key or value prevents it from being stored in this map (`optional`)
   */
  public V putIfAbsent(K key, V value);

  /**
   * Removes the entry for the specified key only if it is currently mapped to the specified value (optional operation).
   * @param key key with which the specified value is associated
   * @param value value expected to be associated with the specified key
   * @return `true` if the value was removed
   * @throws UnsupportedOperationException if the `remove` operation is not supported by this map (`optional`)
   * @throws ClassCastException if the key or value is of an inappropriate type for this map (`optional`)
   * @throws NullPointerException if the specified key or value is null, and this map does not permit null keys or values (`optional`)
   */
  public boolean remove(Object key, Object value);

  /**
   * Replaces the entry for the specified key only if currently mapped to the specified value (optional operation).
   * @param key key with which the specified value is associated
   * @param oldValue value expected to be associated with the specified key
   * @param newValue value to be associated with the specified key
   * @return `true` if the value was replaced
   * @throws UnsupportedOperationException if the `replace` operation is not supported by this map (`optional`)
   * @throws ClassCastException if the class of a specified key or value prevents it from being stored in this map
   * @throws NullPointerException if a specified key or newValue is null, and this map does not permit null keys or values
   * @throws NullPointerException if oldValue is null and this map does not permit null values (`optional`)
   * @throws IllegalArgumentException if some property of a specified key or value prevents it from being stored in this map
   */
  public boolean replace(K key, V oldValue, V newValue);

  /**
   * Replaces the entry for the specified key only if it is currently mapped to some value (optional operation).
   * @param key key with which the specified value is associated
   * @param value value to be associated with the specified key
   * @return the previous value associated with the specified key, or `null` if there was no mapping for the key. (A `null` return can also indicate that the map previously associated `null` with the key, if the implementation supports null values.)
   * @throws UnsupportedOperationException if the `replace` operation is not supported by this map (`optional`)
   * @throws ClassCastException if the class of the specified key or value prevents it from being stored in this map (`optional`)
   * @throws NullPointerException if the specified key or value is null, and this map does not permit null keys or values
   * @throws IllegalArgumentException if some property of the specified key or value prevents it from being stored in this map
   */
  public V replace(K key, V value);

  /**
   * If the specified key is not already associated with a value (or is mapped to `null`), attempts to compute its value using the given mapping function and enters it into this map unless `null` (optional operation).
   * @param key key with which the specified value is to be associated
   * @param mappingFunction the mapping function to compute a value
   * @return the current (existing or computed) value associated with the specified key, or null if the computed value is null
   * @throws NullPointerException if the specified key is null and this map does not support null keys, or the mappingFunction is null
   * @throws UnsupportedOperationException if the `computeIfAbsent` operation is not supported by this map (`optional`)
   * @throws ClassCastException if the class of the specified key or value prevents it from being stored in this map (`optional`)
   * @throws IllegalArgumentException if some property of the specified key or value prevents it from being stored in this map (`optional`)
   */
  public V computeIfAbsent(K key, Function<? super K, ? extends V> mappingFunction);

  /**
   * If the value for the specified key is present and non-null, attempts to compute a new mapping given the key and its current mapped value (optional operation).
   * @param key key with which the specified value is to be associated
   * @param remappingFunction the remapping function to compute a value
   * @return the new value associated with the specified key, or null if none
   * @throws NullPointerException if the specified key is null and this map does not support null keys, or the remappingFunction is null
   * @throws UnsupportedOperationException if the `computeIfPresent` operation is not supported by this map (`optional`)
   * @throws ClassCastException if the class of the specified key or value prevents it from being stored in this map (`optional`)
   * @throws IllegalArgumentException if some property of the specified key or value prevents it from being stored in this map (`optional`)
   */
  public V computeIfPresent(K key, BiFunction<? super K, ? super V, ? extends V> remappingFunction);

  /**
   * Attempts to compute a mapping for the specified key and its current mapped value, or `null` if there is no current mapping (optional operation).
   * @param key key with which the specified value is to be associated
   * @param remappingFunction the remapping function to compute a value
   * @return the new value associated with the specified key, or null if none
   * @throws NullPointerException if the specified key is null and this map does not support null keys, or the remappingFunction is null
   * @throws UnsupportedOperationException if the `compute` operation is not supported by this map (`optional`)
   * @throws ClassCastException if the class of the specified key or value prevents it from being stored in this map (`optional`)
   * @throws IllegalArgumentException if some property of the specified key or value prevents it from being stored in this map (`optional`)
   */
  public V compute(K key, BiFunction<? super K, ? super V, ? extends V> remappingFunction);

  /**
   * If the specified key is not already associated with a value or is associated with null, associates it with the given non-null value (optional operation).
   * @param key key with which the resulting value is to be associated
   * @param value the non-null value to be merged with the existing value associated with the key or, if no existing value or a null value is associated with the key, to be associated with the key
   * @param remappingFunction the remapping function to recompute a value if present
   * @return the new value associated with the specified key, or null if no value is associated with the key
   * @throws UnsupportedOperationException if the `merge` operation is not supported by this map (`optional`)
   * @throws ClassCastException if the class of the specified key or value prevents it from being stored in this map (`optional`)
   * @throws IllegalArgumentException if some property of the specified key or value prevents it from being stored in this map (`optional`)
   * @throws NullPointerException if the specified key is null and this map does not support null keys or the value or remappingFunction is null
   */
  public V merge(K key, V value, BiFunction<? super V, ? super V, ? extends V> remappingFunction);

  /**
   * Returns an unmodifiable map containing zero mappings.
   * @return an empty `Map`
   */
  public static Map<K, V> of();

  /**
   * Returns an unmodifiable map containing a single mapping.
   * @param k1 the mapping's key
   * @param v1 the mapping's value
   * @return a `Map` containing the specified mapping
   * @throws NullPointerException if the key or the value is `null`
   */
  public static Map<K, V> of(K k1, V v1);

  /**
   * Returns an unmodifiable map containing two mappings.
   * @param k1 the first mapping's key
   * @param v1 the first mapping's value
   * @param k2 the second mapping's key
   * @param v2 the second mapping's value
   * @return a `Map` containing the specified mappings
   * @throws IllegalArgumentException if the keys are duplicates
   * @throws NullPointerException if any key or value is `null`
   */
  public static Map<K, V> of(K k1, V v1, K k2, V v2);

  /**
   * Returns an unmodifiable map containing three mappings.
   * @param k1 the first mapping's key
   * @param v1 the first mapping's value
   * @param k2 the second mapping's key
   * @param v2 the second mapping's value
   * @param k3 the third mapping's key
   * @param v3 the third mapping's value
   * @return a `Map` containing the specified mappings
   * @throws IllegalArgumentException if there are any duplicate keys
   * @throws NullPointerException if any key or value is `null`
   */
  public static Map<K, V> of(K k1, V v1, K k2, V v2, K k3, V v3);

  /**
   * Returns an unmodifiable map containing four mappings.
   * @param k1 the first mapping's key
   * @param v1 the first mapping's value
   * @param k2 the second mapping's key
   * @param v2 the second mapping's value
   * @param k3 the third mapping's key
   * @param v3 the third mapping's value
   * @param k4 the fourth mapping's key
   * @param v4 the fourth mapping's value
   * @return a `Map` containing the specified mappings
   * @throws IllegalArgumentException if there are any duplicate keys
   * @throws NullPointerException if any key or value is `null`
   */
  public static Map<K, V> of(K k1, V v1, K k2, V v2, K k3, V v3, K k4, V v4);

  /**
   * Returns an unmodifiable map containing five mappings.
   * @param k1 the first mapping's key
   * @param v1 the first mapping's value
   * @param k2 the second mapping's key
   * @param v2 the second mapping's value
   * @param k3 the third mapping's key
   * @param v3 the third mapping's value
   * @param k4 the fourth mapping's key
   * @param v4 the fourth mapping's value
   * @param k5 the fifth mapping's key
   * @param v5 the fifth mapping's value
   * @return a `Map` containing the specified mappings
   * @throws IllegalArgumentException if there are any duplicate keys
   * @throws NullPointerException if any key or value is `null`
   */
  public static Map<K, V> of(K k1, V v1, K k2, V v2, K k3, V v3, K k4, V v4, K k5, V v5);

  /**
   * Returns an unmodifiable map containing six mappings.
   * @param k1 the first mapping's key
   * @param v1 the first mapping's value
   * @param k2 the second mapping's key
   * @param v2 the second mapping's value
   * @param k3 the third mapping's key
   * @param v3 the third mapping's value
   * @param k4 the fourth mapping's key
   * @param v4 the fourth mapping's value
   * @param k5 the fifth mapping's key
   * @param v5 the fifth mapping's value
   * @param k6 the sixth mapping's key
   * @param v6 the sixth mapping's value
   * @return a `Map` containing the specified mappings
   * @throws IllegalArgumentException if there are any duplicate keys
   * @throws NullPointerException if any key or value is `null`
   */
  public static Map<K, V> of(K k1, V v1, K k2, V v2, K k3, V v3, K k4, V v4, K k5, V v5, K k6, V v6);

  /**
   * Returns an unmodifiable map containing seven mappings.
   * @param k1 the first mapping's key
   * @param v1 the first mapping's value
   * @param k2 the second mapping's key
   * @param v2 the second mapping's value
   * @param k3 the third mapping's key
   * @param v3 the third mapping's value
   * @param k4 the fourth mapping's key
   * @param v4 the fourth mapping's value
   * @param k5 the fifth mapping's key
   * @param v5 the fifth mapping's value
   * @param k6 the sixth mapping's key
   * @param v6 the sixth mapping's value
   * @param k7 the seventh mapping's key
   * @param v7 the seventh mapping's value
   * @return a `Map` containing the specified mappings
   * @throws IllegalArgumentException if there are any duplicate keys
   * @throws NullPointerException if any key or value is `null`
   */
  public static Map<K, V> of(K k1, V v1, K k2, V v2, K k3, V v3, K k4, V v4, K k5, V v5, K k6, V v6, K k7, V v7);

  /**
   * Returns an unmodifiable map containing eight mappings.
   * @param k1 the first mapping's key
   * @param v1 the first mapping's value
   * @param k2 the second mapping's key
   * @param v2 the second mapping's value
   * @param k3 the third mapping's key
   * @param v3 the third mapping's value
   * @param k4 the fourth mapping's key
   * @param v4 the fourth mapping's value
   * @param k5 the fifth mapping's key
   * @param v5 the fifth mapping's value
   * @param k6 the sixth mapping's key
   * @param v6 the sixth mapping's value
   * @param k7 the seventh mapping's key
   * @param v7 the seventh mapping's value
   * @param k8 the eighth mapping's key
   * @param v8 the eighth mapping's value
   * @return a `Map` containing the specified mappings
   * @throws IllegalArgumentException if there are any duplicate keys
   * @throws NullPointerException if any key or value is `null`
   */
  public static Map<K, V> of(K k1, V v1, K k2, V v2, K k3, V v3, K k4, V v4, K k5, V v5, K k6, V v6, K k7, V v7, K k8, V v8);

  /**
   * Returns an unmodifiable map containing nine mappings.
   * @param k1 the first mapping's key
   * @param v1 the first mapping's value
   * @param k2 the second mapping's key
   * @param v2 the second mapping's value
   * @param k3 the third mapping's key
   * @param v3 the third mapping's value
   * @param k4 the fourth mapping's key
   * @param v4 the fourth mapping's value
   * @param k5 the fifth mapping's key
   * @param v5 the fifth mapping's value
   * @param k6 the sixth mapping's key
   * @param v6 the sixth mapping's value
   * @param k7 the seventh mapping's key
   * @param v7 the seventh mapping's value
   * @param k8 the eighth mapping's key
   * @param v8 the eighth mapping's value
   * @param k9 the ninth mapping's key
   * @param v9 the ninth mapping's value
   * @return a `Map` containing the specified mappings
   * @throws IllegalArgumentException if there are any duplicate keys
   * @throws NullPointerException if any key or value is `null`
   */
  public static Map<K, V> of(K k1, V v1, K k2, V v2, K k3, V v3, K k4, V v4, K k5, V v5, K k6, V v6, K k7, V v7, K k8, V v8, K k9, V v9);

  /**
   * Returns an unmodifiable map containing ten mappings.
   * @param k1 the first mapping's key
   * @param v1 the first mapping's value
   * @param k2 the second mapping's key
   * @param v2 the second mapping's value
   * @param k3 the third mapping's key
   * @param v3 the third mapping's value
   * @param k4 the fourth mapping's key
   * @param v4 the fourth mapping's value
   * @param k5 the fifth mapping's key
   * @param v5 the fifth mapping's value
   * @param k6 the sixth mapping's key
   * @param v6 the sixth mapping's value
   * @param k7 the seventh mapping's key
   * @param v7 the seventh mapping's value
   * @param k8 the eighth mapping's key
   * @param v8 the eighth mapping's value
   * @param k9 the ninth mapping's key
   * @param v9 the ninth mapping's value
   * @param k10 the tenth mapping's key
   * @param v10 the tenth mapping's value
   * @return a `Map` containing the specified mappings
   * @throws IllegalArgumentException if there are any duplicate keys
   * @throws NullPointerException if any key or value is `null`
   */
  public static Map<K, V> of(K k1, V v1, K k2, V v2, K k3, V v3, K k4, V v4, K k5, V v5, K k6, V v6, K k7, V v7, K k8, V v8, K k9, V v9, K k10, V v10);

  /**
   * Returns an unmodifiable map containing keys and values extracted from the given entries.
   * @param entries `Map.Entry`s containing the keys and values from which the map is populated
   * @return a `Map` containing the specified mappings
   * @throws IllegalArgumentException if there are any duplicate keys
   * @throws NullPointerException if any entry, key, or value is `null`, or if the `entries` array is `null`
   */
  public static Map<K, V> ofEntries(Entry<? extends K, ? extends V>... entries);

  /**
   * Returns an unmodifiable `Entry` containing the given key and value.
   * @param k the key
   * @param v the value
   * @return an `Entry` containing the specified key and value
   * @throws NullPointerException if the key or value is `null`
   */
  public static Entry<K, V> entry(K k, V v);

  /**
   * Returns an unmodifiable Map containing the entries of the given Map.
   * @param map a `Map` from which entries are drawn, must be non-null
   * @return a `Map` containing the entries of the given `Map`
   * @throws NullPointerException if map is null, or if it contains any null keys or values
   */
  public static Map<K, V> copyOf(Map<? extends K, ? extends V> map);

  /**
   * Returns a new lazily computed map with the provided `keys`.
   * @param keys the (non-null) keys in the returned computed map
   * @param computingFunction to invoke whenever an associated value is first accessed
   * @throws NullPointerException if the provided set of `keys` is `null`, if the set of `keys` contains a `null` element, or if the provided `computingFunction` is `null`
   */
  public static Map<K, V> ofLazy(Set<? extends K> keys, Function<? super K, ? extends V> computingFunction);
}
