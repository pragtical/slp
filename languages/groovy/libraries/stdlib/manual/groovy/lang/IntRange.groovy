import groovy.lang.IntRange;

/** Use `groovy.lang.IntRange` to access these members. */
class IntRange {

  /** Creates a new NumberRange with the same from and to as this IntRange but with a step size of stepSize. */
  <T extends Number & Comparable> public NumberRange by(T stepSize);

  /** Returns true if this collection contains the specified element. More formally, returns true if and only if this collection contains at least one element e such that Objects.equals(o, e). */
  boolean contains(Object value);

  /** Returns true if this collection contains all of the elements in the specified collection. */
  boolean containsAll(Collection other);

  /** * Indicates whether an object is greater than or equal to the from * value for the range and less than or equal to the to value. * */
  boolean containsWithinBounds(Object o);

  /** Compares an IntRange to another IntRange. */
  boolean equals(IntRange that);

  /** Determines if this object is equal to another object. Delegates to AbstractList.equals if that is anything other than an IntRange. */
  boolean equals(Object that);

  /** Returns the element at the specified position in this list. */
  Integer get(int index);

  /** * The lower value in the range. * * */
  Integer getFrom();

  /** Gets the 'from' value as a primitive integer. */
  int getFromInt();

  /** Returns the same as getInclusiveRight, kept here for backwards compatibility. */
  Boolean getInclusive();

  /** Returns the inclusiveLeft flag. Null for non-inclusive aware ranges or non-null for inclusive aware ranges. */
  Boolean getInclusiveLeft();

  /** Returns the inclusiveRight flag. Null for non-inclusive aware ranges or non-null for inclusive aware ranges. */
  Boolean getInclusiveRight();

  /** * The upper value in the range. * * */
  Integer getTo();

  /** Gets the 'to' value as a primitive integer. */
  int getToInt();

  /** Returns the hash code value for this list. */
  int hashCode();

  /** Call `IntRange.inspect()`. */
  String inspect();

  /** * Indicates whether this is a reverse range which iterates backwards * starting from the to value and ending on the from value * * */
  boolean isReverse();

  /** Returns an iterator over the elements in this list in proper sequence. */
  Iterator<Integer> iterator();

  /** Call `IntRange.size()`. */
  int size();

  /** * Forms a list by stepping through the range by the indicated interval. * * */
  List<Integer> step(int step);

  /** * Steps through the range, calling a closure for each item. * * */
  void step(int step, Closure closure);

  /** Returns a view of the portion of this list between the specified fromIndex, inclusive, and toIndex, exclusive. (If fromIndex and toIndex are equal, the returned list is empty.) The returned list is backed by this list, so non-structural changes in the returned list are reflected in this list, and vice-versa. The returned list supports all of the optional list operations supported by this list. */
  List<Integer> subList(int fromIndex, int toIndex);

  /** A method for determining from and to information when using this IntRange to index an aggregate object of the specified size. Normally only used internally within Groovy but useful if adding range indexing support for your own aggregates. */
  RangeInfo subListBorders(int size);

  /** Returns a string representation of this collection. The string representation consists of a list of the collection's elements in the order they are returned by its iterator, enclosed in square brackets ("[]"). Adjacent elements are separated by the characters ", " (comma and space). Elements are converted to strings as by String.valueOf. */
  String toString();

}
