import 'dart:html';

/// Options for Element.scrollIntoView.
class ScrollAlignment {

  /// Attempt to align the element to the bottom of the scrollable area.
  static const ScrollAlignment BOTTOM;

  /// Attempt to center the element in the scrollable area.
  static const ScrollAlignment CENTER;

  /// Attempt to align the element to the top of the scrollable area.
  static const ScrollAlignment TOP;

  /// A string representation of this object.
  ///
  /// Some classes have a default textual representation, often paired with a static `parse` function (like int.parse). These classes will provide the textual representation as their string representation.
  String toString();

}
