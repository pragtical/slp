import java.util.concurrent.ConcurrentHashMap;

/**
 * A hash table supporting full concurrency of retrievals and high expected concurrency for updates.
 */
public class ConcurrentHashMap extends AbstractMap, ConcurrentMap, Serializable {

  /**
   * Creates a new, empty map with the default initial table size (16).
   */
  public ConcurrentHashMap();

  /**
   * Creates a new, empty map with an initial table size accommodating the specified number of elements without the need to dynamically resize.
   * @param initialCapacity The implementation performs internal sizing to accommodate this many elements.
   * @throws IllegalArgumentException if the initial capacity of elements is negative
   */
  public ConcurrentHashMap(int initialCapacity);

  /**
   * Creates a new map with the same mappings as the given map.
   * @param m the map
   */
  public ConcurrentHashMap(Map<? extends K, ? extends V> m);

  /**
   * Creates a new, empty map with an initial table size based on the given number of elements (`initialCapacity`) and initial table density (`loadFactor`).
   * @param initialCapacity the initial capacity. The implementation performs internal sizing to accommodate this many elements, given the specified load factor.
   * @param loadFactor the load factor (table density) for establishing the initial table size
   * @throws IllegalArgumentException if the initial capacity of elements is negative or the load factor is nonpositive
   */
  public ConcurrentHashMap(int initialCapacity, float loadFactor);

  /**
   * Creates a new, empty map with an initial table size based on the given number of elements (`initialCapacity`), initial table density (`loadFactor`), and number of concurrently updating threads (`concurrencyLevel`).
   * @param initialCapacity the initial capacity. The implementation performs internal sizing to accommodate this many elements, given the specified load factor.
   * @param loadFactor the load factor (table density) for establishing the initial table size
   * @param concurrencyLevel the estimated number of concurrently updating threads. The implementation may use this value as a sizing hint.
   * @throws IllegalArgumentException if the initial capacity is negative or the load factor or concurrencyLevel are nonpositive
   */
  public ConcurrentHashMap(int initialCapacity, float loadFactor, int concurrencyLevel);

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
   * Returns the value to which the specified key is mapped, or `null` if this map contains no mapping for the key.
   * @throws NullPointerException if the specified key is null
   */
  public V get(Object key);

  /**
   * Tests if the specified object is a key in this table.
   * @param key possible key
   * @return `true` if and only if the specified object is a key in this table, as determined by the `equals` method; `false` otherwise
   * @throws NullPointerException if the specified key is null
   */
  public boolean containsKey(Object key);

  /**
   * Returns `true` if this map maps one or more keys to the specified value.
   * @param value value whose presence in this map is to be tested
   * @return `true` if this map maps one or more keys to the specified value
   * @throws NullPointerException if the specified value is null
   */
  public boolean containsValue(Object value);

  /**
   * Maps the specified key to the specified value in this table.
   * @param key key with which the specified value is to be associated
   * @param value value to be associated with the specified key
   * @return the previous value associated with `key`, or `null` if there was no mapping for `key`
   * @throws NullPointerException if the specified key or value is null
   */
  public V put(K key, V value);

  /**
   * Copies all of the mappings from the specified map to this one.
   * @param m mappings to be stored in this map
   */
  public void putAll(Map<? extends K, ? extends V> m);

  /**
   * Removes the key (and its corresponding value) from this map.
   * @param key the key that needs to be removed
   * @return the previous value associated with `key`, or `null` if there was no mapping for `key`
   * @throws NullPointerException if the specified key is null
   */
  public V remove(Object key);

  /**
   * Removes all of the mappings from this map.
   */
  public void clear();

  /**
   * Returns a `Set` view of the keys contained in this map.
   * @return the set view
   */
  public KeySetView<K, V> keySet();

  /**
   * Returns a `Collection` view of the values contained in this map.
   * @return the collection view
   */
  public Collection<V> values();

  /**
   * Returns a `Set` view of the mappings contained in this map.
   * @return the set view
   */
  public Set<Map.Entry<K, V>> entrySet();

  /**
   * Returns the hash code value for this `Map`, i.e., the sum of, for each key-value pair in the map, `key.hashCode() ^ value.hashCode()`.
   * @return the hash code value for this map
   */
  public int hashCode();

