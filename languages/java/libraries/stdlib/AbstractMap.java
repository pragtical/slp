import java.util.AbstractMap;

/**
 * This class provides a skeletal implementation of the `Map` interface, to minimize the effort required to implement this interface.
 */
public class AbstractMap extends Map {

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
   * Returns `true` if this map maps one or more keys to the specified value.
   * @param value value whose presence in this map is to be tested
   * @return `true` if this map maps one or more keys to the specified value
   * @throws ClassCastException if the value is of an inappropriate type for this map (`optional`)
   * @throws NullPointerException if the specified value is null and this map does not permit null values (`optional`)
   */
  public boolean containsValue(Object value);

  /**
   * Returns `true` if this map contains a mapping for the specified key.
   * @param key key whose presence in this map is to be tested
   * @return `true` if this map contains a mapping for the specified key
   * @throws ClassCastException if the key is of an inappropriate type for this map (`optional`)
   * @throws NullPointerException if the specified key is null and this map does not permit null keys (`optional`)
   */
  public boolean containsKey(Object key);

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
  public Set<Entry<K, V>> entrySet();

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
   * Returns a string representation of this map.
   * @return a string representation of this map
   */
  public String toString();
}
