/// Exception thrown when a string or some other data does not have an expected format and cannot be parsed or processed.
class FormatException implements Exception {

  /// Creates a new `FormatException` with an optional error `message`.
  ///
  /// Optionally also supply the actual `source` with the incorrect format, and the `offset` in the format where a problem was detected.
  FormatException([ String message = "", dynamic source, int? offset ]);

  /// A message describing the format error.
  String message;

  /// The offset in source where the error was detected.
  ///
  /// A zero-based offset into the source that marks the format error causing this exception to be created. If `source` is a string, this should be a string index in the range `0 <= offset <= source.length`.
  int? offset;

  /// The actual source input which caused the error.
  ///
  /// This is usually a String, but can be other types too. If it is a string, parts of it may be included in the toString message.
  dynamic source;

  /// Returns a description of the format exception.
  ///
  /// The description always contains the message.
  String toString();

}
