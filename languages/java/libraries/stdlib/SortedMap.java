import java.util.SortedMap;

/**
 * A `Map` that further provides a total ordering on its keys.
 */
public interface SortedMap extends SequencedMap {

  /**
   * Returns the comparator used to order the keys in this map, or `null` if this map uses the `natural ordering` of its keys.
   * @return the comparator used to order the keys in this map, or `null` if this map uses the natural ordering of its keys
   */
  public Comparator<? super K> comparator();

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
   * Returns a `Set` view of the keys contained in this map.
   * @return a set view of the keys contained in this map, sorted in ascending order
   */
  public Set<K> keySet();

  /**
   * Returns a `Collection` view of the values contained in this map.
   * @return a collection view of the values contained in this map, sorted in ascending key order
   */
  public Collection<V> values();

  /**
   * Returns a `Set` view of the mappings contained in this map.
   * @return a set view of the mappings contained in this map, sorted in ascending key order
   */
  public Set<Map.Entry<K, V>> entrySet();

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
   * Returns a reverse-ordered view of this map.
   * @return a reverse-ordered view of this map
   */
  public SortedMap<K, V> reversed();
}
