import 'dart:html';

/// Use `DedicatedWorkerGlobalScope` from `dart:html` as a class type.
class DedicatedWorkerGlobalScope extends WorkerGlobalScope {

  /// Declared by `dart:html`. Use `static const int PERSISTENT;` on `DedicatedWorkerGlobalScope`.
  static const int PERSISTENT;

  /// Declared by `dart:html`. Use `static const int TEMPORARY;` on `DedicatedWorkerGlobalScope`.
  static const int TEMPORARY;

  /// Declared by `dart:html`. Use `void close();` on `DedicatedWorkerGlobalScope`.
  void close();

  /// Declared by `dart:html`. Use `DedicatedWorkerGlobalScope instance;` on `DedicatedWorkerGlobalScope`.
  DedicatedWorkerGlobalScope instance;

  /// Static factory designed to expose `message` events to event handlers that are not necessarily instances of DedicatedWorkerGlobalScope.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<MessageEvent> messageEvent;

  /// Stream of `message` events handled by this DedicatedWorkerGlobalScope.
  Stream<MessageEvent> onMessage;

  /// Declared by `dart:html`. Use `void postMessage(dynamic message, [ List<Object>? transfer ]);` on `DedicatedWorkerGlobalScope`.
  void postMessage(dynamic message, [ List<Object>? transfer ]);

  /// Declared by `dart:html`. Use `_DOMFileSystemSync requestFileSystemSync(int type, int size);` on `DedicatedWorkerGlobalScope`.
  _DOMFileSystemSync requestFileSystemSync(int type, int size);

  /// Declared by `dart:html`. Use `_EntrySync resolveLocalFileSystemSyncUrl(String url);` on `DedicatedWorkerGlobalScope`.
  _EntrySync resolveLocalFileSystemSyncUrl(String url);

}
