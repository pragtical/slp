import 'dart:indexed_db';

/// Use `ObjectStore` from `dart:indexed_db` as a class type.
class ObjectStore {

  /// Declared by `dart:indexed_db`. Use `Future add(dynamic value, [ dynamic key ]);` on `ObjectStore`.
  Future add(dynamic value, [ dynamic key ]);

  /// Declared by `dart:indexed_db`. Use `bool? autoIncrement;` on `ObjectStore`.
  bool? autoIncrement;

  /// Declared by `dart:indexed_db`. Use `Future clear();` on `ObjectStore`.
  Future clear();

  /// Declared by `dart:indexed_db`. Use `Future<int> count([ dynamic key_OR_range ]);` on `ObjectStore`.
  Future<int> count([ dynamic key_OR_range ]);

  /// Declared by `dart:indexed_db`. Use `Index createIndex(String name, dynamic keyPath, { bool? unique, bool? multiEntry, });` on `ObjectStore`.
  Index createIndex(String name, dynamic keyPath, { bool? unique, bool? multiEntry, });

  /// Declared by `dart:indexed_db`. Use `Future delete(dynamic key_OR_keyRange);` on `ObjectStore`.
  Future delete(dynamic key_OR_keyRange);

  /// Declared by `dart:indexed_db`. Use `void deleteIndex(String name);` on `ObjectStore`.
  void deleteIndex(String name);

  /// Declared by `dart:indexed_db`. Use `Request getAll(Object? query, [ int? count ]);` on `ObjectStore`.
  Request getAll(Object? query, [ int? count ]);

  /// Declared by `dart:indexed_db`. Use `Request getAllKeys(Object? query, [ int? count ]);` on `ObjectStore`.
  Request getAllKeys(Object? query, [ int? count ]);

  /// Declared by `dart:indexed_db`. Use `Request getKey(Object key);` on `ObjectStore`.
  Request getKey(Object key);

  /// Declared by `dart:indexed_db`. Use `Future getObject(dynamic key);` on `ObjectStore`.
  Future getObject(dynamic key);

  /// Declared by `dart:indexed_db`. Use `Index index(String name);` on `ObjectStore`.
  Index index(String name);

  /// Declared by `dart:indexed_db`. Use `List<String>? indexNames;` on `ObjectStore`.
  List<String>? indexNames;

  /// Declared by `dart:indexed_db`. Use `Object? keyPath;` on `ObjectStore`.
  Object? keyPath;

  /// Declared by `dart:indexed_db`. Use `String? name;` on `ObjectStore`.
  String? name;

  /// Creates a stream of cursors over the records in this object store.
  ///
  /// The stream must be manually advanced by calling Cursor.next after each item or by specifying autoAdvance to be true.
  Stream<CursorWithValue> openCursor({ dynamic key, KeyRange? range, String? direction, bool? autoAdvance, });

  /// Declared by `dart:indexed_db`. Use `Request openKeyCursor(Object? range, [ String? direction ]);` on `ObjectStore`.
  Request openKeyCursor(Object? range, [ String? direction ]);

  /// Declared by `dart:indexed_db`. Use `Future put(dynamic value, [ dynamic key ]);` on `ObjectStore`.
  Future put(dynamic value, [ dynamic key ]);

  /// Declared by `dart:indexed_db`. Use `Transaction? transaction;` on `ObjectStore`.
  Transaction? transaction;

}
