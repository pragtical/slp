import 'dart:indexed_db';

/// An indexed database object for storing client-side data in web apps.
class Database extends EventTarget {

  /// Static factory designed to expose `abort` events to event handlers that are not necessarily instances of Database.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<Event> abortEvent;

  /// Declared by `dart:indexed_db`. Use `void close();` on `Database`.
  void close();

  /// Static factory designed to expose `close` events to event handlers that are not necessarily instances of Database.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<Event> closeEvent;

  /// Declared by `dart:indexed_db`. Use `ObjectStore createObjectStore(String name, { dynamic keyPath, bool? autoIncrement, });` on `Database`.
  ObjectStore createObjectStore(String name, { dynamic keyPath, bool? autoIncrement, });

  /// Declared by `dart:indexed_db`. Use `void deleteObjectStore(String name);` on `Database`.
  void deleteObjectStore(String name);

  /// Static factory designed to expose `error` events to event handlers that are not necessarily instances of Database.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<Event> errorEvent;

  /// Declared by `dart:indexed_db`. Use `String? name;` on `Database`.
  String? name;

  /// Declared by `dart:indexed_db`. Use `List<String>? objectStoreNames;` on `Database`.
  List<String>? objectStoreNames;

  /// Stream of `abort` events handled by this Database.
  Stream<Event> onAbort;

  /// Stream of `close` events handled by this Database.
  Stream<Event> onClose;

  /// Stream of `error` events handled by this Database.
  Stream<Event> onError;

  /// Stream of `versionchange` events handled by this Database.
  Stream<VersionChangeEvent> onVersionChange;

  /// Declared by `dart:indexed_db`. Use `Transaction transaction(dynamic storeName_OR_storeNames, String mode);` on `Database`.
  Transaction transaction(dynamic storeName_OR_storeNames, String mode);

  /// Declared by `dart:indexed_db`. Use `Transaction transactionList(List<String> storeNames, String mode);` on `Database`.
  Transaction transactionList(List<String> storeNames, String mode);

  /// Declared by `dart:indexed_db`. Use `Transaction transactionStore(String storeName, String mode);` on `Database`.
  Transaction transactionStore(String storeName, String mode);

  /// Declared by `dart:indexed_db`. Use `Transaction transactionStores(DomStringList storeNames, String mode);` on `Database`.
  Transaction transactionStores(DomStringList storeNames, String mode);

  /// Declared by `dart:indexed_db`. Use `int? version;` on `Database`.
  int? version;

  /// Static factory designed to expose `versionchange` events to event handlers that are not necessarily instances of Database.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<VersionChangeEvent> versionChangeEvent;

}
