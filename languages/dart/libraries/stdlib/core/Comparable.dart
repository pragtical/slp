/// Interface used by types that have an intrinsic ordering.
///
/// The compareTo operation defines a total ordering of objects, which can be used for ordering and sorting.
class Comparable {

  /// A Comparator that compares one comparable to another.
  ///
  /// It returns the result of `a.compareTo(b)`. The call may fail at run-time if `a` is not comparable to the type of `b`.
  static int compare(Comparable a, Comparable b);

  /// Compares this object to another object.
  ///
  /// Returns a value like a Comparator when comparing `this` to `other`. That is, it returns a negative integer if `this` is ordered before `other`, a positive integer if `this` is ordered after `other`, and zero if `this` and `other` are ordered together.
  int compareTo(T other);

}