  /**
   * Returns a string representation of this map.
   * @return a string representation of this map
   */
  public String toString();

  /**
   * Compares the specified object with this map for equality.
   * @param o object to be compared for equality with this map
   * @return `true` if the specified object is equal to this map
   */
  public boolean equals(Object o);

  /**
   * {@inheritDoc ConcurrentMap}
   * @return the previous value associated with the specified key, or `null` if there was no mapping for the key
   * @throws NullPointerException if the specified key or value is null
   */
  public V putIfAbsent(K key, V value);

  /**
   * {@inheritDoc ConcurrentMap}
   * @throws NullPointerException if the specified key is null
   * @return {@inheritDoc ConcurrentMap}
   */
  public boolean remove(Object key, Object value);

  /**
   * {@inheritDoc ConcurrentMap}
   * @throws NullPointerException if any of the arguments are null
   * @return {@inheritDoc ConcurrentMap}
   */
  public boolean replace(K key, V oldValue, V newValue);

  /**
   * {@inheritDoc ConcurrentMap}
   * @return the previous value associated with the specified key, or `null` if there was no mapping for the key
   * @throws NullPointerException if the specified key or value is null
   */
  public V replace(K key, V value);

  /**
   * Returns the value to which the specified key is mapped, or the given default value if this map contains no mapping for the key.
   * @param key the key whose associated value is to be returned
   * @param defaultValue the value to return if this map contains no mapping for the given key
   * @return the mapping for the key, if present; else the default value
   * @throws NullPointerException if the specified key is null
   */
  public V getOrDefault(Object key, V defaultValue);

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
   * If the specified key is not already associated with a value, attempts to compute its value using the given mapping function and enters it into this map unless `null`.
   * @param key key with which the specified value is to be associated
   * @param mappingFunction the function to compute a value
   * @return the current (existing or computed) value associated with the specified key, or null if the computed value is null
   * @throws NullPointerException if the specified key or mappingFunction is null
   * @throws IllegalStateException if the computation detectably attempts a recursive update to this map that would otherwise never complete
   * @throws RuntimeException or Error if the mappingFunction does so, in which case the mapping is left unestablished
   */
  public V computeIfAbsent(K key, Function<? super K, ? extends V> mappingFunction);

  /**
   * If the value for the specified key is present, attempts to compute a new mapping given the key and its current mapped value.
   * @param key key with which a value may be associated
   * @param remappingFunction the function to compute a value
   * @return the new value associated with the specified key, or null if none
   * @throws NullPointerException if the specified key or remappingFunction is null
   * @throws IllegalStateException if the computation detectably attempts a recursive update to this map that would otherwise never complete
   * @throws RuntimeException or Error if the remappingFunction does so, in which case the mapping is unchanged
   */
  public V computeIfPresent(K key, BiFunction<? super K, ? super V, ? extends V> remappingFunction);

  /**
   * Attempts to compute a mapping for the specified key and its current mapped value (or `null` if there is no current mapping).
   * @param key key with which the specified value is to be associated
   * @param remappingFunction the function to compute a value
   * @return the new value associated with the specified key, or null if none
   * @throws NullPointerException if the specified key or remappingFunction is null
   * @throws IllegalStateException if the computation detectably attempts a recursive update to this map that would otherwise never complete
   * @throws RuntimeException or Error if the remappingFunction does so, in which case the mapping is unchanged
   */
  public V compute(K key, BiFunction<? super K, ? super V, ? extends V> remappingFunction);

  /**
   * If the specified key is not already associated with a (non-null) value, associates it with the given value.
   * @param key key with which the specified value is to be associated
   * @param value the value to use if absent
   * @param remappingFunction the function to recompute a value if present
   * @return the new value associated with the specified key, or null if none
   * @throws NullPointerException if the specified key or the remappingFunction is null
   * @throws RuntimeException or Error if the remappingFunction does so, in which case the mapping is unchanged
   */
  public V merge(K key, V value, BiFunction<? super V, ? super V, ? extends V> remappingFunction);

