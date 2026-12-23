import groovy.lang.NumberRange;

/** Use `groovy.lang.NumberRange` to access these members. */
class NumberRange {

  /** For a NumberRange with step size 1, creates a new NumberRange with the same from and to as this NumberRange but with a step size of stepSize. */
  <T extends Number & Comparable> public NumberRange by(T stepSize);

  /** iterates over all values and returns true if one value matches. Also see containsWithinBounds. */
  boolean contains(Object value);

  /** Checks whether a value is between the from and to values of a Range */
  boolean containsWithinBounds(Object value);

  /** An object is deemed equal to this NumberRange if it represents a List of items and those items equal the list of discrete items represented by this NumberRange. */
  boolean equals(Object that);

  /** Compares a NumberRange to another NumberRange using only a strict comparison of the NumberRange properties. This won't return true for some ranges which represent the same discrete items, use equals instead for that but will be much faster for large lists. */
  boolean fastEquals(NumberRange that);

  /** Returns the element at the specified position in this list. */
  Comparable get(int index);

  /** * The lower value in the range. * * */
  Comparable getFrom();

  /** Returns the increment used when traversing this range. */
  Comparable getStepSize();

  /** * The upper value in the range. * * */
  Comparable getTo();

  /** A NumberRange's hashCode is based on hashCode values of the discrete items it represents. */
  int hashCode();

  /** Call `NumberRange.inspect()`. */
  String inspect();

  /** * Indicates whether this is a reverse range which iterates backwards * starting from the to value and ending on the from value * * */
  boolean isReverse();

  /** Returns an iterator over the elements in this list in proper sequence. */
  Iterator<Comparable> iterator();

  /** Call `NumberRange.size()`. */
  int size();

  /** * Forms a list by stepping through the range by the indicated interval. * * */
  List<Comparable> step(int numSteps);

  /** * Steps through the range, calling a closure for each item. * * */
  void step(int numSteps, Closure closure);

  /** Returns a view of the portion of this list between the specified fromIndex, inclusive, and toIndex, exclusive. (If fromIndex and toIndex are equal, the returned list is empty.) The returned list is backed by this list, so non-structural changes in the returned list are reflected in this list, and vice-versa. The returned list supports all of the optional list operations supported by this list. */
  List<Comparable> subList(int fromIndex, int toIndex);

  /** A method for determining from and to information when using this IntRange to index an aggregate object of the specified size. Normally only used internally within Groovy but useful if adding range indexing support for your own aggregates. */
  RangeInfo subListBorders(int size);

  /** Returns a string representation of this collection. The string representation consists of a list of the collection's elements in the order they are returned by its iterator, enclosed in square brackets ("[]"). Adjacent elements are separated by the characters ", " (comma and space). Elements are converted to strings as by String.valueOf. */
  String toString();

}
