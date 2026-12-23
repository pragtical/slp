import 'dart:html';

/// Use `Location` from `dart:html` as a class type.
class Location implements LocationBase {

  /// Declared by `dart:html`. Use `List<String>? ancestorOrigins;` on `Location`.
  List<String>? ancestorOrigins;

  /// Declared by `dart:html`. Use `void assign([ String? url ]);` on `Location`.
  void assign([ String? url ]);

  /// Declared by `dart:html`. Use `String hash;` on `Location`.
  String hash;

  /// Declared by `dart:html`. Use `String host;` on `Location`.
  String host;

  /// Declared by `dart:html`. Use `String? hostname;` on `Location`.
  String? hostname;

  /// Declared by `dart:html`. Use `String href;` on `Location`.
  String href;

  /// Declared by `dart:html`. Use `String origin;` on `Location`.
  String origin;

  /// Declared by `dart:html`. Use `String? pathname;` on `Location`.
  String? pathname;

  /// Declared by `dart:html`. Use `String port;` on `Location`.
  String port;

  /// Declared by `dart:html`. Use `String protocol;` on `Location`.
  String protocol;

  /// Declared by `dart:html`. Use `void reload();` on `Location`.
  void reload();

  /// Declared by `dart:html`. Use `void replace(String? url);` on `Location`.
  void replace(String? url);

  /// Declared by `dart:html`. Use `String? search;` on `Location`.
  String? search;

  /// A string representation of this object.
  ///
  /// Some classes have a default textual representation, often paired with a static `parse` function (like int.parse). These classes will provide the textual representation as their string representation.
  String toString();

  /// Declared by `dart:html`. Use `TrustedUrl? trustedHref;` on `Location`.
  TrustedUrl? trustedHref;

}
