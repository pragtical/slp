import groovy.xml.slurpersupport.NamespaceAwareHashMap;

/** Use `groovy.xml.slurpersupport.NamespaceAwareHashMap` to access these members. */
class NamespaceAwareHashMap {

  /** Returns true if this map contains a mapping for the specified key. */
  boolean containsKey(Object key);

  /** Returns the value to which the specified key is mapped, or null if this map contains no mapping for the key. */
  String get(Object key);

  /** Returns the prefix hints used for key normalization. */
  Map getNamespaceTagHints();

  /** Associates the specified value with the specified key in this map. If the map previously contained a mapping for the key, the old value is replaced. */
  String put(String key, String value);

  /** Copies all of the mappings from the specified map to this map. These mappings will replace any mappings that this map had for any of the keys currently in the specified map. */
  void putAll(Map<? extends String, ? extends String> m);

  /** Removes the mapping for the specified key from this map if present. */
  String remove(Object key);

  /** Sets the prefix-to-namespace hints used to normalize prefixed keys. */
  void setNamespaceTagHints(Map namespaceTagHints);

}
