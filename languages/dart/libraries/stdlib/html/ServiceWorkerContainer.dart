import 'dart:html';

/// Use `ServiceWorkerContainer` from `dart:html` as a class type.
class ServiceWorkerContainer extends EventTarget {

  /// Declared by `dart:html`. Use `ServiceWorker? controller;` on `ServiceWorkerContainer`.
  ServiceWorker? controller;

  /// Declared by `dart:html`. Use `Future<ServiceWorkerRegistration> getRegistration([ String? documentURL ]);` on `ServiceWorkerContainer`.
  Future<ServiceWorkerRegistration> getRegistration([ String? documentURL ]);

  /// Declared by `dart:html`. Use `Future<List> getRegistrations();` on `ServiceWorkerContainer`.
  Future<List> getRegistrations();

  /// Declared by `dart:html`. Use `static const EventStreamProvider<MessageEvent> messageEvent;` on `ServiceWorkerContainer`.
  static const EventStreamProvider<MessageEvent> messageEvent;

  /// Declared by `dart:html`. Use `Stream<MessageEvent> onMessage;` on `ServiceWorkerContainer`.
  Stream<MessageEvent> onMessage;

  /// Declared by `dart:html`. Use `Future<ServiceWorkerRegistration> ready;` on `ServiceWorkerContainer`.
  Future<ServiceWorkerRegistration> ready;

  /// Declared by `dart:html`. Use `Future<ServiceWorkerRegistration> register(String url, [ Map? options ]);` on `ServiceWorkerContainer`.
  Future<ServiceWorkerRegistration> register(String url, [ Map? options ]);

}
