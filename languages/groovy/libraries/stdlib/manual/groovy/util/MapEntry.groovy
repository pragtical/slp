import groovy.util.MapEntry;

/** Use `groovy.util.MapEntry` to access these members. */
class MapEntry {

  /** Compares this entry with another MapEntry. */
  boolean equals(MapEntry that);

  /** Indicates whether some other object is "equal to" this one. */
  boolean equals(Object that);

  /** Call `MapEntry.getKey()`. */
  Object getKey();

  /** Call `MapEntry.getValue()`. */
  Object getValue();

  /** Returns a hash code value for the object. This method is supported for the benefit of hash tables such as those provided by HashMap. */
  int hashCode();

  /** Updates the entry key. */
  void setKey(Object key);

  /** Call `MapEntry.setValue(Object value)`. */
  Object setValue(Object value);

  /** Returns a string representation of the object. */
  String toString();

}
