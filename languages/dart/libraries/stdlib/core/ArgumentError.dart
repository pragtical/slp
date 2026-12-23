/// Error thrown when a function is passed an unacceptable argument.
///
/// The method should document restrictions on the arguments it accepts, for example if an integer argument must be non-nullable, a string argument must be non-empty, or a `dynamic`-typed argument must actually have one of a few accepted types.
///
/// Available since Dart 2.14.
class ArgumentError extends Error {

  /// Creates an error with `message` describing the problem with an argument.
  ///
  /// Existing code may be using `message` to hold the invalid value. If the `message` is not a String, it is assumed to be a value instead of a message.
  ///
  /// Available since Dart 2.14.
  ArgumentError([ dynamic message, @Since.new("2.14") String? name ]);

  /// Creates an argument error for a `null` argument that must not be `null`.
  ArgumentError.notNull([ String? name ]);

  /// Creates error containing the invalid `value`.
  ///
  /// A message is built by suffixing the `message` argument with the `name` argument (if provided) and the value. Example:
  ArgumentError.value(dynamic value, [ String? name, dynamic message ]);

  /// Throws if `argument` is `null`.
  ///
  /// If `name` is supplied, it is used as the parameter name in the error message.
  static T checkNotNull<T>(T? argument, [ String? name ]);

  /// The invalid value.
  dynamic invalidValue;

  /// Message describing the problem.
  dynamic message;

  /// Name of the invalid argument, if available.
  String? name;

  /// A string representation of this object.
  ///
  /// Some classes have a default textual representation, often paired with a static `parse` function (like int.parse). These classes will provide the textual representation as their string representation.
  String toString();

}
