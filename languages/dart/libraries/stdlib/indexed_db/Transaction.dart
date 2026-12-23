import 'dart:indexed_db';

/// Use `Transaction` from `dart:indexed_db` as a class type.
class Transaction extends EventTarget {

  /// Declared by `dart:indexed_db`. Use `void abort();` on `Transaction`.
  void abort();

  /// Static factory designed to expose `abort` events to event handlers that are not necessarily instances of Transaction.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<Event> abortEvent;

  /// Static factory designed to expose `complete` events to event handlers that are not necessarily instances of Transaction.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<Event> completeEvent;

  /// Provides a Future which will be completed once the transaction has completed.
  ///
  /// The future will error if an error occurs on the transaction or if the transaction is aborted.
  Future<Database> completed;

  /// Declared by `dart:indexed_db`. Use `Database? db;` on `Transaction`.
  Database? db;

  /// Declared by `dart:indexed_db`. Use `DomException? error;` on `Transaction`.
  DomException? error;

  /// Static factory designed to expose `error` events to event handlers that are not necessarily instances of Transaction.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<Event> errorEvent;

  /// Declared by `dart:indexed_db`. Use `String? mode;` on `Transaction`.
  String? mode;

  /// Declared by `dart:indexed_db`. Use `ObjectStore objectStore(String name);` on `Transaction`.
  ObjectStore objectStore(String name);

  /// Declared by `dart:indexed_db`. Use `List<String>? objectStoreNames;` on `Transaction`.
  List<String>? objectStoreNames;

  /// Stream of `abort` events handled by this Transaction.
  Stream<Event> onAbort;

  /// Stream of `complete` events handled by this Transaction.
  Stream<Event> onComplete;

  /// Stream of `error` events handled by this Transaction.
  Stream<Event> onError;

}
