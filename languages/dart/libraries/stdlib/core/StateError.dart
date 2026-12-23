/// The operation was not allowed by the current state of the object.
///
/// Should be used when this particular object is currently in a state which doesn't support the requested operation, but other similar objects might, or the object itself can later change its state to one which supports the operation.
class StateError extends Error {

  /// Declared by `dart:core`. Use `StateError(String message);` on `StateError`.
  StateError(String message);

  /// Declared by `dart:core`. Use `String message;` on `StateError`.
  String message;

  /// A string representation of this object.
  ///
  /// Some classes have a default textual representation, often paired with a static `parse` function (like int.parse). These classes will provide the textual representation as their string representation.
  String toString();

}
