import groovy.lang.GString;

/** Use `groovy.lang.GString` to access these members. */
class GString {

  /** * Builds this object into the supplied builder. * * */
  void build(GroovyObject builder);

  /** Returns the char value at the specified index. An index ranges from zero to length() - 1. The first char value of the sequence is at index zero, the next at index one, and so on, as for array indexing. */
  char charAt(int index);

  /** Compares this object with the specified object for order. Returns a negative integer, zero, or a positive integer as this object is less than, equal to, or greater than the specified object. */
  int compareTo(Object that);

  /** Compares this GString with another GString by rendered content. */
  boolean equals(GString that);

  /** Indicates whether some other object is "equal to" this one. */
  boolean equals(Object that);

  /** Returns the rendered string as a byte array using the platform default charset. */
  byte[] getBytes();

  /** Returns the rendered string as a byte array using the supplied charset. */
  byte[] getBytes(String charset);

  /** Returns the string segments surrounding the interpolated values. */
  String[] getStrings();

  /** Returns the interpolated value at the supplied index. */
  Object getValue(int idx);

  /** Returns the number of interpolated values. */
  int getValueCount();

  /** Returns the interpolated values. */
  Object[] getValues();

  /** Returns a hash code value for the object. This method is supported for the benefit of hash tables such as those provided by HashMap. */
  int hashCode();

  /** Overloaded to implement duck typing for Strings so that any method that can't be evaluated on this object will be forwarded to the toString() object instead. */
  Object invokeMethod(String name, Object args);

  /** Returns the length of this character sequence. The length is the number of 16-bit chars in the sequence. */
  int length();

  /** Turns a String into a regular expression pattern */
  Pattern negate();

  /** Concatenates this GString with another GString. */
  GString plus(GString that);

  /** Concatenates this GString with a String. */
  GString plus(String that);

  /** Returns a CharSequence that is a subsequence of this sequence. The subsequence starts with the char value at the specified index and ends with the char value at index end - 1. The length (in chars) of the returned sequence is end - start, so if start == end then an empty sequence is returned. */
  CharSequence subSequence(int start, int end);

  /** Returns a string representation of the object. */
  String toString();

  /** * Writes this object to the given writer. * */
  Writer writeTo(Writer out);

}
