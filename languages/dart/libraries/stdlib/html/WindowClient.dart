import 'dart:html';

/// Use `WindowClient` from `dart:html` as a class type.
class WindowClient extends Client {

  /// Declared by `dart:html`. Use `Future<WindowClient> focus();` on `WindowClient`.
  Future<WindowClient> focus();

  /// Declared by `dart:html`. Use `bool? focused;` on `WindowClient`.
  bool? focused;

  /// Declared by `dart:html`. Use `Future<WindowClient> navigate(String url);` on `WindowClient`.
  Future<WindowClient> navigate(String url);

  /// Declared by `dart:html`. Use `String? visibilityState;` on `WindowClient`.
  String? visibilityState;

}