  /**
   * Tests if some key maps into the specified value in this table.
   * @param value a value to search for
   * @return `true` if and only if some key maps to the `value` argument in this table as determined by the `equals` method; `false` otherwise
   * @throws NullPointerException if the specified value is null
   */
  public boolean contains(Object value);

  /**
   * Returns an enumeration of the keys in this table.
   * @return an enumeration of the keys in this table
   */
  public Enumeration<K> keys();

  /**
   * Returns an enumeration of the values in this table.
   * @return an enumeration of the values in this table
   */
  public Enumeration<V> elements();

  /**
   * Returns the number of mappings.
   * @return the number of mappings
   */
  public long mappingCount();

  /**
   * Creates a new `Set` backed by a ConcurrentHashMap from the given type to `Boolean.TRUE`.
   * @return the new set
   */
  public static KeySetView<K, Boolean> newKeySet();

  /**
   * Creates a new `Set` backed by a ConcurrentHashMap from the given type to `Boolean.TRUE`.
   * @param initialCapacity The implementation performs internal sizing to accommodate this many elements.
   * @return the new set
   * @throws IllegalArgumentException if the initial capacity of elements is negative
   */
  public static KeySetView<K, Boolean> newKeySet(int initialCapacity);

  /**
   * Returns a `Set` view of the keys in this map, using the given common mapped value for any additions (i.e., `Collection#add` and `Collection#addAll(Collection)`).
   * @param mappedValue the mapped value to use for any additions
   * @return the set view
   * @throws NullPointerException if the mappedValue is null
   */
  public KeySetView<K, V> keySet(V mappedValue);

  /**
   * Performs the given `bulk` action for each (key, value).
   * @param parallelismThreshold the (estimated) number of elements needed for this operation to be executed in parallel
   * @param action the action
   */
  public void forEach(long parallelismThreshold, BiConsumer<? super K, ? super V> action);

  /**
   * Performs the given `bulk` action for each non-null transformation of each (key, value).
   * @param parallelismThreshold the (estimated) number of elements needed for this operation to be executed in parallel
   * @param transformer a function returning the transformation for an element, or null if there is no transformation (in which case the action is not applied)
   * @param action the action
   */
  public void forEach(long parallelismThreshold, BiFunction<? super K, ? super V, ? extends U> transformer, Consumer<? super U> action);

  /**
   * Returns a non-null result from applying the given `bulk` search function on each (key, value), or null if none.
   * @param parallelismThreshold the (estimated) number of elements needed for this operation to be executed in parallel
   * @param searchFunction a function returning a non-null result on success, else null
   * @return a non-null result from applying the given search function on each (key, value), or null if none
   */
  public U search(long parallelismThreshold, BiFunction<? super K, ? super V, ? extends U> searchFunction);

  /**
   * Returns the result of accumulating the given `bulk` transformation of all (key, value) pairs using the given reducer to combine values, or null if none.
   * @param parallelismThreshold the (estimated) number of elements needed for this operation to be executed in parallel
   * @param transformer a function returning the transformation for an element, or null if there is no transformation (in which case it is not combined)
   * @param reducer a commutative associative combining function
   * @return the result of accumulating the given transformation of all (key, value) pairs
   */
  public U reduce(long parallelismThreshold, BiFunction<? super K, ? super V, ? extends U> transformer, BiFunction<? super U, ? super U, ? extends U> reducer);

  /**
   * Returns the result of accumulating the given `bulk` transformation of all (key, value) pairs using the given reducer to combine values, and the given basis as an identity value.
   * @param parallelismThreshold the (estimated) number of elements needed for this operation to be executed in parallel
   * @param transformer a function returning the transformation for an element
   * @param basis the identity (initial default value) for the reduction
   * @param reducer a commutative associative combining function
   * @return the result of accumulating the given transformation of all (key, value) pairs
   */
  public double reduceToDouble(long parallelismThreshold, ToDoubleBiFunction<? super K, ? super V> transformer, double basis, DoubleBinaryOperator reducer);

