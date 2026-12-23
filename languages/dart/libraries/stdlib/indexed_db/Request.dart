import 'dart:indexed_db';

/// Use `Request` from `dart:indexed_db` as a class type.
class Request extends EventTarget {

  /// Declared by `dart:indexed_db`. Use `DomException? error;` on `Request`.
  DomException? error;

  /// Static factory designed to expose `error` events to event handlers that are not necessarily instances of Request.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<Event> errorEvent;

  /// Stream of `error` events handled by this Request.
  Stream<Event> onError;

  /// Stream of `success` events handled by this Request.
  Stream<Event> onSuccess;

  /// Declared by `dart:indexed_db`. Use `String? readyState;` on `Request`.
  String? readyState;

  /// Declared by `dart:indexed_db`. Use `dynamic result;` on `Request`.
  dynamic result;

  /// Declared by `dart:indexed_db`. Use `Object? source;` on `Request`.
  Object? source;

  /// Static factory designed to expose `success` events to event handlers that are not necessarily instances of Request.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<Event> successEvent;

  /// Declared by `dart:indexed_db`. Use `Transaction? transaction;` on `Request`.
  Transaction? transaction;

}
