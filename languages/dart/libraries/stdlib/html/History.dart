import 'dart:html';

/// Use `History` from `dart:html` as a class type.
class History implements HistoryBase {

  /// Declared by `dart:html`. Use `void back();` on `History`.
  void back();

  /// Declared by `dart:html`. Use `void forward();` on `History`.
  void forward();

  /// Declared by `dart:html`. Use `void go([ int? delta ]);` on `History`.
  void go([ int? delta ]);

  /// Declared by `dart:html`. Use `int length;` on `History`.
  int length;

  /// Declared by `dart:html`. Use `void pushState(dynamic data, String title, String? url);` on `History`.
  void pushState(dynamic data, String title, String? url);

  /// Declared by `dart:html`. Use `void replaceState(dynamic data, String title, String? url);` on `History`.
  void replaceState(dynamic data, String title, String? url);

  /// Declared by `dart:html`. Use `String? scrollRestoration;` on `History`.
  String? scrollRestoration;

  /// Declared by `dart:html`. Use `dynamic state;` on `History`.
  dynamic state;

  /// Checks if the State APIs are supported on the current platform.
  ///
  /// See also:
  bool supportsState;

}
