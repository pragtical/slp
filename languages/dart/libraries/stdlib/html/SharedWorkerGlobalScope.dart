import 'dart:html';

/// Use `SharedWorkerGlobalScope` from `dart:html` as a class type.
class SharedWorkerGlobalScope extends WorkerGlobalScope {

  /// Declared by `dart:html`. Use `static const int PERSISTENT;` on `SharedWorkerGlobalScope`.
  static const int PERSISTENT;

  /// Declared by `dart:html`. Use `static const int TEMPORARY;` on `SharedWorkerGlobalScope`.
  static const int TEMPORARY;

  /// Declared by `dart:html`. Use `void close();` on `SharedWorkerGlobalScope`.
  void close();

  /// Static factory designed to expose `connect` events to event handlers that are not necessarily instances of SharedWorkerGlobalScope.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<Event> connectEvent;

  /// Declared by `dart:html`. Use `SharedWorkerGlobalScope instance;` on `SharedWorkerGlobalScope`.
  SharedWorkerGlobalScope instance;

  /// Declared by `dart:html`. Use `String? name;` on `SharedWorkerGlobalScope`.
  String? name;

  /// Stream of `connect` events handled by this SharedWorkerGlobalScope.
  Stream<Event> onConnect;

  /// Declared by `dart:html`. Use `_DOMFileSystemSync requestFileSystemSync(int type, int size);` on `SharedWorkerGlobalScope`.
  _DOMFileSystemSync requestFileSystemSync(int type, int size);

  /// Declared by `dart:html`. Use `_EntrySync resolveLocalFileSystemSyncUrl(String url);` on `SharedWorkerGlobalScope`.
  _EntrySync resolveLocalFileSystemSyncUrl(String url);

}
