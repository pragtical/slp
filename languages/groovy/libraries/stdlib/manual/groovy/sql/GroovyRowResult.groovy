import groovy.sql.GroovyRowResult;

/** Use `groovy.sql.GroovyRowResult` to access these members. */
class GroovyRowResult {

  /** Removes all of the mappings from this map (optional operation). The map will be empty after this call returns. */
  void clear();

  /** Checks if the result contains (ignoring case) the given key. */
  boolean containsKey(Object key);

  /** Returns true if this map maps one or more keys to the specified value. More formally, returns true if and only if this map contains at least one mapping to a value v such that Objects.equals(value, v). This operation will probably require time linear in the map size for most implementations of the Map interface. */
  boolean containsValue(Object value);

  /** Returns a Set view of the mappings contained in this map.  */
  Set<Map.Entry<String, Object>> entrySet();

  /** Indicates whether some other object is "equal to" this one. */
  boolean equals(Object o);

  /** Find the property value for the given name (ignoring case). */
  Object get(Object property);

  /** Retrieve the value of the property by its index. A negative index will count backwards from the last column. */
  Object getAt(int index);

  /** Retrieve the value of the property by its (case-insensitive) name. */
  Object getProperty(String property);

  /** Returns a hash code value for the object. This method is supported for the benefit of hash tables such as those provided by HashMap. */
  int hashCode();

  /** Returns true if this map contains no key-value mappings. */
  boolean isEmpty();

  /** Returns a Set view of the keys contained in this map. The set is backed by the map, so changes to the map are reflected in the set, and vice-versa. If the map is modified while an iteration over the set is in progress (except through the iterator's own remove operation), the results of the iteration are undefined. The set supports element removal, which removes the corresponding mapping from the map, via the Iterator.remove, Set.remove, removeAll, retainAll, and clear operations. It does not support the add or addAll operations. */
  Set<String> keySet();

  /** Associates the specified value with the specified property name in this result. */
  Object put(String key, Object value);

  /** Copies all of the mappings from the specified map to this result. If the map contains different case versions of the same (case-insensitive) key only the last (according to the natural ordering of the supplied map) will remain after the putAll method has returned. */
  void putAll(Map<? extends String, ?> t);

  /** Removes the mapping for the supplied key using case-insensitive key matching. */
  Object remove(Object rawKey);

  /** Returns the number of key-value mappings in this map. If the map contains more than Integer.MAX_VALUE elements, returns Integer.MAX_VALUE. */
  int size();

  /** Returns this row in standard map form. */
  String toString();

  /** Returns a Collection view of the values contained in this map.  */
  Collection<Object> values();

}
