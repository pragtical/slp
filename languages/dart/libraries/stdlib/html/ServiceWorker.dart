import 'dart:html';

/// Use `ServiceWorker` from `dart:html` as a class type.
class ServiceWorker extends EventTarget implements AbstractWorker {

  /// Declared by `dart:html`. Use `static const EventStreamProvider<Event> errorEvent;` on `ServiceWorker`.
  static const EventStreamProvider<Event> errorEvent;

  /// Stream of `error` events handled by this AbstractWorker.
  Stream<Event> onError;

  /// Declared by `dart:html`. Use `void postMessage(dynamic message, [ List<Object>? transfer ]);` on `ServiceWorker`.
  void postMessage(dynamic message, [ List<Object>? transfer ]);

  /// Declared by `dart:html`. Use `String? scriptUrl;` on `ServiceWorker`.
  String? scriptUrl;

  /// Declared by `dart:html`. Use `String? state;` on `ServiceWorker`.
  String? state;

}
