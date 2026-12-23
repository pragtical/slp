import 'dart:html';

/// Use `CacheStorage` from `dart:html` as a class type.
class CacheStorage {

  /// Declared by `dart:html`. Use `Future delete(String cacheName);` on `CacheStorage`.
  Future delete(String cacheName);

  /// Declared by `dart:html`. Use `Future has(String cacheName);` on `CacheStorage`.
  Future has(String cacheName);

  /// Declared by `dart:html`. Use `Future keys();` on `CacheStorage`.
  Future keys();

  /// Declared by `dart:html`. Use `Future match(dynamic request, [ Map? options ]);` on `CacheStorage`.
  Future match(dynamic request, [ Map? options ]);

  /// Declared by `dart:html`. Use `Future open(String cacheName);` on `CacheStorage`.
  Future open(String cacheName);

}
