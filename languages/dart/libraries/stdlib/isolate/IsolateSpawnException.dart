import 'dart:isolate';

/// Thrown when an isolate cannot be created.
class IsolateSpawnException implements Exception {

  /// Declared by `dart:isolate`. Use `IsolateSpawnException(String message);` on `IsolateSpawnException`.
  IsolateSpawnException(String message);

  /// Error message reported by the spawn operation.
  String message;

  /// A string representation of this object.
  ///
  /// Some classes have a default textual representation, often paired with a static `parse` function (like int.parse). These classes will provide the textual representation as their string representation.
  String toString();

}
