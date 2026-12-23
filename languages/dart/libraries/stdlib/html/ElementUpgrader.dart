import 'dart:html';

/// A utility for changing the Dart wrapper type for elements.
class ElementUpgrader {

  /// Declared by `dart:html`. Use `ElementUpgrader();` on `ElementUpgrader`.
  ElementUpgrader();

  /// Upgrade the specified element to be of the Dart type this was created for.
  ///
  /// After upgrading the element passed in is invalid and the returned value should be used instead.
  Element upgrade(Element element);

}
