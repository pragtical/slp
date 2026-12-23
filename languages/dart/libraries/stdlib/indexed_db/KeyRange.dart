import 'dart:indexed_db';

/// Use `KeyRange` from `dart:indexed_db` as a class type.
class KeyRange {

  /// Declared by `dart:indexed_db`. Use `KeyRange.bound(dynamic lower, dynamic upper, [ bool lowerOpen = false, bool upperOpen = false, ]);` on `KeyRange`.
  KeyRange.bound(dynamic lower, dynamic upper, [ bool lowerOpen = false, bool upperOpen = false, ]);

  /// Declared by `dart:indexed_db`. Use `KeyRange.lowerBound(dynamic bound, [ bool open = false ]);` on `KeyRange`.
  KeyRange.lowerBound(dynamic bound, [ bool open = false ]);

  /// Declared by `dart:indexed_db`. Use `KeyRange.only(dynamic value);` on `KeyRange`.
  KeyRange.only(dynamic value);

  /// Declared by `dart:indexed_db`. Use `KeyRange.upperBound(dynamic bound, [ bool open = false ]);` on `KeyRange`.
  KeyRange.upperBound(dynamic bound, [ bool open = false ]);

  /// Declared by `dart:indexed_db`. Use `static KeyRange bound_(Object lower, Object upper, [ bool? lowerOpen, bool? upperOpen, ]);` on `KeyRange`.
  static KeyRange bound_(Object lower, Object upper, [ bool? lowerOpen, bool? upperOpen, ]);

  /// Declared by `dart:indexed_db`. Use `bool includes(Object key);` on `KeyRange`.
  bool includes(Object key);

  /// Declared by `dart:indexed_db`. Use `Object? lower;` on `KeyRange`.
  Object? lower;

  /// Declared by `dart:indexed_db`. Use `static KeyRange lowerBound_(Object bound, [ bool? open ]);` on `KeyRange`.
  static KeyRange lowerBound_(Object bound, [ bool? open ]);

  /// Declared by `dart:indexed_db`. Use `bool? lowerOpen;` on `KeyRange`.
  bool? lowerOpen;

  /// Declared by `dart:indexed_db`. Use `static KeyRange only_(Object value);` on `KeyRange`.
  static KeyRange only_(Object value);

  /// Declared by `dart:indexed_db`. Use `Object? upper;` on `KeyRange`.
  Object? upper;

  /// Declared by `dart:indexed_db`. Use `static KeyRange upperBound_(Object bound, [ bool? open ]);` on `KeyRange`.
  static KeyRange upperBound_(Object bound, [ bool? open ]);

  /// Declared by `dart:indexed_db`. Use `bool? upperOpen;` on `KeyRange`.
  bool? upperOpen;

}
