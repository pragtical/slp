import 'dart:math';

/// A class for representing two-dimensional rectangles whose properties are immutable.
///
/// Legacy: New usages of Rectangle are discouraged.
class Rectangle {

  /// Create a rectangle spanned by the points `a` and `b`;
  ///
  /// The rectangle contains the points with x-coordinate between `a.x` and `b.x`, and with y-coordinate between `a.y` and `b.y`, both inclusive.
  Rectangle.fromPoints(Point<T> a, Point<T> b);

  /// Create a rectangle spanned by `(left, top)` and `(left+width, top+height)`.
  ///
  /// The rectangle contains the points with x-coordinate between `left` and `left + width`, and with y-coordinate between `top` and `top + height`, both inclusive.
  Rectangle(T left, T top, T width, T height,);

  /// The y-coordinate of the bottom edge.
  T bottom;

  /// Declared by `dart:math`. Use `Point<T> bottomLeft;` on `Rectangle`.
  Point<T> bottomLeft;

  /// Declared by `dart:math`. Use `Point<T> bottomRight;` on `Rectangle`.
  Point<T> bottomRight;

  /// Returns a new rectangle which completely contains `this` and `other`.
  Rectangle<T> boundingBox(Rectangle<T> other);

  /// Tests whether `another` is inside or along the edges of `this`.
  bool containsPoint(Point<num> another);

  /// Tests whether `this` entirely contains `another`.
  bool containsRectangle(Rectangle<num> another);

  /// The hash code for this object.
  ///
  /// A hash code is a single integer which represents the state of the object that affects operator == comparisons.
  int hashCode;

  /// The height of the rectangle.
  T height;

  /// Computes the intersection of `this` and `other`.
  ///
  /// The intersection of two axis-aligned rectangles, if any, is always another axis-aligned rectangle.
  Rectangle<T>? intersection(Rectangle<T> other);

  /// Returns true if `this` intersects `other`.
  bool intersects(Rectangle<num> other);

  /// The x-coordinate of the left edge.
  T left;

  /// The equality operator.
  ///
  /// The default behavior for all Objects is to return true if and only if this object and `other` are the same object.
  bool operator ==(Object other);

  /// The x-coordinate of the right edge.
  T right;

  /// A string representation of this object.
  ///
  /// Some classes have a default textual representation, often paired with a static `parse` function (like int.parse). These classes will provide the textual representation as their string representation.
  String toString();

  /// The y-coordinate of the top edge.
  T top;

  /// Declared by `dart:math`. Use `Point<T> topLeft;` on `Rectangle`.
  Point<T> topLeft;

  /// Declared by `dart:math`. Use `Point<T> topRight;` on `Rectangle`.
  Point<T> topRight;

  /// The width of the rectangle.
  T width;

}
