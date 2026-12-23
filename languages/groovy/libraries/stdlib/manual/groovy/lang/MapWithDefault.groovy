import groovy.lang.MapWithDefault;

/** Use `groovy.lang.MapWithDefault` to access these members. */
class MapWithDefault {

  /** Removes all of the mappings from this map (optional operation). The map will be empty after this call returns. */
  void clear();

  /** Returns true if this map contains a mapping for the specified key. More formally, returns true if and only if this map contains a mapping for a key k such that Objects.equals(key, k). (There can be at most one such mapping.) */
  boolean containsKey(Object key);

  /** Returns true if this map maps one or more keys to the specified value. More formally, returns true if and only if this map contains at least one mapping to a value v such that Objects.equals(value, v). This operation will probably require time linear in the map size for most implementations of the Map interface. */
  boolean containsValue(Object value);

  /** Returns a Set view of the mappings contained in this map.  */
  Set<Map.Entry<K, V>> entrySet();

  /** Indicates whether some other object is "equal to" this one. */
  boolean equals(Object object);

  /** Returns the value to which the specified key is mapped, or the default value as specified by the initializing closure if this map contains no mapping for the key. */
  V get(Object key);

  /** Returns a hash code value for the object. This method is supported for the benefit of hash tables such as those provided by HashMap. */
  int hashCode();

  /** Returns true if this map contains no key-value mappings. */
  boolean isEmpty();

  /** Returns a Set view of the keys contained in this map. The set is backed by the map, so changes to the map are reflected in the set, and vice-versa. If the map is modified while an iteration over the set is in progress (except through the iterator's own remove operation), the results of the iteration are undefined. The set supports element removal, which removes the corresponding mapping from the map, via the Iterator.remove, Set.remove, removeAll, retainAll, and clear operations. It does not support the add or addAll operations. */
  Set<K> keySet();

  /** Decorates the given Map allowing a default value to be specified. Allows the behavior to be configured using autoGrow and autoShrink parameters. The value of autoShrink doesn't alter any values in the initial wrapped map, but you can start with an empty map and use putAll if you really need the minimal backing map value. */
  <K, V> public static Map<K, V> newInstance(Map<K, V> map, boolean autoGrow, boolean autoShrink, @ClosureParams(FirstParam.FirstGenericType.class)Closure<V> initClosure);

  /** Decorates the given Map allowing a default value to be specified. */
  <K, V> public static Map<K, V> newInstance(Map<K, V> map, @ClosureParams(FirstParam.FirstGenericType.class)Closure<V> initClosure);

  /** Associates the specified value with the specified key in this map. */
  V put(K key, V value);

  /** Copies all of the mappings from the specified map to this map (optional operation). The effect of this call is equivalent to that of calling put(Object,Object) put(k, v) on this map once for each mapping from key k to value v in the specified map. The behavior of this operation is undefined if the specified map is modified while the operation is in progress. */
  void putAll(Map<? extends K, ? extends V> map);

  /** Removes the mapping for a key from this map if it is present (optional operation). More formally, if this map contains a mapping from key k to value v such that Objects.equals(key, k), that mapping is removed. (The map can contain at most one such mapping.) */
  V remove(Object key);

  /** Returns the number of key-value mappings in this map. If the map contains more than Integer.MAX_VALUE elements, returns Integer.MAX_VALUE. */
  int size();

  /** Returns a Collection view of the values contained in this map.  */
  Collection<V> values();

}
