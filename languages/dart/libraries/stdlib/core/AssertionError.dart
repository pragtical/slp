/// Error thrown by the runtime system when an assert statement fails.
class AssertionError extends Error {

  /// Creates an assertion error with the provided `message`.
  AssertionError([ Object? message ]);

  /// Message describing the assertion error.
  Object? message;

  /// A string representation of this object.
  ///
  /// Some classes have a default textual representation, often paired with a static `parse` function (like int.parse). These classes will provide the textual representation as their string representation.
  String toString();

}
