import 'dart:html';

/// Use `WorkerGlobalScope` from `dart:html` as a class type.
class WorkerGlobalScope extends EventTarget implements WindowBase64 {

  /// Declared by `dart:html`. Use `String? addressSpace;` on `WorkerGlobalScope`.
  String? addressSpace;

  /// Declared by `dart:html`. Use `String atob(String atob);` on `WorkerGlobalScope`.
  String atob(String atob);

  /// Declared by `dart:html`. Use `String btoa(String btoa);` on `WorkerGlobalScope`.
  String btoa(String btoa);

  /// Declared by `dart:html`. Use `CacheStorage? caches;` on `WorkerGlobalScope`.
  CacheStorage? caches;

  /// Declared by `dart:html`. Use `Crypto? crypto;` on `WorkerGlobalScope`.
  Crypto? crypto;

  /// Static factory designed to expose `error` events to event handlers that are not necessarily instances of WorkerGlobalScope.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<Event> errorEvent;

  /// Declared by `dart:html`. Use `Future fetch(dynamic input, [ Map? init ]);` on `WorkerGlobalScope`.
  Future fetch(dynamic input, [ Map? init ]);

  /// Declared by `dart:html`. Use `void importScripts(String urls);` on `WorkerGlobalScope`.
  void importScripts(String urls);

  /// Declared by `dart:html`. Use `IdbFactory? indexedDB;` on `WorkerGlobalScope`.
  IdbFactory? indexedDB;

  /// Declared by `dart:html`. Use `WorkerGlobalScope instance;` on `WorkerGlobalScope`.
  WorkerGlobalScope instance;

  /// Declared by `dart:html`. Use `bool? isSecureContext;` on `WorkerGlobalScope`.
  bool? isSecureContext;

  /// Declared by `dart:html`. Use `_WorkerLocation location;` on `WorkerGlobalScope`.
  _WorkerLocation location;

  /// Declared by `dart:html`. Use `_WorkerNavigator navigator;` on `WorkerGlobalScope`.
  _WorkerNavigator navigator;

  /// Stream of `error` events handled by this WorkerGlobalScope.
  Stream<Event> onError;

  /// Declared by `dart:html`. Use `String? origin;` on `WorkerGlobalScope`.
  String? origin;

  /// Declared by `dart:html`. Use `WorkerPerformance? performance;` on `WorkerGlobalScope`.
  WorkerPerformance? performance;

  /// Declared by `dart:html`. Use `WorkerGlobalScope self;` on `WorkerGlobalScope`.
  WorkerGlobalScope self;

}
