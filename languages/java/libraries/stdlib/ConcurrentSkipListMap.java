import java.util.concurrent.ConcurrentSkipListMap;

/**
 * A scalable concurrent `ConcurrentNavigableMap` implementation.
 */
public class ConcurrentSkipListMap extends AbstractMap, ConcurrentNavigableMap, Cloneable, Serializable {

  /**
   * Constructs a new, empty map, sorted according to the `natural ordering` of the keys.
   */
  public ConcurrentSkipListMap();

  /**
   * Constructs a new, empty map, sorted according to the specified comparator.
   * @param comparator the comparator that will be used to order this map. If `null`, the `natural ordering` of the keys will be used.
   */
  public ConcurrentSkipListMap(Comparator<? super K> comparator);

  /**
   * Constructs a new map containing the same mappings as the given map, sorted according to the `natural ordering` of the keys.
   * @param m the map whose mappings are to be placed in this map
   * @throws ClassCastException if the keys in `m` are not `Comparable`, or are not mutually comparable
   * @throws NullPointerException if the specified map or any of its keys or values are null
   */
  public ConcurrentSkipListMap(Map<? extends K, ? extends V> m);

  /**
   * Constructs a new map containing the same mappings and using the same ordering as the specified sorted map.
   * @param m the sorted map whose mappings are to be placed in this map, and whose comparator is to be used to sort this map
   * @throws NullPointerException if the specified sorted map or any of its keys or values are null
   */
  public ConcurrentSkipListMap(SortedMap<K, ? extends V> m);

  /**
   * Returns a shallow copy of this `ConcurrentSkipListMap` instance.
   * @return a shallow copy of this map
   */
  public ConcurrentSkipListMap<K, V> clone();

  /**
   * Returns `true` if this map contains a mapping for the specified key.
   * @param key key whose presence in this map is to be tested
   * @return `true` if this map contains a mapping for the specified key
   * @throws ClassCastException if the specified key cannot be compared with the keys currently in the map
   * @throws NullPointerException if the specified key is null
   */
  public boolean containsKey(Object key);

  /**
   * Returns the value to which the specified key is mapped, or `null` if this map contains no mapping for the key.
   * @throws ClassCastException if the specified key cannot be compared with the keys currently in the map
   * @throws NullPointerException if the specified key is null
   */
  public V get(Object key);

  /**
   * Returns the value to which the specified key is mapped, or the given defaultValue if this map contains no mapping for the key.
   * @param key the key
   * @param defaultValue the value to return if this map contains no mapping for the given key
   * @return the mapping for the key, if present; else the defaultValue
   * @throws NullPointerException if the specified key is null
   */
  public V getOrDefault(Object key, V defaultValue);

  /**
   * Associates the specified value with the specified key in this map.
   * @param key key with which the specified value is to be associated
   * @param value value to be associated with the specified key
   * @return the previous value associated with the specified key, or `null` if there was no mapping for the key
   * @throws ClassCastException if the specified key cannot be compared with the keys currently in the map
   * @throws NullPointerException if the specified key or value is null
   */
  public V put(K key, V value);

  /**
   * Removes the mapping for the specified key from this map if present.
   * @param key key for which mapping should be removed
   * @return the previous value associated with the specified key, or `null` if there was no mapping for the key
   * @throws ClassCastException if the specified key cannot be compared with the keys currently in the map
   * @throws NullPointerException if the specified key is null
   */
  public V remove(Object key);

  /**
   * Returns `true` if this map maps one or more keys to the specified value.
   * @param value value whose presence in this map is to be tested
   * @return `true` if a mapping to `value` exists; `false` otherwise
   * @throws NullPointerException if the specified value is null
   */
  public boolean containsValue(Object value);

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
   * Removes all of the mappings from this map.
   */
  public void clear();

