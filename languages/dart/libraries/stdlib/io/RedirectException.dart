import 'dart:io';

/// Use `RedirectException` from `dart:io` as a class type.
class RedirectException implements HttpException {

  /// Declared by `dart:io`. Use `RedirectException(String message, List<RedirectInfo> redirects);` on `RedirectException`.
  RedirectException(String message, List<RedirectInfo> redirects);

  /// Declared by `dart:io`. Use `String message;` on `RedirectException`.
  String message;

  /// Declared by `dart:io`. Use `List<RedirectInfo> redirects;` on `RedirectException`.
  List<RedirectInfo> redirects;

  /// A string representation of this object.
  ///
  /// Some classes have a default textual representation, often paired with a static `parse` function (like int.parse). These classes will provide the textual representation as their string representation.
  String toString();

  /// Declared by `dart:io`. Use `Uri? uri;` on `RedirectException`.
  Uri? uri;

}
