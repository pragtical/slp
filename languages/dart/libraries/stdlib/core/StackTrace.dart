/// An interface implemented by all stack trace objects.
///
/// A StackTrace is intended to convey information to the user about the call sequence that triggered an exception.
class StackTrace {

  /// Create a `StackTrace` object from `stackTraceString`.
  ///
  /// The created stack trace will have a `toString` method returning `stackTraceString`.
  StackTrace.fromString(String stackTraceString);

  /// Returns a representation of the current stack trace.
  ///
  /// This is similar to what can be achieved by doing:
  StackTrace current;

  /// A stack trace object with no information.
  ///
  /// This stack trace is used as the default in situations where a stack trace is required, but the user has not supplied one.
  static const _StringStackTrace empty;

  /// Returns a String representation of the stack trace.
  ///
  /// The string represents the full stack trace starting from the point where a throw occurred to the top of the current call sequence.
  String toString();

}
