import 'dart:async';

/// Thrown when a deferred library fails to load.
class DeferredLoadException implements Exception {

  /// Declared by `dart:async`. Use `DeferredLoadException(String message);` on `DeferredLoadException`.
  DeferredLoadException(String message);

  /// A string representation of this object.
  ///
  /// Some classes have a default textual representation, often paired with a static `parse` function (like int.parse). These classes will provide the textual representation as their string representation.
  String toString();

}
