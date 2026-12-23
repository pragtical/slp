import groovy.lang.ObjectRange;

/** Use `groovy.lang.ObjectRange` to access these members. */
class ObjectRange {

  /** Iterates over all values and returns true if one value matches. */
  boolean contains(Object value);

  /** Checks whether a value is between the from and to values of a Range */
  boolean containsWithinBounds(Object value);

  /** Compares an ObjectRange to another ObjectRange. */
  boolean equals(ObjectRange that);

  /** Compares the specified object with this list for equality. Returns true if and only if the specified object is also a list, both lists have the same size, and all corresponding pairs of elements in the two lists are equal. (Two elements e1 and e2 are equal if (e1==null ? e2==null : e1.equals(e2)).) In other words, two lists are defined to be equal if they contain the same elements in the same order. */
  boolean equals(Object that);

  /** Returns the element at the specified position in this list. */
  Comparable get(int index);

  /** * The lower value in the range. * * */
  Comparable getFrom();

  /** * The upper value in the range. * * */
  Comparable getTo();

  /** Call `ObjectRange.inspect()`. */
  String inspect();

  /** * Indicates whether this is a reverse range which iterates backwards * starting from the to value and ending on the from value * * */
  boolean isReverse();

  /** Returns an iterator over the elements in this list in proper sequence. */
  Iterator<Comparable> iterator();

  /** Call `ObjectRange.size()`. */
  int size();

  /** * Forms a list by stepping through the range by the indicated interval. * * */
  List<Comparable> step(int step);

  /** * Steps through the range, calling a closure for each item. * * */
  void step(int step, Closure closure);

  /** Returns a view of the portion of this list between the specified fromIndex, inclusive, and toIndex, exclusive. (If fromIndex and toIndex are equal, the returned list is empty.) The returned list is backed by this list, so non-structural changes in the returned list are reflected in this list, and vice-versa. The returned list supports all of the optional list operations supported by this list. */
  List<Comparable> subList(int fromIndex, int toIndex);

  /** Returns a string representation of this collection. The string representation consists of a list of the collection's elements in the order they are returned by its iterator, enclosed in square brackets ("[]"). Adjacent elements are separated by the characters ", " (comma and space). Elements are converted to strings as by String.valueOf. */
  String toString();

}