  /**
   * If the specified key is not already associated with a value, attempts to compute its value using the given mapping function and enters it into this map unless `null`.
   * @param key key with which the specified value is to be associated
   * @param mappingFunction the function to compute a value
   * @return the current (existing or computed) value associated with the specified key, or null if the computed value is null
   * @throws NullPointerException if the specified key is null or the mappingFunction is null
   */
  public V computeIfAbsent(K key, Function<? super K, ? extends V> mappingFunction);

  /**
   * If the value for the specified key is present, attempts to compute a new mapping given the key and its current mapped value.
   * @param key key with which a value may be associated
   * @param remappingFunction the function to compute a value
   * @return the new value associated with the specified key, or null if none
   * @throws NullPointerException if the specified key is null or the remappingFunction is null
   */
  public V computeIfPresent(K key, BiFunction<? super K, ? super V, ? extends V> remappingFunction);

  /**
   * Attempts to compute a mapping for the specified key and its current mapped value (or `null` if there is no current mapping).
   * @param key key with which the specified value is to be associated
   * @param remappingFunction the function to compute a value
   * @return the new value associated with the specified key, or null if none
   * @throws NullPointerException if the specified key is null or the remappingFunction is null
   */
  public V compute(K key, BiFunction<? super K, ? super V, ? extends V> remappingFunction);

  /**
   * If the specified key is not already associated with a value, associates it with the given value.
   * @param key key with which the specified value is to be associated
   * @param value the value to use if absent
   * @param remappingFunction the function to recompute a value if present
   * @return the new value associated with the specified key, or null if none
   * @throws NullPointerException if the specified key or value is null or the remappingFunction is null
   */
  public V merge(K key, V value, BiFunction<? super V, ? super V, ? extends V> remappingFunction);

  /**
   * Returns a `NavigableSet` view of the keys contained in this map.
   * @return a navigable set view of the keys in this map
   */
  public NavigableSet<K> keySet();

  /**
   * Returns a `NavigableSet` view of the keys contained in this map.
   * @return a navigable set view of the keys in this map
   */
  public NavigableSet<K> navigableKeySet();

  /**
   * Returns a `Collection` view of the values contained in this map.
   */
  public Collection<V> values();

  /**
   * Returns a `Set` view of the mappings contained in this map.
   * @return a set view of the mappings contained in this map, sorted in ascending key order
   */
  public Set<Map.Entry<K, V>> entrySet();

  /**
   * Returns a reverse order view of the mappings contained in this map.
   * @return a reverse order view of this map
   */
  public ConcurrentNavigableMap<K, V> descendingMap();

  /**
   * Returns a reverse order `NavigableSet` view of the keys contained in this map.
   * @return a reverse order navigable set view of the keys in this map
   */
  public NavigableSet<K> descendingKeySet();

  /**
   * Compares the specified object with this map for equality.
   * @param o object to be compared for equality with this map
   * @return `true` if the specified object is equal to this map
   */
  public boolean equals(Object o);

  /**
   * {@inheritDoc ConcurrentMap}
   * @return the previous value associated with the specified key, or `null` if there was no mapping for the key
   * @throws ClassCastException if the specified key cannot be compared with the keys currently in the map
   * @throws NullPointerException if the specified key or value is null
   */
  public V putIfAbsent(K key, V value);

  /**
   * {@inheritDoc ConcurrentMap}
   * @throws ClassCastException if the specified key cannot be compared with the keys currently in the map
   * @throws NullPointerException if the specified key is null
   * @return {@inheritDoc ConcurrentMap}
   */
  public boolean remove(Object key, Object value);

  /**
   * {@inheritDoc ConcurrentMap}
   * @throws ClassCastException if the specified key cannot be compared with the keys currently in the map
   * @throws NullPointerException if any of the arguments are null
   * @return {@inheritDoc ConcurrentMap}
   */
  public boolean replace(K key, V oldValue, V newValue);

  /**
   * {@inheritDoc ConcurrentMap}
   * @return the previous value associated with the specified key, or `null` if there was no mapping for the key
   * @throws ClassCastException if the specified key cannot be compared with the keys currently in the map
   * @throws NullPointerException if the specified key or value is null
   */
  public V replace(K key, V value);

