import 'dart:html';

/// A class for representing CSS dimensions.
///
/// In contrast to the more general purpose Rectangle class, this class's values are mutable, so one can change the height of an element programmatically.
class CssRect implements Rectangle {

  /// Declared by `dart:html`. Use `CssRect(Element _element);` on `CssRect`.
  CssRect(Element _element);

  /// The y-coordinate of the bottom edge.
  num bottom;

  /// Declared by `dart:html`. Use `Point<num> bottomLeft;` on `CssRect`.
  Point<num> bottomLeft;

  /// Declared by `dart:html`. Use `Point<num> bottomRight;` on `CssRect`.
  Point<num> bottomRight;

  /// Returns a new rectangle which completely contains `this` and `other`.
  Rectangle<num> boundingBox(Rectangle<num> other);

  /// Tests whether `another` is inside or along the edges of `this`.
  bool containsPoint(Point<num> another);

  /// Tests whether `this` entirely contains `another`.
  bool containsRectangle(Rectangle<num> another);

  /// The hash code for this object.
  ///
  /// A hash code is a single integer which represents the state of the object that affects operator == comparisons.
  int hashCode;

  /// The height of this rectangle.
  ///
  /// This is equivalent to the `height` function in jQuery and the calculated `height` CSS value, converted to a dimensionless num in pixels. Unlike Element.getBoundingClientRect, `height` will return the same numerical height if the element is hidden or not.
  num height;

  /// Computes the intersection of `this` and `other`.
  ///
  /// The intersection of two axis-aligned rectangles, if any, is always another axis-aligned rectangle.
  Rectangle<num>? intersection(Rectangle<num> other);

  /// Returns true if `this` intersects `other`.
  bool intersects(Rectangle<num> other);

  /// The x-coordinate of the left edge.
  num left;

  /// The equality operator.
  ///
  /// The default behavior for all Objects is to return true if and only if this object and `other` are the same object.
  bool operator ==(Object other);

  /// The x-coordinate of the right edge.
  num right;

  /// A string representation of this object.
  ///
  /// Some classes have a default textual representation, often paired with a static `parse` function (like int.parse). These classes will provide the textual representation as their string representation.
  String toString();

  /// The y-coordinate of the top edge.
  num top;

  /// Declared by `dart:html`. Use `Point<num> topLeft;` on `CssRect`.
  Point<num> topLeft;

  /// Declared by `dart:html`. Use `Point<num> topRight;` on `CssRect`.
  Point<num> topRight;

  /// The width of this rectangle.
  ///
  /// This is equivalent to the `width` function in jQuery and the calculated `width` CSS value, converted to a dimensionless num in pixels. Unlike Element.getBoundingClientRect, `width` will return the same numerical width if the element is hidden or not.
  num width;

}
