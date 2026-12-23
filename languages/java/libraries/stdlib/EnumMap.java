import java.util.EnumMap;

/**
 * A specialized `Map` implementation for use with enum type keys.
 */
public class EnumMap extends AbstractMap, Serializable, Cloneable {

  /**
   * Creates an empty enum map with the specified key type.
   * @param keyType the class object of the key type for this enum map
   * @throws NullPointerException if `keyType` is null
   */
  public EnumMap(Class<K> keyType);

  /**
   * Creates an enum map with the same key type as the specified enum map, initially containing the same mappings (if any).
   * @param m the enum map from which to initialize this enum map
   * @throws NullPointerException if `m` is null
   */
  public EnumMap(EnumMap<K, ? extends V> m);

  /**
   * Creates an enum map initialized from the specified map.
   * @param m the map from which to initialize this enum map
   * @throws IllegalArgumentException if `m` is not an `EnumMap` instance and contains no mappings
   * @throws NullPointerException if `m` is null
   */
  public EnumMap(Map<K, ? extends V> m);

  /**
   * Returns the number of key-value mappings in this map.
   * @return the number of key-value mappings in this map
   */
  public int size();

  /**
   * Returns `true` if this map maps one or more keys to the specified value.
   * @param value the value whose presence in this map is to be tested
   * @return `true` if this map maps one or more keys to this value
   */
  public boolean containsValue(Object value);

  /**
   * Returns `true` if this map contains a mapping for the specified key.
   * @param key the key whose presence in this map is to be tested
   * @return `true` if this map contains a mapping for the specified key
   */
  public boolean containsKey(Object key);

  /**
   * Returns the value to which the specified key is mapped, or `null` if this map contains no mapping for the key.
   */
  public V get(Object key);

  /**
   * Associates the specified value with the specified key in this map.
   * @param key the key with which the specified value is to be associated
   * @param value the value to be associated with the specified key
   * @return the previous value associated with specified key, or `null` if there was no mapping for key. (A `null` return can also indicate that the map previously associated `null` with the specified key.)
   * @throws NullPointerException if the specified key is null
   */
  public V put(K key, V value);

  /**
   * Removes the mapping for this key from this map if present.
   * @param key the key whose mapping is to be removed from the map
   * @return the previous value associated with specified key, or `null` if there was no entry for key. (A `null` return can also indicate that the map previously associated `null` with the specified key.)
   */
  public V remove(Object key);

  /**
   * Copies all of the mappings from the specified map to this map.
   * @param m the mappings to be stored in this map
   * @throws NullPointerException the specified map is null, or if one or more keys in the specified map are null
   */
  public void putAll(Map<? extends K, ? extends V> m);

  /**
   * Removes all mappings from this map.
   */
  public void clear();

  /**
   * Returns a `Set` view of the keys contained in this map.
   * @return a set view of the keys contained in this enum map
   */
  public Set<K> keySet();

  /**
   * Returns a `Collection` view of the values contained in this map.
   * @return a collection view of the values contained in this map
   */
  public Collection<V> values();

  /**
   * Returns a `Set` view of the mappings contained in this map.
   * @return a set view of the mappings contained in this enum map
   */
  public Set<Map.Entry<K, V>> entrySet();

  /**
   * Compares the specified object with this map for equality.
   * @param o the object to be compared for equality with this map
   * @return `true` if the specified object is equal to this map
   */
  public boolean equals(Object o);

  /**
   * Returns the hash code value for this map.
   */
  public int hashCode();

  /**
   * Returns a shallow copy of this enum map.
   * @return a shallow copy of this enum map
   */
  public EnumMap<K, V> clone();
}
