import java.util.concurrent.ConcurrentNavigableMap;

/**
 * A `ConcurrentMap` supporting `NavigableMap` operations, and recursively so for its navigable sub-maps.
 */
public interface ConcurrentNavigableMap extends ConcurrentMap, NavigableMap {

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
   * Returns a reverse order view of the mappings contained in this map.
   * @return a reverse order view of this map
   */
  public ConcurrentNavigableMap<K, V> descendingMap();

  /**
   * Returns a `NavigableSet` view of the keys contained in this map.
   * @return a navigable set view of the keys in this map
   */
  public NavigableSet<K> navigableKeySet();

  /**
   * Returns a `NavigableSet` view of the keys contained in this map.
   * @return a navigable set view of the keys in this map
   */
  public NavigableSet<K> keySet();

  /**
   * Returns a reverse order `NavigableSet` view of the keys contained in this map.
   * @return a reverse order navigable set view of the keys in this map
   */
  public NavigableSet<K> descendingKeySet();
}
