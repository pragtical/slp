import 'dart:indexed_db';

/// Use `VersionChangeEvent` from `dart:indexed_db` as a class type.
class VersionChangeEvent extends Event {

  /// Declared by `dart:indexed_db`. Use `VersionChangeEvent(String type, [ Map? eventInitDict ]);` on `VersionChangeEvent`.
  VersionChangeEvent(String type, [ Map? eventInitDict ]);

  /// Declared by `dart:indexed_db`. Use `String? dataLoss;` on `VersionChangeEvent`.
  String? dataLoss;

  /// Declared by `dart:indexed_db`. Use `String? dataLossMessage;` on `VersionChangeEvent`.
  String? dataLossMessage;

  /// Declared by `dart:indexed_db`. Use `int? newVersion;` on `VersionChangeEvent`.
  int? newVersion;

  /// Declared by `dart:indexed_db`. Use `int? oldVersion;` on `VersionChangeEvent`.
  int? oldVersion;

  /// Declared by `dart:indexed_db`. Use `OpenDBRequest target;` on `VersionChangeEvent`.
  OpenDBRequest target;

}
