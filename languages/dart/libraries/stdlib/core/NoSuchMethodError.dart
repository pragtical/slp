/// Error thrown on an invalid function or method invocation.
///
/// Thrown when a dynamic function or method call provides an invalid type argument or argument list to the function being called. For non-dynamic invocations, static type checking prevents such invalid arguments.
class NoSuchMethodError extends Error {

  /// Creates a NoSuchMethodError corresponding to a failed method call.
  ///
  /// The `receiver` is the receiver of the method call. That is, the object on which the method was attempted called.
  NoSuchMethodError.withInvocation(Object? receiver, Invocation invocation);

  /// A string representation of this object.
  ///
  /// Some classes have a default textual representation, often paired with a static `parse` function (like int.parse). These classes will provide the textual representation as their string representation.
  String toString();

}
