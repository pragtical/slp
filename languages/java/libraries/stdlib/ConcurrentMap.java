import java.util.concurrent.ConcurrentMap;

/**
 * A `Map` providing thread safety and atomicity guarantees.
 */
public interface ConcurrentMap extends Map {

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
   * If the specified key is not already associated with a value, associates it with the given value.
   * @param key key with which the specified value is to be associated
   * @param value value to be associated with the specified key
   * @return the previous value associated with the specified key, or `null` if there was no mapping for the key. (A `null` return can also indicate that the map previously associated `null` with the key, if the implementation supports null values.)
   * @throws UnsupportedOperationException if the `put` operation is not supported by this map
   * @throws ClassCastException if the class of the specified key or value prevents it from being stored in this map
   * @throws NullPointerException if the specified key or value is null, and this map does not permit null keys or values
   * @throws IllegalArgumentException if some property of the specified key or value prevents it from being stored in this map
   */
  public V putIfAbsent(K key, V value);

  /**
   * Removes the entry for a key only if currently mapped to a given value.
   * @param key key with which the specified value is associated
   * @param value value expected to be associated with the specified key
   * @return `true` if the value was removed
   * @throws UnsupportedOperationException if the `remove` operation is not supported by this map
   * @throws ClassCastException if the key or value is of an inappropriate type for this map (optional)
   * @throws NullPointerException if the specified key or value is null, and this map does not permit null keys or values (optional)
   */
  public boolean remove(Object key, Object value);

  /**
   * Replaces the entry for a key only if currently mapped to a given value.
   * @param key key with which the specified value is associated
   * @param oldValue value expected to be associated with the specified key
   * @param newValue value to be associated with the specified key
   * @return `true` if the value was replaced
   * @throws UnsupportedOperationException if the `put` operation is not supported by this map
   * @throws ClassCastException if the class of a specified key or value prevents it from being stored in this map
   * @throws NullPointerException if a specified key or value is null, and this map does not permit null keys or values
   * @throws IllegalArgumentException if some property of a specified key or value prevents it from being stored in this map
   */
  public boolean replace(K key, V oldValue, V newValue);

  /**
   * Replaces the entry for a key only if currently mapped to some value.
   * @param key key with which the specified value is associated
   * @param value value to be associated with the specified key
   * @return the previous value associated with the specified key, or `null` if there was no mapping for the key. (A `null` return can also indicate that the map previously associated `null` with the key, if the implementation supports null values.)
   * @throws UnsupportedOperationException if the `put` operation is not supported by this map
   * @throws ClassCastException if the class of the specified key or value prevents it from being stored in this map
   * @throws NullPointerException if the specified key or value is null, and this map does not permit null keys or values
   * @throws IllegalArgumentException if some property of the specified key or value prevents it from being stored in this map
   */
  public V replace(K key, V value);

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
}
