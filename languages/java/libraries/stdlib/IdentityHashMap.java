import java.util.IdentityHashMap;

/**
 * This class implements the `Map` interface with a hash table, using reference-equality in place of object-equality when comparing keys (and values).
 */
public class IdentityHashMap extends AbstractMap, Map, Serializable, Cloneable {

  /**
   * Constructs a new, empty identity hash map with a default expected maximum size (21).
   */
  public IdentityHashMap();

  /**
   * Constructs a new, empty map with the specified expected maximum size.
   * @param expectedMaxSize the expected maximum size of the map
   * @throws IllegalArgumentException if `expectedMaxSize` is negative
   */
  public IdentityHashMap(int expectedMaxSize);

  /**
   * Constructs a new identity hash map containing the key-value mappings in the specified map.
   * @param m the map whose mappings are to be placed into this map
   * @throws NullPointerException if the specified map is null
   */
  public IdentityHashMap(Map<? extends K, ? extends V> m);

  /**
   * Returns the number of key-value mappings in this identity hash map.
   * @return the number of key-value mappings in this map
   */
  public int size();

  /**
   * Returns `true` if this identity hash map contains no key-value mappings.
   * @return `true` if this identity hash map contains no key-value mappings
   */
  public boolean isEmpty();

  /**
   * Returns the value to which the specified key is mapped, or `null` if this map contains no mapping for the key.
   */
  public V get(Object key);

  /**
   * Tests whether the specified object reference is a key in this identity hash map.
   * @param key possible key
   * @return `true` if the specified object reference is a key in this map
   */
  public boolean containsKey(Object key);

  /**
   * Tests whether the specified object reference is a value in this identity hash map.
   * @param value value whose presence in this map is to be tested
   * @return `true` if this map maps one or more keys to the specified object reference
   */
  public boolean containsValue(Object value);

  /**
   * Associates the specified value with the specified key in this identity hash map.
   * @param key the key with which the specified value is to be associated
   * @param value the value to be associated with the specified key
   * @return the previous value associated with `key`, or `null` if there was no mapping for `key`. (A `null` return can also indicate that the map previously associated `null` with `key`.)
   */
  public V put(K key, V value);

  /**
   * Copies all of the mappings from the specified map to this map.
   * @param m mappings to be stored in this map
   * @throws NullPointerException if the specified map is null
   */
  public void putAll(Map<? extends K, ? extends V> m);

  /**
   * Removes the mapping for this key from this map if present.
   * @param key key whose mapping is to be removed from the map
   * @return the previous value associated with `key`, or `null` if there was no mapping for `key`. (A `null` return can also indicate that the map previously associated `null` with `key`.)
   */
  public V remove(Object key);

  /**
   * Removes all of the mappings from this map.
   */
  public void clear();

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
   * Returns a shallow copy of this identity hash map: the keys and values themselves are not cloned.
   * @return a shallow copy of this map
   */
  public Object clone();

  /**
   * Returns an identity-based set view of the keys contained in this map.
   * @return an identity-based set view of the keys contained in this map
   */
  public Set<K> keySet();

  /**
   * Returns a `Collection` view of the values contained in this map.
   */
  public Collection<V> values();

  /**
   * Returns a `Set` view of the mappings contained in this map.
   * @return a set view of the identity-mappings contained in this map
   */
  public Set<Map.Entry<K, V>> entrySet();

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
}
