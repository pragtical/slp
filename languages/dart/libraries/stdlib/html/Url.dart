import 'dart:html';

/// Use `Url` from `dart:html` as a class type.
class Url {

  /// Declared by `dart:html`. Use `static String createObjectUrl(dynamic blob_OR_source_OR_stream);` on `Url`.
  static String createObjectUrl(dynamic blob_OR_source_OR_stream);

  /// Declared by `dart:html`. Use `static String createObjectUrlFromBlob(Blob blob);` on `Url`.
  static String createObjectUrlFromBlob(Blob blob);

  /// Declared by `dart:html`. Use `static String createObjectUrlFromSource(MediaSource source);` on `Url`.
  static String createObjectUrlFromSource(MediaSource source);

  /// Declared by `dart:html`. Use `static String createObjectUrlFromStream(MediaStream stream);` on `Url`.
  static String createObjectUrlFromStream(MediaStream stream);

  /// Declared by `dart:html`. Use `String? hash;` on `Url`.
  String? hash;

  /// Declared by `dart:html`. Use `String? host;` on `Url`.
  String? host;

  /// Declared by `dart:html`. Use `String? hostname;` on `Url`.
  String? hostname;

  /// Declared by `dart:html`. Use `String? href;` on `Url`.
  String? href;

  /// Declared by `dart:html`. Use `String? origin;` on `Url`.
  String? origin;

  /// Declared by `dart:html`. Use `String? password;` on `Url`.
  String? password;

  /// Declared by `dart:html`. Use `String? pathname;` on `Url`.
  String? pathname;

  /// Declared by `dart:html`. Use `String? port;` on `Url`.
  String? port;

  /// Declared by `dart:html`. Use `String? protocol;` on `Url`.
  String? protocol;

  /// Declared by `dart:html`. Use `static void revokeObjectUrl(String url);` on `Url`.
  static void revokeObjectUrl(String url);

  /// Declared by `dart:html`. Use `String? search;` on `Url`.
  String? search;

  /// Declared by `dart:html`. Use `UrlSearchParams? searchParams;` on `Url`.
  UrlSearchParams? searchParams;

  /// A string representation of this object.
  ///
  /// Some classes have a default textual representation, often paired with a static `parse` function (like int.parse). These classes will provide the textual representation as their string representation.
  String toString();

  /// Declared by `dart:html`. Use `String? username;` on `Url`.
  String? username;

}
