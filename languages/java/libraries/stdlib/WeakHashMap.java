import java.util.WeakHashMap;

/**
 * Hash table based implementation of the `Map` interface, with weak keys.
 */
public class WeakHashMap extends AbstractMap, Map {

  /**
   * Constructs a new, empty `WeakHashMap` with the given initial capacity and the given load factor.
   * @param initialCapacity The initial capacity of the `WeakHashMap`
   * @param loadFactor The load factor of the `WeakHashMap`
   * @throws IllegalArgumentException if the initial capacity is negative, or if the load factor is nonpositive.
   */
  public WeakHashMap(int initialCapacity, float loadFactor);

  /**
   * Constructs a new, empty `WeakHashMap` with the given initial capacity and the default load factor (0.75).
   * @param initialCapacity The initial capacity of the `WeakHashMap`
   * @throws IllegalArgumentException if the initial capacity is negative
   */
  public WeakHashMap(int initialCapacity);

  /**
   * Constructs a new, empty `WeakHashMap` with the default initial capacity (16) and load factor (0.75).
   */
  public WeakHashMap();

  /**
   * Constructs a new `WeakHashMap` with the same mappings as the specified map.
   * @param m the map whose mappings are to be placed in this map
   * @throws NullPointerException if the specified map is null
   */
  public WeakHashMap(Map<? extends K, ? extends V> m);

  /**
   * Returns the number of key-value mappings in this map.
   */
  public int size();

  /**
   * Returns `true` if this map contains no key-value mappings.
   */
  public boolean isEmpty();

  /**
   * Returns the value to which the specified key is mapped, or `null` if this map contains no mapping for the key.
   */
  public V get(Object key);

  /**
   * Returns `true` if this map contains a mapping for the specified key.
   * @param key The key whose presence in this map is to be tested
   * @return `true` if there is a mapping for `key`; `false` otherwise
   */
  public boolean containsKey(Object key);

  /**
   * Associates the specified value with the specified key in this map.
   * @param key key with which the specified value is to be associated.
   * @param value value to be associated with the specified key.
   * @return the previous value associated with `key`, or `null` if there was no mapping for `key`. (A `null` return can also indicate that the map previously associated `null` with `key`.)
   */
  public V put(K key, V value);

  /**
   * Copies all of the mappings from the specified map to this map.
   * @param m mappings to be stored in this map.
   * @throws NullPointerException if the specified map is null.
   */
  public void putAll(Map<? extends K, ? extends V> m);

  /**
   * Removes the mapping for a key from this weak hash map if it is present.
   * @param key key whose mapping is to be removed from the map
   * @return the previous value associated with `key`, or `null` if there was no mapping for `key`
   */
  public V remove(Object key);

  /**
   * Removes all of the mappings from this map.
   */
  public void clear();

  /**
   * Returns `true` if this map maps one or more keys to the specified value.
   * @param value value whose presence in this map is to be tested
   * @return `true` if this map maps one or more keys to the specified value
   */
  public boolean containsValue(Object value);

  /**
   * Returns a `Set` view of the keys contained in this map.
   */
  public Set<K> keySet();

  /**
   * Returns a `Collection` view of the values contained in this map.
   */
  public Collection<V> values();

  /**
   * Returns a `Set` view of the mappings contained in this map.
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
   * Creates a new, empty WeakHashMap suitable for the expected number of mappings.
   * @param numMappings the expected number of mappings
   * @return the newly created map
   * @throws IllegalArgumentException if numMappings is negative
   */
  public static WeakHashMap<K, V> newWeakHashMap(int numMappings);
}
