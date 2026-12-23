import java.util.Hashtable;

/**
 * This class implements a hash table, which maps keys to values.
 */
public class Hashtable extends Dictionary, Map, Cloneable, Serializable {

  /**
   * Constructs a new, empty hashtable with the specified initial capacity and the specified load factor.
   * @param initialCapacity the initial capacity of the hashtable.
   * @param loadFactor the load factor of the hashtable.
   * @throws IllegalArgumentException if the initial capacity is less than zero, or if the load factor is nonpositive.
   */
  public Hashtable(int initialCapacity, float loadFactor);

  /**
   * Constructs a new, empty hashtable with the specified initial capacity and default load factor (0.75).
   * @param initialCapacity the initial capacity of the hashtable.
   * @throws IllegalArgumentException if the initial capacity is less than zero.
   */
  public Hashtable(int initialCapacity);

  /**
   * Constructs a new, empty hashtable with a default initial capacity (11) and load factor (0.75).
   */
  public Hashtable();

  /**
   * Constructs a new hashtable with the same mappings as the given Map.
   * @param t the map whose mappings are to be placed in this map.
   * @throws NullPointerException if the specified map is null.
   */
  public Hashtable(Map<? extends K, ? extends V> t);

  /**
   * Returns the number of keys in this hashtable.
   * @return the number of keys in this hashtable.
   */
  public int size();

  /**
   * Tests if this hashtable maps no keys to values.
   * @return `true` if this hashtable maps no keys to values; `false` otherwise.
   */
  public boolean isEmpty();

  /**
   * Returns an enumeration of the keys in this hashtable.
   * @return an enumeration of the keys in this hashtable.
   */
  public Enumeration<K> keys();

  /**
   * Returns an enumeration of the values in this hashtable.
   * @return an enumeration of the values in this hashtable.
   */
  public Enumeration<V> elements();

  /**
   * Tests if some key maps into the specified value in this hashtable.
   * @param value a value to search for
   * @return `true` if and only if some key maps to the `value` argument in this hashtable as determined by the `equals` method; `false` otherwise.
   * @throws NullPointerException if the value is `null`
   */
  public boolean contains(Object value);

  /**
   * Returns true if this hashtable maps one or more keys to this value.
   * @param value value whose presence in this hashtable is to be tested
   * @return `true` if this map maps one or more keys to the specified value
   * @throws NullPointerException if the value is `null`
   */
  public boolean containsValue(Object value);

  /**
   * Tests if the specified object is a key in this hashtable.
   * @param key possible key
   * @return `true` if and only if the specified object is a key in this hashtable, as determined by the `equals` method; `false` otherwise.
   * @throws NullPointerException if the key is `null`
   */
  public boolean containsKey(Object key);

  /**
   * Returns the value to which the specified key is mapped, or `null` if this map contains no mapping for the key.
   * @param key the key whose associated value is to be returned
   * @return the value to which the specified key is mapped, or `null` if this map contains no mapping for the key
   * @throws NullPointerException if the specified key is null
   */
  public V get(Object key);

  /**
   * Maps the specified `key` to the specified `value` in this hashtable.
   * @param key the hashtable key
   * @param value the value
   * @return the previous value of the specified key in this hashtable, or `null` if it did not have one
   * @throws NullPointerException if the key or value is `null`
   */
  public V put(K key, V value);

  /**
   * Removes the key (and its corresponding value) from this hashtable.
   * @param key the key that needs to be removed
   * @return the value to which the key had been mapped in this hashtable, or `null` if the key did not have a mapping
   * @throws NullPointerException if the key is `null`
   */
  public V remove(Object key);

  /**
   * Copies all of the mappings from the specified map to this hashtable.
   * @param t mappings to be stored in this map
   * @throws NullPointerException if the specified map is null
   */
  public void putAll(Map<? extends K, ? extends V> t);

  /**
   * Clears this hashtable so that it contains no keys.
   */
  public void clear();

  /**
   * Creates a shallow copy of this hashtable.
   * @return a clone of the hashtable
   */
  public Object clone();

  /**
   * Returns a string representation of this `Hashtable` object in the form of a set of entries, enclosed in braces and separated by the ASCII characters "` , `" (comma and space).
   * @return a string representation of this hashtable
   */
  public String toString();

  /**
   * Returns a `Set` view of the keys contained in this map.
   */
  public Set<K> keySet();

  /**
   * Returns a `Set` view of the mappings contained in this map.
   */
  public Set<Map.Entry<K, V>> entrySet();

  /**
   * Returns a `Collection` view of the values contained in this map.
   */
  public Collection<V> values();

  /**
   * Compares the specified Object with this Map for equality, as per the definition in the Map interface.
   * @param o object to be compared for equality with this hashtable
   * @return true if the specified Object is equal to this Map
   */
  public boolean equals(Object o);

  /**
   * Returns the hash code value for this Map as per the definition in the Map interface.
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
}
