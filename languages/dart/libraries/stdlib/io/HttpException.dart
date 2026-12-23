import 'dart:io';

/// Use `HttpException` from `dart:io` as a class type.
class HttpException implements IOException {

  /// Declared by `dart:io`. Use `HttpException(String message, { Uri? uri, });` on `HttpException`.
  HttpException(String message, { Uri? uri, });

  /// Declared by `dart:io`. Use `String message;` on `HttpException`.
  String message;

  /// A string representation of this object.
  ///
  /// Some classes have a default textual representation, often paired with a static `parse` function (like int.parse). These classes will provide the textual representation as their string representation.
  String toString();

  /// Declared by `dart:io`. Use `Uri? uri;` on `HttpException`.
  Uri? uri;

}
