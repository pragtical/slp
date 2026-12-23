import groovy.lang.NamedValue;

/** Use `groovy.lang.NamedValue` to access these members. */
class NamedValue {

  /** Indicates whether some other object is "equal to" this one. */
  boolean equals(Object o);

  /** Returns the name. */
  String getName();

  /** Returns the value. */
  T getVal();

  /** Returns a hash code value for the object. This method is supported for the benefit of hash tables such as those provided by HashMap. */
  int hashCode();

  /** Returns a string representation of the object. */
  String toString();

  /** Returns the formatted name=value representation using the supplied formatting options. */
  String toString(Map<String, Object> options);

}
