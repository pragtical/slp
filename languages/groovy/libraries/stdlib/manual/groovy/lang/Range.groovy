import groovy.lang.Range;

/** Use `groovy.lang.Range` to access these members. */
class Range {

  /** Indicates whether an object is greater than or equal to the from value for the range and less than or equal to the to value. */
  boolean containsWithinBounds(Object o);

  /** The lower value in the range. */
  T getFrom();

  /** The upper value in the range. */
  T getTo();

  /** Call `Range.inspect()`. */
  String inspect();

  /** Indicates whether this is a reverse range which iterates backwards starting from the to value and ending on the from value */
  boolean isReverse();

  /** Forms a list by stepping through the range by the indicated interval. */
  List<T> step(int step);

  /** Steps through the range, calling a closure for each item. */
  void step(int step, Closure closure);

}
