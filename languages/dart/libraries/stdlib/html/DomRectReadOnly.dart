import 'dart:html';

/// Use `DomRectReadOnly` from `dart:html` as a class type.
class DomRectReadOnly implements Rectangle {

  /// Declared by `dart:html`. Use `DomRectReadOnly([ num? x, num? y, num? width, num? height, ]);` on `DomRectReadOnly`.
  DomRectReadOnly([ num? x, num? y, num? width, num? height, ]);

  /// The y-coordinate of the bottom edge.
  num bottom;

  /// Declared by `dart:html`. Use `Point<num> bottomLeft;` on `DomRectReadOnly`.
  Point<num> bottomLeft;

  /// Declared by `dart:html`. Use `Point<num> bottomRight;` on `DomRectReadOnly`.
  Point<num> bottomRight;

  /// Returns a new rectangle which completely contains `this` and `other`.
  Rectangle<num> boundingBox(Rectangle<num> other);

  /// Tests whether `another` is inside or along the edges of `this`.
  bool containsPoint(Point<num> another);

  /// Tests whether `this` entirely contains `another`.
  bool containsRectangle(Rectangle<num> another);

  /// Declared by `dart:html`. Use `static DomRectReadOnly fromRect([ Map? other ]);` on `DomRectReadOnly`.
  static DomRectReadOnly fromRect([ Map? other ]);

  /// The hash code for this object.
  ///
  /// A hash code is a single integer which represents the state of the object that affects operator == comparisons.
  int hashCode;

  /// The height of the rectangle.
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

  /// Declared by `dart:html`. Use `Point<num> topLeft;` on `DomRectReadOnly`.
  Point<num> topLeft;

  /// Declared by `dart:html`. Use `Point<num> topRight;` on `DomRectReadOnly`.
  Point<num> topRight;

  /// The width of the rectangle.
  num width;

  /// Declared by `dart:html`. Use `num? x;` on `DomRectReadOnly`.
  num? x;

  /// Declared by `dart:html`. Use `num? y;` on `DomRectReadOnly`.
  num? y;

}
