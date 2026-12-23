import java.util.SequencedMap;

/**
 * A Map that has a well-defined encounter order, that supports operations at both ends, and that is reversible.
 */
public interface SequencedMap extends Map {

  /**
   * Returns a reverse-ordered view of this map.
   * @return a reverse-ordered view of this map
   */
  public SequencedMap<K, V> reversed();

  /**
   * Returns the first key-value mapping in this map, or `null` if the map is empty.
   * @return the first key-value mapping, or `null` if this map is empty
   */
  public Map.Entry<K, V> firstEntry();

  /**
   * Returns the last key-value mapping in this map, or `null` if the map is empty.
   * @return the last key-value mapping, or `null` if this map is empty
   */
  public Map.Entry<K, V> lastEntry();

  /**
   * Removes and returns the first key-value mapping in this map, or `null` if the map is empty (optional operation).
   * @return the removed first entry of this map, or `null` if this map is empty
   * @throws UnsupportedOperationException if this collection implementation does not support this operation
   */
  public Map.Entry<K, V> pollFirstEntry();

  /**
   * Removes and returns the last key-value mapping in this map, or `null` if the map is empty (optional operation).
   * @return the removed last entry of this map, or `null` if this map is empty
   * @throws UnsupportedOperationException if this collection implementation does not support this operation
   */
  public Map.Entry<K, V> pollLastEntry();

  /**
   * Inserts the given mapping into the map if it is not already present, or replaces the value of a mapping if it is already present (optional operation).
   * @param k the key
   * @param v the value
   * @return the value previously associated with k, or null if none
   * @throws UnsupportedOperationException if this collection implementation does not support this operation
   */
  public V putFirst(K k, V v);

  /**
   * Inserts the given mapping into the map if it is not already present, or replaces the value of a mapping if it is already present (optional operation).
   * @param k the key
   * @param v the value
   * @return the value previously associated with k, or null if none
   * @throws UnsupportedOperationException if this collection implementation does not support this operation
   */
  public V putLast(K k, V v);

  /**
   * Returns a `SequencedSet` view of this map's `keySet`.
   * @return a `SequencedSet` view of this map's `keySet`
   */
  public SequencedSet<K> sequencedKeySet();

  /**
   * Returns a `SequencedCollection` view of this map's `values` collection.
   * @return a `SequencedCollection` view of this map's `values` collection
   */
  public SequencedCollection<V> sequencedValues();

  /**
   * Returns a `SequencedSet` view of this map's `entrySet`.
   * @return a `SequencedSet` view of this map's `entrySet`
   */
  public SequencedSet<Map.Entry<K, V>> sequencedEntrySet();
}
