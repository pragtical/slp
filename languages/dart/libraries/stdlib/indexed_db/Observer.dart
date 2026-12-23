import 'dart:indexed_db';

/// Use `Observer` from `dart:indexed_db` as a class type.
class Observer {

  /// Declared by `dart:indexed_db`. Use `Observer(ObserverCallback callback);` on `Observer`.
  Observer(ObserverCallback callback);

  /// Declared by `dart:indexed_db`. Use `void observe(Database db, Transaction tx, Map options);` on `Observer`.
  void observe(Database db, Transaction tx, Map options);

  /// Declared by `dart:indexed_db`. Use `void unobserve(Database db);` on `Observer`.
  void unobserve(Database db);

}
