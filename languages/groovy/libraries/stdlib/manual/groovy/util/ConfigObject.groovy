import groovy.util.ConfigObject;

/** Use `groovy.util.ConfigObject` to access these members. */
class ConfigObject {

  /** Removes all of the mappings from this map (optional operation). The map will be empty after this call returns. */
  void clear();

  /** Returns a shallow copy of this ConfigObject, keys and configuration entries are not cloned. */
  ConfigObject clone();

  /** Returns true if this map contains a mapping for the specified key. More formally, returns true if and only if this map contains a mapping for a key k such that Objects.equals(key, k). (There can be at most one such mapping.) */
  boolean containsKey(Object key);

  /** Returns true if this map maps one or more keys to the specified value. More formally, returns true if and only if this map contains at least one mapping to a value v such that Objects.equals(value, v). This operation will probably require time linear in the map size for most implementations of the Map interface. */
  boolean containsValue(Object value);

  /** Returns a Set view of the mappings contained in this map.  */
  Set entrySet();

  /** A ConfigObject is a tree structure consisting of nested maps. This flattens the maps into a single level structure like a properties file */
  Map flatten();

  /** Flattens this ConfigObject populating the results into the target Map */
  Map flatten(Map target);

  /** Returns the value to which the specified key is mapped, or null if this map contains no mapping for the key. */
  Object get(Object key);

  /** Returns the config resource that produced this object. */
  URL getConfigFile();

  /** Overrides the default getProperty implementation to create nested ConfigObject instances on demand for non-existent keys */
  Object getProperty(String name);

  /** Returns true if this map contains no key-value mappings. */
  boolean isEmpty();

  /** Checks if a config option is set. Example usage: */
  Boolean isSet(String option);

  /** Returns a Set view of the keys contained in this map. The set is backed by the map, so changes to the map are reflected in the set, and vice-versa. If the map is modified while an iteration over the set is in progress (except through the iterator's own remove operation), the results of the iteration are undefined. The set supports element removal, which removes the corresponding mapping from the map, via the Iterator.remove, Set.remove, removeAll, retainAll, and clear operations. It does not support the add or addAll operations. */
  Set keySet();

  /** Merges the given map with this ConfigObject overriding any matching configuration entries in this ConfigObject */
  Map merge(ConfigObject other);

  /** Renders this config object using config-script syntax. */
  String prettyPrint();

  /** Associates the specified value with the specified key in this map (optional operation). If the map previously contained a mapping for the key, the old value is replaced by the specified value. (A map m is said to contain a mapping for a key k if and only if containsKey(Object) m.containsKey(k) would return true.) */
  Object put(Object key, Object value);

  /** Copies all of the mappings from the specified map to this map (optional operation). The effect of this call is equivalent to that of calling put(Object,Object) put(k, v) on this map once for each mapping from key k to value v in the specified map. The behavior of this operation is undefined if the specified map is modified while the operation is in progress. */
  void putAll(Map m);

  /** Removes the mapping for a key from this map if it is present (optional operation). More formally, if this map contains a mapping from key k to value v such that Objects.equals(key, k), that mapping is removed. (The map can contain at most one such mapping.) */
  Object remove(Object key);

  /** Updates the config resource associated with this object. */
  void setConfigFile(URL configFile);

  /** Returns the number of key-value mappings in this map. If the map contains more than Integer.MAX_VALUE elements, returns Integer.MAX_VALUE. */
  int size();

  /** Converts this ConfigObject into the java.util.Properties format, flattening the tree structure beforehand */
  Properties toProperties();

  /** Converts this ConfigObject ino the java.util.Properties format, flatten the tree and prefixing all entries with the given prefix */
  Properties toProperties(String prefix);

  /** Returns a string representation of the object. */
  String toString();

  /** Returns a Collection view of the values contained in this map.  */
  Collection values();

  /** Writes this config object into a String serialized representation which can later be parsed back using the parse() method */
  Writer writeTo(Writer outArg);

}