  /**
   * Returns the result of accumulating the given `bulk` transformation of all (key, value) pairs using the given reducer to combine values, and the given basis as an identity value.
   * @param parallelismThreshold the (estimated) number of elements needed for this operation to be executed in parallel
   * @param transformer a function returning the transformation for an element
   * @param basis the identity (initial default value) for the reduction
   * @param reducer a commutative associative combining function
   * @return the result of accumulating the given transformation of all (key, value) pairs
   */
  public long reduceToLong(long parallelismThreshold, ToLongBiFunction<? super K, ? super V> transformer, long basis, LongBinaryOperator reducer);

  /**
   * Returns the result of accumulating the given `bulk` transformation of all (key, value) pairs using the given reducer to combine values, and the given basis as an identity value.
   * @param parallelismThreshold the (estimated) number of elements needed for this operation to be executed in parallel
   * @param transformer a function returning the transformation for an element
   * @param basis the identity (initial default value) for the reduction
   * @param reducer a commutative associative combining function
   * @return the result of accumulating the given transformation of all (key, value) pairs
   */
  public int reduceToInt(long parallelismThreshold, ToIntBiFunction<? super K, ? super V> transformer, int basis, IntBinaryOperator reducer);

  /**
   * Performs the given `bulk` action for each key.
   * @param parallelismThreshold the (estimated) number of elements needed for this operation to be executed in parallel
   * @param action the action
   */
  public void forEachKey(long parallelismThreshold, Consumer<? super K> action);

  /**
   * Performs the given `bulk` action for each non-null transformation of each key.
   * @param parallelismThreshold the (estimated) number of elements needed for this operation to be executed in parallel
   * @param transformer a function returning the transformation for an element, or null if there is no transformation (in which case the action is not applied)
   * @param action the action
   */
  public void forEachKey(long parallelismThreshold, Function<? super K, ? extends U> transformer, Consumer<? super U> action);

  /**
   * Returns a non-null result from applying the given `bulk` search function on each key, or null if none.
   * @param parallelismThreshold the (estimated) number of elements needed for this operation to be executed in parallel
   * @param searchFunction a function returning a non-null result on success, else null
   * @return a non-null result from applying the given search function on each key, or null if none
   */
  public U searchKeys(long parallelismThreshold, Function<? super K, ? extends U> searchFunction);

  /**
   * Returns the result of `bulk` accumulating all keys using the given reducer to combine values, or null if none.
   * @param parallelismThreshold the (estimated) number of elements needed for this operation to be executed in parallel
   * @param reducer a commutative associative combining function
   * @return the result of accumulating all keys using the given reducer to combine values, or null if none
   */
  public K reduceKeys(long parallelismThreshold, BiFunction<? super K, ? super K, ? extends K> reducer);

  /**
   * Returns the result of `bulk` accumulating the given transformation of all keys using the given reducer to combine values, or null if none.
   * @param parallelismThreshold the (estimated) number of elements needed for this operation to be executed in parallel
   * @param transformer a function returning the transformation for an element, or null if there is no transformation (in which case it is not combined)
   * @param reducer a commutative associative combining function
   * @return the result of accumulating the given transformation of all keys
   */
  public U reduceKeys(long parallelismThreshold, Function<? super K, ? extends U> transformer, BiFunction<? super U, ? super U, ? extends U> reducer);

  /**
   * Returns the result of `bulk` accumulating the given transformation of all keys using the given reducer to combine values, and the given basis as an identity value.
   * @param parallelismThreshold the (estimated) number of elements needed for this operation to be executed in parallel
   * @param transformer a function returning the transformation for an element
   * @param basis the identity (initial default value) for the reduction
   * @param reducer a commutative associative combining function
   * @return the result of accumulating the given transformation of all keys
   */
  public double reduceKeysToDouble(long parallelismThreshold, ToDoubleFunction<? super K> transformer, double basis, DoubleBinaryOperator reducer);

  /**
   * Returns the result of `bulk` accumulating the given transformation of all keys using the given reducer to combine values, and the given basis as an identity value.
   * @param parallelismThreshold the (estimated) number of elements needed for this operation to be executed in parallel
   * @param transformer a function returning the transformation for an element
   * @param basis the identity (initial default value) for the reduction
   * @param reducer a commutative associative combining function
   * @return the result of accumulating the given transformation of all keys
   */
  public long reduceKeysToLong(long parallelismThreshold, ToLongFunction<? super K> transformer, long basis, LongBinaryOperator reducer);

