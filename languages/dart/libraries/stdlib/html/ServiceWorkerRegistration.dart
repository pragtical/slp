import 'dart:html';

/// Use `ServiceWorkerRegistration` from `dart:html` as a class type.
class ServiceWorkerRegistration extends EventTarget {

  /// Declared by `dart:html`. Use `ServiceWorker? active;` on `ServiceWorkerRegistration`.
  ServiceWorker? active;

  /// Declared by `dart:html`. Use `BackgroundFetchManager? backgroundFetch;` on `ServiceWorkerRegistration`.
  BackgroundFetchManager? backgroundFetch;

  /// Declared by `dart:html`. Use `Future<List> getNotifications([ Map? filter ]);` on `ServiceWorkerRegistration`.
  Future<List> getNotifications([ Map? filter ]);

  /// Declared by `dart:html`. Use `ServiceWorker? installing;` on `ServiceWorkerRegistration`.
  ServiceWorker? installing;

  /// Declared by `dart:html`. Use `NavigationPreloadManager? navigationPreload;` on `ServiceWorkerRegistration`.
  NavigationPreloadManager? navigationPreload;

  /// Declared by `dart:html`. Use `PaymentManager? paymentManager;` on `ServiceWorkerRegistration`.
  PaymentManager? paymentManager;

  /// Declared by `dart:html`. Use `PushManager? pushManager;` on `ServiceWorkerRegistration`.
  PushManager? pushManager;

  /// Declared by `dart:html`. Use `String? scope;` on `ServiceWorkerRegistration`.
  String? scope;

  /// Declared by `dart:html`. Use `Future showNotification(String title, [ Map? options ]);` on `ServiceWorkerRegistration`.
  Future showNotification(String title, [ Map? options ]);

  /// Declared by `dart:html`. Use `SyncManager? sync;` on `ServiceWorkerRegistration`.
  SyncManager? sync;

  /// Declared by `dart:html`. Use `Future<bool> unregister();` on `ServiceWorkerRegistration`.
  Future<bool> unregister();

  /// Declared by `dart:html`. Use `Future update();` on `ServiceWorkerRegistration`.
  Future update();

  /// Declared by `dart:html`. Use `ServiceWorker? waiting;` on `ServiceWorkerRegistration`.
  ServiceWorker? waiting;

}
