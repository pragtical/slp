import java.util.LinkedHashMap;

/**
 * Hash table and linked list implementation of the `Map` interface, with well-defined encounter order.
 */
public class LinkedHashMap extends HashMap, SequencedMap {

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
   * Constructs an empty insertion-ordered `LinkedHashMap` instance with the specified initial capacity and load factor.
   * @param initialCapacity the initial capacity
   * @param loadFactor the load factor
   * @throws IllegalArgumentException if the initial capacity is negative or the load factor is nonpositive
   */
  public LinkedHashMap(int initialCapacity, float loadFactor);

  /**
   * Constructs an empty insertion-ordered `LinkedHashMap` instance with the specified initial capacity and a default load factor (0.75).
   * @param initialCapacity the initial capacity
   * @throws IllegalArgumentException if the initial capacity is negative
   */
  public LinkedHashMap(int initialCapacity);

  /**
   * Constructs an empty insertion-ordered `LinkedHashMap` instance with the default initial capacity (16) and load factor (0.75).
   */
  public LinkedHashMap();

  /**
   * Constructs an insertion-ordered `LinkedHashMap` instance with the same mappings as the specified map.
   * @param m the map whose mappings are to be placed in this map
   * @throws NullPointerException if the specified map is null
   */
  public LinkedHashMap(Map<? extends K, ? extends V> m);

  /**
   * Constructs an empty `LinkedHashMap` instance with the specified initial capacity, load factor and ordering mode.
   * @param initialCapacity the initial capacity
   * @param loadFactor the load factor
   * @param accessOrder the ordering mode - `true` for access-order, `false` for insertion-order
   * @throws IllegalArgumentException if the initial capacity is negative or the load factor is nonpositive
   */
  public LinkedHashMap(int initialCapacity, float loadFactor, boolean accessOrder);

  /**
   * Returns `true` if this map maps one or more keys to the specified value.
   * @param value value whose presence in this map is to be tested
   * @return `true` if this map maps one or more keys to the specified value
   */
  public boolean containsValue(Object value);

  /**
   * Returns the value to which the specified key is mapped, or `null` if this map contains no mapping for the key.
   */
  public V get(Object key);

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
   * Removes all of the mappings from this map.
   */
  public void clear();

  /**
   * Returns a `Set` view of the keys contained in this map.
   * @return a set view of the keys contained in this map
   */
  public Set<K> keySet();

  /**
   * Returns a `SequencedSet` view of this map's `keySet`.
   * @return a `SequencedSet` view of this map's `keySet`
   */
  public SequencedSet<K> sequencedKeySet();

  /**
   * Returns a `Collection` view of the values contained in this map.
   * @return a view of the values contained in this map
   */
  public Collection<V> values();

  /**
   * Returns a `SequencedCollection` view of this map's `values` collection.
   * @return a `SequencedCollection` view of this map's `values` collection
   */
  public SequencedCollection<V> sequencedValues();

  /**
   * Returns a `Set` view of the mappings contained in this map.
   * @return a set view of the mappings contained in this map
   */
  public Set<Map.Entry<K, V>> entrySet();

  /**
   * Returns a `SequencedSet` view of this map's `entrySet`.
   * @return a `SequencedSet` view of this map's `entrySet`
   */
  public SequencedSet<Map.Entry<K, V>> sequencedEntrySet();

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
   * Creates a new, empty, insertion-ordered LinkedHashMap suitable for the expected number of mappings.
   * @param numMappings the expected number of mappings
   * @return the newly created map
   * @throws IllegalArgumentException if numMappings is negative
   */
  public static LinkedHashMap<K, V> newLinkedHashMap(int numMappings);

  /**
   * Returns a reverse-ordered view of this map.
   * @return a reverse-ordered view of this map
   */
  public SequencedMap<K, V> reversed();
}