  /**
   * Returns the result of `bulk` accumulating the given transformation of all keys using the given reducer to combine values, and the given basis as an identity value.
   * @param parallelismThreshold the (estimated) number of elements needed for this operation to be executed in parallel
   * @param transformer a function returning the transformation for an element
   * @param basis the identity (initial default value) for the reduction
   * @param reducer a commutative associative combining function
   * @return the result of accumulating the given transformation of all keys
   */
  public int reduceKeysToInt(long parallelismThreshold, ToIntFunction<? super K> transformer, int basis, IntBinaryOperator reducer);

  /**
   * Performs the given `bulk` action for each value.
   * @param parallelismThreshold the (estimated) number of elements needed for this operation to be executed in parallel
   * @param action the action
   */
  public void forEachValue(long parallelismThreshold, Consumer<? super V> action);

  /**
   * Performs the given `bulk` action for each non-null transformation of each value.
   * @param parallelismThreshold the (estimated) number of elements needed for this operation to be executed in parallel
   * @param transformer a function returning the transformation for an element, or null if there is no transformation (in which case the action is not applied)
   * @param action the action
   */
  public void forEachValue(long parallelismThreshold, Function<? super V, ? extends U> transformer, Consumer<? super U> action);

  /**
   * Returns a non-null result from `bulk` applying the given search function on each value, or null if none.
   * @param parallelismThreshold the (estimated) number of elements needed for this operation to be executed in parallel
   * @param searchFunction a function returning a non-null result on success, else null
   * @return a non-null result from applying the given search function on each value, or null if none
   */
  public U searchValues(long parallelismThreshold, Function<? super V, ? extends U> searchFunction);

  /**
   * Returns the result of `bulk` accumulating all values using the given reducer to combine values, or null if none.
   * @param parallelismThreshold the (estimated) number of elements needed for this operation to be executed in parallel
   * @param reducer a commutative associative combining function
   * @return the result of accumulating all values
   */
  public V reduceValues(long parallelismThreshold, BiFunction<? super V, ? super V, ? extends V> reducer);

  /**
   * Returns the result of `bulk` accumulating the given transformation of all values using the given reducer to combine values, or null if none.
   * @param parallelismThreshold the (estimated) number of elements needed for this operation to be executed in parallel
   * @param transformer a function returning the transformation for an element, or null if there is no transformation (in which case it is not combined)
   * @param reducer a commutative associative combining function
   * @return the result of accumulating the given transformation of all values
   */
  public U reduceValues(long parallelismThreshold, Function<? super V, ? extends U> transformer, BiFunction<? super U, ? super U, ? extends U> reducer);

  /**
   * Returns the result of `bulk` accumulating the given transformation of all values using the given reducer to combine values, and the given basis as an identity value.
   * @param parallelismThreshold the (estimated) number of elements needed for this operation to be executed in parallel
   * @param transformer a function returning the transformation for an element
   * @param basis the identity (initial default value) for the reduction
   * @param reducer a commutative associative combining function
   * @return the result of accumulating the given transformation of all values
   */
  public double reduceValuesToDouble(long parallelismThreshold, ToDoubleFunction<? super V> transformer, double basis, DoubleBinaryOperator reducer);

  /**
   * Returns the result of `bulk` accumulating the given transformation of all values using the given reducer to combine values, and the given basis as an identity value.
   * @param parallelismThreshold the (estimated) number of elements needed for this operation to be executed in parallel
   * @param transformer a function returning the transformation for an element
   * @param basis the identity (initial default value) for the reduction
   * @param reducer a commutative associative combining function
   * @return the result of accumulating the given transformation of all values
   */
  public long reduceValuesToLong(long parallelismThreshold, ToLongFunction<? super V> transformer, long basis, LongBinaryOperator reducer);

  /**
   * Returns the result of `bulk` accumulating the given transformation of all values using the given reducer to combine values, and the given basis as an identity value.
   * @param parallelismThreshold the (estimated) number of elements needed for this operation to be executed in parallel
   * @param transformer a function returning the transformation for an element
   * @param basis the identity (initial default value) for the reduction
   * @param reducer a commutative associative combining function
   * @return the result of accumulating the given transformation of all values
   */
  public int reduceValuesToInt(long parallelismThreshold, ToIntFunction<? super V> transformer, int basis, IntBinaryOperator reducer);

