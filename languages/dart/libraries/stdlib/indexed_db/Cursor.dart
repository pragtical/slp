import 'dart:indexed_db';

/// Use `Cursor` from `dart:indexed_db` as a class type.
class Cursor {

  /// Declared by `dart:indexed_db`. Use `void advance(int count);` on `Cursor`.
  void advance(int count);

  /// Declared by `dart:indexed_db`. Use `void continuePrimaryKey(Object key, Object primaryKey);` on `Cursor`.
  void continuePrimaryKey(Object key, Object primaryKey);

  /// Declared by `dart:indexed_db`. Use `Future delete();` on `Cursor`.
  Future delete();

  /// Declared by `dart:indexed_db`. Use `String? direction;` on `Cursor`.
  String? direction;

  /// Declared by `dart:indexed_db`. Use `Object? key;` on `Cursor`.
  Object? key;

  /// Declared by `dart:indexed_db`. Use `void next([ Object? key ]);` on `Cursor`.
  void next([ Object? key ]);

  /// Declared by `dart:indexed_db`. Use `Object? primaryKey;` on `Cursor`.
  Object? primaryKey;

  /// Declared by `dart:indexed_db`. Use `Object? source;` on `Cursor`.
  Object? source;

  /// Declared by `dart:indexed_db`. Use `Future update(dynamic value);` on `Cursor`.
  Future update(dynamic value);

}
