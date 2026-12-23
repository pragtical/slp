import 'dart:html';

/// Use `Clients` from `dart:html` as a class type.
class Clients {

  /// Declared by `dart:html`. Use `Future claim();` on `Clients`.
  Future claim();

  /// Declared by `dart:html`. Use `Future get(String id);` on `Clients`.
  Future get(String id);

  /// Declared by `dart:html`. Use `Future<List> matchAll([ Map? options ]);` on `Clients`.
  Future<List> matchAll([ Map? options ]);

  /// Declared by `dart:html`. Use `Future<WindowClient> openWindow(String url);` on `Clients`.
  Future<WindowClient> openWindow(String url);

}
