import 'dart:math';

/// A utility class for representing two-dimensional positions.
///
/// Example:
class Point {

  /// Creates a point with the provided `x` and `y` coordinates.
  ///
  /// Legacy: New usages of Point are discouraged. To learn more, check out the Point class API docs.
  Point(T x, T y);

  /// Returns the distance between `this` and `other`.
  double distanceTo(Point<T> other);

  /// The hash code for this object.
  ///
  /// A hash code is a single integer which represents the state of the object that affects operator == comparisons.
  int hashCode;

  /// Get the straight line (Euclidean) distance between the origin (0, 0) and this point.
  ///
  /// Example:
  double magnitude;

  /// Scale this point by `factor` as if it were a vector.
  ///
  /// Important Note: This function accepts a `num` as its argument only so that you can scale `Point<double>` objects by an `int` factor. Because the `*` operator always returns the same type of `Point` as it is called on, passing in a double `factor` on a `Point<int>` causes a runtime error.
  Point<T> operator *(num factor);

  /// Add `other` to `this`, as if both points were vectors.
  ///
  /// Returns the resulting "vector" as a Point.
  Point<T> operator +(Point<T> other);

  /// Subtract `other` from `this`, as if both points were vectors.
  ///
  /// Returns the resulting "vector" as a Point.
  Point<T> operator -(Point<T> other);

  /// Whether `other` is a point with the same coordinates as this point.
  ///
  /// Returns `true` if `other` is a Point with x and y coordinates equal to the corresponding coordinates of this point, and `false` otherwise.
  bool operator ==(Object other);

  /// Returns the squared distance between `this` and `other`.
  ///
  /// Squared distances can be used for comparisons when the actual value is not required.
  T squaredDistanceTo(Point<T> other);

  /// A string representation of this object.
  ///
  /// Some classes have a default textual representation, often paired with a static `parse` function (like int.parse). These classes will provide the textual representation as their string representation.
  String toString();

  /// Declared by `dart:math`. Use `T x;` on `Point`.
  T x;

  /// Declared by `dart:math`. Use `T y;` on `Point`.
  T y;

}
