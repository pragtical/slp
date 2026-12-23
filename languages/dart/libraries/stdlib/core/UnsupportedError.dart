/// The operation was not allowed by the object.
///
/// This Error is thrown when an instance cannot implement one of the methods in its signature. For example, it's used by unmodifiable versions of collections, when someone calls a modifying method.
class UnsupportedError extends Error {

  /// Declared by `dart:core`. Use `UnsupportedError(String message);` on `UnsupportedError`.
  UnsupportedError(String message);

  /// Declared by `dart:core`. Use `String? message;` on `UnsupportedError`.
  String? message;

  /// A string representation of this object.
  ///
  /// Some classes have a default textual representation, often paired with a static `parse` function (like int.parse). These classes will provide the textual representation as their string representation.
  String toString();

}
