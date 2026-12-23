import 'dart:indexed_db';

/// Use `Index` from `dart:indexed_db` as a class type.
class Index {

  /// Declared by `dart:indexed_db`. Use `Future<int> count([ dynamic key_OR_range ]);` on `Index`.
  Future<int> count([ dynamic key_OR_range ]);

  /// Declared by `dart:indexed_db`. Use `Future get(dynamic key);` on `Index`.
  Future get(dynamic key);

  /// Declared by `dart:indexed_db`. Use `Request getAll(Object? query, [ int? count ]);` on `Index`.
  Request getAll(Object? query, [ int? count ]);

  /// Declared by `dart:indexed_db`. Use `Request getAllKeys(Object? query, [ int? count ]);` on `Index`.
  Request getAllKeys(Object? query, [ int? count ]);

  /// Declared by `dart:indexed_db`. Use `Future getKey(dynamic key);` on `Index`.
  Future getKey(dynamic key);

  /// Declared by `dart:indexed_db`. Use `Object? keyPath;` on `Index`.
  Object? keyPath;

  /// Declared by `dart:indexed_db`. Use `bool? multiEntry;` on `Index`.
  bool? multiEntry;

  /// Declared by `dart:indexed_db`. Use `String? name;` on `Index`.
  String? name;

  /// Declared by `dart:indexed_db`. Use `ObjectStore? objectStore;` on `Index`.
  ObjectStore? objectStore;

  /// Creates a stream of cursors over the records in this object store.
  ///
  /// See also:
  Stream<CursorWithValue> openCursor({ dynamic key, KeyRange? range, String? direction, bool? autoAdvance, });

  /// Creates a stream of cursors over the records in this object store.
  ///
  /// See also:
  Stream<Cursor> openKeyCursor({ dynamic key, KeyRange? range, String? direction, bool? autoAdvance, });

  /// Declared by `dart:indexed_db`. Use `bool? unique;` on `Index`.
  bool? unique;

}
