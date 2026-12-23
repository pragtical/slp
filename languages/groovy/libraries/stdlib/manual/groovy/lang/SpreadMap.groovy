import groovy.lang.SpreadMap;

/** Use `groovy.lang.SpreadMap` to access these members. */
class SpreadMap {

  /** Compares this spread map with another spread map using Groovy equality. */
  boolean equals(SpreadMap that);

  /** Compares the specified object with this map for equality. Returns true if the given object is also a map and the two maps represent the same mappings. More formally, two maps m1 and m2 represent the same mappings if m1.entrySet().equals(m2.entrySet()). This ensures that the equals method works properly across different implementations of the Map interface. */
  boolean equals(Object that);

  /** Returns the hash code value for this map. The hash code of a map is defined to be the sum of the hash codes of each entry in the map's entrySet() view. This ensures that m1.equals(m2) implies that m1.hashCode()==m2.hashCode() for any two maps m1 and m2, as required by the general contract of Object.hashCode. */
  int hashCode();

  /** Always throws because spread maps are immutable. */
  Object put(Object key, Object value);

  /** Always throws because spread maps are immutable. */
  void putAll(Map t);

  /** Always throws because spread maps are immutable. */
  Object remove(Object key);

  /** &copy; 2003-2022 The Apache Software FoundationLicensed under the Apache license. https://docs.groovy-lang.org/6.0.1/html/gapi/groovy/lang/SpreadMap.html */
  String toString();

}
