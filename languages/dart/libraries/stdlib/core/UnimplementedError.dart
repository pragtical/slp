/// Thrown by operations that have not been implemented yet.
///
/// This Error is thrown by unfinished code that hasn't yet implemented all the features it needs.
class UnimplementedError extends Error implements UnsupportedError {

  /// Declared by `dart:core`. Use `UnimplementedError([ String? message ]);` on `UnimplementedError`.
  UnimplementedError([ String? message ]);

  /// Declared by `dart:core`. Use `String? message;` on `UnimplementedError`.
  String? message;

  /// A string representation of this object.
  ///
  /// Some classes have a default textual representation, often paired with a static `parse` function (like int.parse). These classes will provide the textual representation as their string representation.
  String toString();

}
