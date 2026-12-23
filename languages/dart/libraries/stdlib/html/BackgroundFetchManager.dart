import 'dart:html';

/// Use `BackgroundFetchManager` from `dart:html` as a class type.
class BackgroundFetchManager {

  /// Declared by `dart:html`. Use `Future<BackgroundFetchRegistration> fetch(String id, Object requests, [ Map? options ]);` on `BackgroundFetchManager`.
  Future<BackgroundFetchRegistration> fetch(String id, Object requests, [ Map? options ]);

  /// Declared by `dart:html`. Use `Future<BackgroundFetchRegistration> get(String id);` on `BackgroundFetchManager`.
  Future<BackgroundFetchRegistration> get(String id);

  /// Declared by `dart:html`. Use `Future<List> getIds();` on `BackgroundFetchManager`.
  Future<List> getIds();

}
