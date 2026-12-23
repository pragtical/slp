import groovy.util.OrderBy;

/** Use `groovy.util.OrderBy` to access these members. */
class OrderBy {

  /** Adds a comparison closure evaluated after any existing closures. */
  void add(Closure closure);

  /** Compares its two arguments for order. Returns a negative integer, zero, or a positive integer as the first argument is less than, equal to, or greater than the second. */
  int compare(T object1, T object2);

  /** Indicates whether equality-only comparison is enabled for non-comparable values. */
  boolean isEqualityCheck();

  /** Enables or disables equality-only comparison for non-comparable values. */
  void setEqualityCheck(boolean equalityCheck);

}
