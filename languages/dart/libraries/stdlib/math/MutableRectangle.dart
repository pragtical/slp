import 'dart:math';

/// A class for representing two-dimensional axis-aligned rectangles with mutable properties.
///
/// Legacy: New usages of MutableRectangle are discouraged.
class MutableRectangle implements Rectangle {

  /// Create a mutable rectangle spanned by the points `a` and `b`;
  ///
  /// The rectangle contains the points with x-coordinate between `a.x` and `b.x`, and with y-coordinate between `a.y` and `b.y`, both inclusive.
  MutableRectangle.fromPoints(Point<T> a, Point<T> b);

  /// Create a mutable rectangle spanned by `(left, top)` and `(left+width, top+height)`.
  ///
  /// The rectangle contains the points with x-coordinate between `left` and `left + width`, and with y-coordinate between `top` and `top + height`, both inclusive.
  MutableRectangle(T left, T top, T width, T height,);

  /// The height of the rectangle.
  T height;

  /// The x-coordinate of the left edge.
  ///
  /// Setting the value will move the rectangle without changing its width.
  T left;

  /// The y-coordinate of the left edge.
  ///
  /// Setting the value will move the rectangle without changing its height.
  T top;

  /// The width of the rectangle.
  T width;

}
