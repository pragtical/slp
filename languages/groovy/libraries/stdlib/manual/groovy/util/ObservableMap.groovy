import groovy.util.ObservableMap;

/** Use `groovy.util.ObservableMap` to access these members. */
class ObservableMap {

  /** Registers a listener for all observable map events. */
  void addPropertyChangeListener(PropertyChangeListener listener);

  /** Registers a listener for a named bound property. */
  void addPropertyChangeListener(String propertyName, PropertyChangeListener listener);

  /** Resolves an enum constant from its ordinal. */
  static ObservableMap.ChangeType resolve(int ordinal);

  /** Removes all of the mappings from this map (optional operation). The map will be empty after this call returns. */
  void clear();

  /** Returns true if this map contains a mapping for the specified key. More formally, returns true if and only if this map contains a mapping for a key k such that Objects.equals(key, k). (There can be at most one such mapping.) */
  boolean containsKey(Object key);

  /** Returns true if this map maps one or more keys to the specified value. More formally, returns true if and only if this map contains at least one mapping to a value v such that Objects.equals(value, v). This operation will probably require time linear in the map size for most implementations of the Map interface. */
  boolean containsValue(Object value);

  /** Returns a Set view of the mappings contained in this map.  */
  Set entrySet();

  /** Indicates whether some other object is "equal to" this one. */
  boolean equals(Object o);

  /** Returns the value to which the specified key is mapped, or null if this map contains no mapping for the key. */
  Object get(Object key);

  /** Returns an unmodifiable snapshot view of the backing map. */
  Map getContent();

  /** Returns listeners registered for all properties. */
  PropertyChangeListener[] getPropertyChangeListeners();

  /** Returns listeners registered for a named property. */
  PropertyChangeListener[] getPropertyChangeListeners(String propertyName);

  /** Returns the current map size as a bound property value. */
  int getSize();

  /** Returns a hash code value for the object. This method is supported for the benefit of hash tables such as those provided by HashMap. */
  int hashCode();

  /** Reports whether listeners are registered for a named property. */
  boolean hasListeners(String propertyName);

  /** Returns true if this map contains no key-value mappings. */
  boolean isEmpty();

  /** Returns a Set view of the keys contained in this map. The set is backed by the map, so changes to the map are reflected in the set, and vice-versa. If the map is modified while an iteration over the set is in progress (except through the iterator's own remove operation), the results of the iteration are undefined. The set supports element removal, which removes the corresponding mapping from the map, via the Iterator.remove, Set.remove, removeAll, retainAll, and clear operations. It does not support the add or addAll operations. */
  Set keySet();

  /** Returns the nested property events. */
  ObservableMap.PropertyEvent[] getEvents();

  /** Returns the removed entries. */
  Map getValues();

  /** Returns the specialized event type. */
  ObservableMap.ChangeType getChangeType();

  /** Returns the specialized event type ordinal. */
  int getType();

  /** Returns the specialized event type name. */
  String getTypeAsString();

  /** Associates the specified value with the specified key in this map (optional operation). If the map previously contained a mapping for the key, the old value is replaced by the specified value. (A map m is said to contain a mapping for a key k if and only if containsKey(Object) m.containsKey(k) would return true.) */
  Object put(Object key, Object value);

  /** Copies all of the mappings from the specified map to this map (optional operation). The effect of this call is equivalent to that of calling put(Object,Object) put(k, v) on this map once for each mapping from key k to value v in the specified map. The behavior of this operation is undefined if the specified map is modified while the operation is in progress. */
  void putAll(Map map);

  /** Removes the mapping for a key from this map if it is present (optional operation). More formally, if this map contains a mapping from key k to value v such that Objects.equals(key, k), that mapping is removed. (The map can contain at most one such mapping.) */
  Object remove(Object key);

  /** Removes a listener registered for all properties. */
  void removePropertyChangeListener(PropertyChangeListener listener);

  /** Removes a listener registered for a named property. */
  void removePropertyChangeListener(String propertyName, PropertyChangeListener listener);

  /** Returns the number of key-value mappings in this map. If the map contains more than Integer.MAX_VALUE elements, returns Integer.MAX_VALUE. */
  int size();

  /** Returns a Collection view of the values contained in this map.  */
  Collection values();

}
