import 'dart:io';

/// Base class for all IO related exceptions.
class IOException implements Exception {

  /// Declared by `dart:io`. Use `IOException();` on `IOException`.
  IOException();

  /// A string representation of this object.
  ///
  /// Some classes have a default textual representation, often paired with a static `parse` function (like int.parse). These classes will provide the textual representation as their string representation.
  String toString();

}