  /**
   * Returns the comparator used to order the keys in this map, or `null` if this map uses the `natural ordering` of its keys.
   * @return the comparator used to order the keys in this map, or `null` if this map uses the natural ordering of its keys
   */
  public Comparator<? super K> comparator();

  /**
   * Returns the first (lowest) key currently in this map.
   * @return the first (lowest) key currently in this map
   * @throws NoSuchElementException if this map is empty
   */
  public K firstKey();

  /**
   * Returns the last (highest) key currently in this map.
   * @return the last (highest) key currently in this map
   * @throws NoSuchElementException if this map is empty
   */
  public K lastKey();

  /**
   * Throws `UnsupportedOperationException`.
   * @throws UnsupportedOperationException always
   */
  public V putFirst(K k, V v);

  /**
   * Throws `UnsupportedOperationException`.
   * @throws UnsupportedOperationException always
   */
  public V putLast(K k, V v);

  /**
   * Returns a view of the portion of this map whose keys range from `fromKey` to `toKey`.
   * @param fromKey low endpoint of the keys in the returned map
   * @param fromInclusive `true` if the low endpoint is to be included in the returned view
   * @param toKey high endpoint of the keys in the returned map
   * @param toInclusive `true` if the high endpoint is to be included in the returned view
   * @return a view of the portion of this map whose keys range from `fromKey` to `toKey`
   * @throws NullPointerException if `fromKey` or `toKey` is null and this map does not permit null keys
   * @throws IllegalArgumentException if `fromKey` is greater than `toKey`; or if this map itself has a restricted range, and `fromKey` or `toKey` lies outside the bounds of the range
   */
  public ConcurrentNavigableMap<K, V> subMap(K fromKey, boolean fromInclusive, K toKey, boolean toInclusive);

  /**
   * Returns a view of the portion of this map whose keys are less than (or equal to, if `inclusive` is true) `toKey`.
   * @param toKey high endpoint of the keys in the returned map
   * @param inclusive `true` if the high endpoint is to be included in the returned view
   * @return a view of the portion of this map whose keys are less than (or equal to, if `inclusive` is true) `toKey`
   * @throws NullPointerException if `toKey` is null and this map does not permit null keys
   * @throws IllegalArgumentException if this map itself has a restricted range, and `toKey` lies outside the bounds of the range
   */
  public ConcurrentNavigableMap<K, V> headMap(K toKey, boolean inclusive);

  /**
   * Returns a view of the portion of this map whose keys are greater than (or equal to, if `inclusive` is true) `fromKey`.
   * @param fromKey low endpoint of the keys in the returned map
   * @param inclusive `true` if the low endpoint is to be included in the returned view
   * @return a view of the portion of this map whose keys are greater than (or equal to, if `inclusive` is true) `fromKey`
   * @throws NullPointerException if `fromKey` is null and this map does not permit null keys
   * @throws IllegalArgumentException if this map itself has a restricted range, and `fromKey` lies outside the bounds of the range
   */
  public ConcurrentNavigableMap<K, V> tailMap(K fromKey, boolean inclusive);

  /**
   * Returns a view of the portion of this map whose keys range from `fromKey`, inclusive, to `toKey`, exclusive.
   * @param fromKey low endpoint (inclusive) of the keys in the returned map
   * @param toKey high endpoint (exclusive) of the keys in the returned map
   * @return a view of the portion of this map whose keys range from `fromKey`, inclusive, to `toKey`, exclusive
   * @throws NullPointerException if `fromKey` or `toKey` is null and this map does not permit null keys
   * @throws IllegalArgumentException if `fromKey` is greater than `toKey`; or if this map itself has a restricted range, and `fromKey` or `toKey` lies outside the bounds of the range
   */
  public ConcurrentNavigableMap<K, V> subMap(K fromKey, K toKey);

