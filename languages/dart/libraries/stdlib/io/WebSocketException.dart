import 'dart:io';

/// Use `WebSocketException` from `dart:io` as a class type.
class WebSocketException implements IOException {

  /// Declared by `dart:io`. Use `WebSocketException([ String message = "", int? httpStatusCode ]);` on `WebSocketException`.
  WebSocketException([ String message = "", int? httpStatusCode ]);

  /// Declared by `dart:io`. Use `int? httpStatusCode;` on `WebSocketException`.
  int? httpStatusCode;

  /// Declared by `dart:io`. Use `String message;` on `WebSocketException`.
  String message;

  /// A string representation of this object.
  ///
  /// Some classes have a default textual representation, often paired with a static `parse` function (like int.parse). These classes will provide the textual representation as their string representation.
  String toString();

}