  /**
   * Performs the given `bulk` action for each entry.
   * @param parallelismThreshold the (estimated) number of elements needed for this operation to be executed in parallel
   * @param action the action
   */
  public void forEachEntry(long parallelismThreshold, Consumer<? super Map.Entry<K, V>> action);

  /**
   * Performs the given `bulk` action for each non-null transformation of each entry.
   * @param parallelismThreshold the (estimated) number of elements needed for this operation to be executed in parallel
   * @param transformer a function returning the transformation for an element, or null if there is no transformation (in which case the action is not applied)
   * @param action the action
   */
  public void forEachEntry(long parallelismThreshold, Function<Map.Entry<K, V>, ? extends U> transformer, Consumer<? super U> action);

  /**
   * Returns a non-null result from `bulk` applying the given search function on each entry, or null if none.
   * @param parallelismThreshold the (estimated) number of elements needed for this operation to be executed in parallel
   * @param searchFunction a function returning a non-null result on success, else null
   * @return a non-null result from applying the given search function on each entry, or null if none
   */
  public U searchEntries(long parallelismThreshold, Function<Map.Entry<K, V>, ? extends U> searchFunction);

  /**
   * Returns the result of `bulk` accumulating all entries using the given reducer to combine values, or null if none.
   * @param parallelismThreshold the (estimated) number of elements needed for this operation to be executed in parallel
   * @param reducer a commutative associative combining function
   * @return the result of accumulating all entries
   */
  public Map.Entry<K, V> reduceEntries(long parallelismThreshold, BiFunction<Map.Entry<K, V>, Map.Entry<K, V>, ? extends Map.Entry<K, V>> reducer);

  /**
   * Returns the result of `bulk` accumulating the given transformation of all entries using the given reducer to combine values, or null if none.
   * @param parallelismThreshold the (estimated) number of elements needed for this operation to be executed in parallel
   * @param transformer a function returning the transformation for an element, or null if there is no transformation (in which case it is not combined)
   * @param reducer a commutative associative combining function
   * @return the result of accumulating the given transformation of all entries
   */
  public U reduceEntries(long parallelismThreshold, Function<Map.Entry<K, V>, ? extends U> transformer, BiFunction<? super U, ? super U, ? extends U> reducer);

  /**
   * Returns the result of `bulk` accumulating the given transformation of all entries using the given reducer to combine values, and the given basis as an identity value.
   * @param parallelismThreshold the (estimated) number of elements needed for this operation to be executed in parallel
   * @param transformer a function returning the transformation for an element
   * @param basis the identity (initial default value) for the reduction
   * @param reducer a commutative associative combining function
   * @return the result of accumulating the given transformation of all entries
   */
  public double reduceEntriesToDouble(long parallelismThreshold, ToDoubleFunction<Map.Entry<K, V>> transformer, double basis, DoubleBinaryOperator reducer);

  /**
   * Returns the result of `bulk` accumulating the given transformation of all entries using the given reducer to combine values, and the given basis as an identity value.
   * @param parallelismThreshold the (estimated) number of elements needed for this operation to be executed in parallel
   * @param transformer a function returning the transformation for an element
   * @param basis the identity (initial default value) for the reduction
   * @param reducer a commutative associative combining function
   * @return the result of accumulating the given transformation of all entries
   */
  public long reduceEntriesToLong(long parallelismThreshold, ToLongFunction<Map.Entry<K, V>> transformer, long basis, LongBinaryOperator reducer);

  /**
   * Returns the result of `bulk` accumulating the given transformation of all entries using the given reducer to combine values, and the given basis as an identity value.
   * @param parallelismThreshold the (estimated) number of elements needed for this operation to be executed in parallel
   * @param transformer a function returning the transformation for an element
   * @param basis the identity (initial default value) for the reduction
   * @param reducer a commutative associative combining function
   * @return the result of accumulating the given transformation of all entries
   */
  public int reduceEntriesToInt(long parallelismThreshold, ToIntFunction<Map.Entry<K, V>> transformer, int basis, IntBinaryOperator reducer);
}