  /**
   * Returns a view of the portion of this map whose keys are strictly less than `toKey`.
   * @param toKey high endpoint (exclusive) of the keys in the returned map
   * @return a view of the portion of this map whose keys are strictly less than `toKey`
   * @throws NullPointerException if `toKey` is null and this map does not permit null keys
   * @throws IllegalArgumentException if this map itself has a restricted range, and `toKey` lies outside the bounds of the range
   */
  public ConcurrentNavigableMap<K, V> headMap(K toKey);

  /**
   * Returns a view of the portion of this map whose keys are greater than or equal to `fromKey`.
   * @param fromKey low endpoint (inclusive) of the keys in the returned map
   * @return a view of the portion of this map whose keys are greater than or equal to `fromKey`
   * @throws NullPointerException if `fromKey` is null and this map does not permit null keys
   * @throws IllegalArgumentException if this map itself has a restricted range, and `fromKey` lies outside the bounds of the range
   */
  public ConcurrentNavigableMap<K, V> tailMap(K fromKey);

  /**
   * Returns a key-value mapping associated with the greatest key strictly less than the given key, or `null` if there is no such key.
   * @throws NullPointerException if the specified key is null
   */
  public Map.Entry<K, V> lowerEntry(K key);

  /**
   * Returns the greatest key strictly less than the given key, or `null` if there is no such key.
   * @param key the key
   * @return the greatest key less than `key`, or `null` if there is no such key
   * @throws ClassCastException if the specified key cannot be compared with the keys currently in the map
   * @throws NullPointerException if the specified key is null and this map does not permit null keys
   */
  public K lowerKey(K key);

  /**
   * Returns a key-value mapping associated with the greatest key less than or equal to the given key, or `null` if there is no such key.
   * @param key the key
   * @throws NullPointerException if the specified key is null
   */
  public Map.Entry<K, V> floorEntry(K key);

  /**
   * Returns the greatest key less than or equal to the given key, or `null` if there is no such key.
   * @param key the key
   * @return the greatest key less than or equal to `key`, or `null` if there is no such key
   * @throws ClassCastException if the specified key cannot be compared with the keys currently in the map
   * @throws NullPointerException if the specified key is null and this map does not permit null keys
   */
  public K floorKey(K key);

  /**
   * Returns a key-value mapping associated with the least key greater than or equal to the given key, or `null` if there is no such entry.
   * @throws NullPointerException if the specified key is null
   */
  public Map.Entry<K, V> ceilingEntry(K key);

  /**
   * Returns the least key greater than or equal to the given key, or `null` if there is no such key.
   * @param key the key
   * @return the least key greater than or equal to `key`, or `null` if there is no such key
   * @throws ClassCastException if the specified key cannot be compared with the keys currently in the map
   * @throws NullPointerException if the specified key is null and this map does not permit null keys
   */
  public K ceilingKey(K key);

  /**
   * Returns a key-value mapping associated with the least key strictly greater than the given key, or `null` if there is no such key.
   * @param key the key
   * @throws NullPointerException if the specified key is null
   */
  public Map.Entry<K, V> higherEntry(K key);

  /**
   * Returns the least key strictly greater than the given key, or `null` if there is no such key.
   * @param key the key
   * @return the least key greater than `key`, or `null` if there is no such key
   * @throws ClassCastException if the specified key cannot be compared with the keys currently in the map
   * @throws NullPointerException if the specified key is null and this map does not permit null keys
   */
  public K higherKey(K key);

  /**
   * Returns a key-value mapping associated with the least key in this map, or `null` if the map is empty.
   */
  public Map.Entry<K, V> firstEntry();

  /**
   * Returns a key-value mapping associated with the greatest key in this map, or `null` if the map is empty.
   */
  public Map.Entry<K, V> lastEntry();

  /**
   * Removes and returns a key-value mapping associated with the least key in this map, or `null` if the map is empty.
   */
  public Map.Entry<K, V> pollFirstEntry();

  /**
   * Removes and returns a key-value mapping associated with the greatest key in this map, or `null` if the map is empty.
   */
  public Map.Entry<K, V> pollLastEntry();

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
}
