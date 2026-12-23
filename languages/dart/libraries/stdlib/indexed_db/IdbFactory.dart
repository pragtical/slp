import 'dart:indexed_db';

/// Use `IdbFactory` from `dart:indexed_db` as a class type.
class IdbFactory {

  /// Declared by `dart:indexed_db`. Use `int cmp(Object first, Object second);` on `IdbFactory`.
  int cmp(Object first, Object second);

  /// Declared by `dart:indexed_db`. Use `Future<IdbFactory> deleteDatabase(String name, { void onBlocked( Event e )?, });` on `IdbFactory`.
  Future<IdbFactory> deleteDatabase(String name, { void onBlocked( Event e )?, });

  /// Declared by `dart:indexed_db`. Use `Future<Database> open(String name, { int? version, void onUpgradeNeeded( VersionChangeEvent event )?, void onBlocked( Event e )?, });` on `IdbFactory`.
  Future<Database> open(String name, { int? version, void onUpgradeNeeded( VersionChangeEvent event )?, void onBlocked( Event e )?, });

  /// Checks to see if Indexed DB is supported on the current platform.
  bool supported;

  /// Deprecated. Always returns `false`.
  bool supportsDatabaseNames;

}
