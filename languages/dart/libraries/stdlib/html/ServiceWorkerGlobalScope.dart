import 'dart:html';

/// Use `ServiceWorkerGlobalScope` from `dart:html` as a class type.
class ServiceWorkerGlobalScope extends WorkerGlobalScope {

  /// Declared by `dart:html`. Use `static const EventStreamProvider<Event> activateEvent;` on `ServiceWorkerGlobalScope`.
  static const EventStreamProvider<Event> activateEvent;

  /// Declared by `dart:html`. Use `Clients? clients;` on `ServiceWorkerGlobalScope`.
  Clients? clients;

  /// Declared by `dart:html`. Use `static const EventStreamProvider<Event> fetchEvent;` on `ServiceWorkerGlobalScope`.
  static const EventStreamProvider<Event> fetchEvent;

  /// Declared by `dart:html`. Use `static const EventStreamProvider<ForeignFetchEvent> foreignfetchEvent;` on `ServiceWorkerGlobalScope`.
  static const EventStreamProvider<ForeignFetchEvent> foreignfetchEvent;

  /// Declared by `dart:html`. Use `static const EventStreamProvider<Event> installEvent;` on `ServiceWorkerGlobalScope`.
  static const EventStreamProvider<Event> installEvent;

  /// Declared by `dart:html`. Use `ServiceWorkerGlobalScope instance;` on `ServiceWorkerGlobalScope`.
  ServiceWorkerGlobalScope instance;

  /// Declared by `dart:html`. Use `static const EventStreamProvider<MessageEvent> messageEvent;` on `ServiceWorkerGlobalScope`.
  static const EventStreamProvider<MessageEvent> messageEvent;

  /// Declared by `dart:html`. Use `Stream<Event> onActivate;` on `ServiceWorkerGlobalScope`.
  Stream<Event> onActivate;

  /// Declared by `dart:html`. Use `Stream<Event> onFetch;` on `ServiceWorkerGlobalScope`.
  Stream<Event> onFetch;

  /// Declared by `dart:html`. Use `Stream<ForeignFetchEvent> onForeignfetch;` on `ServiceWorkerGlobalScope`.
  Stream<ForeignFetchEvent> onForeignfetch;

  /// Declared by `dart:html`. Use `Stream<Event> onInstall;` on `ServiceWorkerGlobalScope`.
  Stream<Event> onInstall;

  /// Declared by `dart:html`. Use `Stream<MessageEvent> onMessage;` on `ServiceWorkerGlobalScope`.
  Stream<MessageEvent> onMessage;

  /// Declared by `dart:html`. Use `ServiceWorkerRegistration? registration;` on `ServiceWorkerGlobalScope`.
  ServiceWorkerRegistration? registration;

  /// Declared by `dart:html`. Use `Future skipWaiting();` on `ServiceWorkerGlobalScope`.
  Future skipWaiting();

}
