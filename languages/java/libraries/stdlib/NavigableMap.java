import java.util.NavigableMap;

/**
 * A `SortedMap` extended with navigation methods returning the closest matches for given search targets.
 */
public interface NavigableMap extends SortedMap {

  /**
   * Returns a key-value mapping associated with the greatest key strictly less than the given key, or `null` if there is no such key.
   * @param key the key
   * @return an entry with the greatest key less than `key`, or `null` if there is no such key
   * @throws ClassCastException if the specified key cannot be compared with the keys currently in the map
   * @throws NullPointerException if the specified key is null and this map does not permit null keys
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
   * @return an entry with the greatest key less than or equal to `key`, or `null` if there is no such key
   * @throws ClassCastException if the specified key cannot be compared with the keys currently in the map
   * @throws NullPointerException if the specified key is null and this map does not permit null keys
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
   * Returns a key-value mapping associated with the least key greater than or equal to the given key, or `null` if there is no such key.
   * @param key the key
   * @return an entry with the least key greater than or equal to `key`, or `null` if there is no such key
   * @throws ClassCastException if the specified key cannot be compared with the keys currently in the map
   * @throws NullPointerException if the specified key is null and this map does not permit null keys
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
   * @return an entry with the least key greater than `key`, or `null` if there is no such key
   * @throws ClassCastException if the specified key cannot be compared with the keys currently in the map
   * @throws NullPointerException if the specified key is null and this map does not permit null keys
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
   * @return an entry with the least key, or `null` if this map is empty
   */
  public Map.Entry<K, V> firstEntry();

  /**
   * Returns a key-value mapping associated with the greatest key in this map, or `null` if the map is empty.
   * @return an entry with the greatest key, or `null` if this map is empty
   */
  public Map.Entry<K, V> lastEntry();

  /**
   * Removes and returns a key-value mapping associated with the least key in this map, or `null` if the map is empty (optional operation).
   * @return the removed first entry of this map, or `null` if this map is empty
   * @throws UnsupportedOperationException if the `pollFirstEntry` operation is not supported by this map
   */
  public Map.Entry<K, V> pollFirstEntry();

  /**
   * Removes and returns a key-value mapping associated with the greatest key in this map, or `null` if the map is empty (optional operation).
   * @return the removed last entry of this map, or `null` if this map is empty
   * @throws UnsupportedOperationException if the `pollLastEntry` operation is not supported by this map
   */
  public Map.Entry<K, V> pollLastEntry();

  /**
   * Returns a reverse order view of the mappings contained in this map.
   * @return a reverse order view of this map
   */
  public NavigableMap<K, V> descendingMap();

  /**
   * Returns a `NavigableSet` view of the keys contained in this map.
   * @return a navigable set view of the keys in this map
   */
  public NavigableSet<K> navigableKeySet();

  /**
   * Returns a reverse order `NavigableSet` view of the keys contained in this map.
   * @return a reverse order navigable set view of the keys in this map
   */
  public NavigableSet<K> descendingKeySet();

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
  public NavigableMap<K, V> subMap(K fromKey, boolean fromInclusive, K toKey, boolean toInclusive);

  /**
   * Returns a view of the portion of this map whose keys are less than (or equal to, if `inclusive` is true) `toKey`.
   * @param toKey high endpoint of the keys in the returned map
   * @param inclusive `true` if the high endpoint is to be included in the returned view
   * @return a view of the portion of this map whose keys are less than (or equal to, if `inclusive` is true) `toKey`
   * @throws NullPointerException if `toKey` is null and this map does not permit null keys
   * @throws IllegalArgumentException if this map itself has a restricted range, and `toKey` lies outside the bounds of the range
   */
  public NavigableMap<K, V> headMap(K toKey, boolean inclusive);

  /**
   * Returns a view of the portion of this map whose keys are greater than (or equal to, if `inclusive` is true) `fromKey`.
   * @param fromKey low endpoint of the keys in the returned map
   * @param inclusive `true` if the low endpoint is to be included in the returned view
   * @return a view of the portion of this map whose keys are greater than (or equal to, if `inclusive` is true) `fromKey`
   * @throws NullPointerException if `fromKey` is null and this map does not permit null keys
   * @throws IllegalArgumentException if this map itself has a restricted range, and `fromKey` lies outside the bounds of the range
   */
  public NavigableMap<K, V> tailMap(K fromKey, boolean inclusive);

  /**
   * Returns a view of the portion of this map whose keys range from `fromKey`, inclusive, to `toKey`, exclusive.
   * @param fromKey low endpoint (inclusive) of the keys in the returned map
   * @param toKey high endpoint (exclusive) of the keys in the returned map
   * @return a view of the portion of this map whose keys range from `fromKey`, inclusive, to `toKey`, exclusive
   * @throws NullPointerException if `fromKey` or `toKey` is null and this map does not permit null keys
   * @throws IllegalArgumentException if `fromKey` is greater than `toKey`; or if this map itself has a restricted range, and `fromKey` or `toKey` lies outside the bounds of the range
   */
  public SortedMap<K, V> subMap(K fromKey, K toKey);

  /**
   * Returns a view of the portion of this map whose keys are strictly less than `toKey`.
   * @param toKey high endpoint (exclusive) of the keys in the returned map
   * @return a view of the portion of this map whose keys are strictly less than `toKey`
   * @throws NullPointerException if `toKey` is null and this map does not permit null keys
   * @throws IllegalArgumentException if this map itself has a restricted range, and `toKey` lies outside the bounds of the range
   */
  public SortedMap<K, V> headMap(K toKey);

  /**
   * Returns a view of the portion of this map whose keys are greater than or equal to `fromKey`.
   * @param fromKey low endpoint (inclusive) of the keys in the returned map
   * @return a view of the portion of this map whose keys are greater than or equal to `fromKey`
   * @throws NullPointerException if `fromKey` is null and this map does not permit null keys
   * @throws IllegalArgumentException if this map itself has a restricted range, and `fromKey` lies outside the bounds of the range
   */
  public SortedMap<K, V> tailMap(K fromKey);

  /**
   * Returns a reverse-ordered view of this map.
   * @return a reverse-ordered view of this map
   */
  public NavigableMap<K, V> reversed();
}
