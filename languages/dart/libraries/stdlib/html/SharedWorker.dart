import 'dart:html';

/// Use `SharedWorker` from `dart:html` as a class type.
class SharedWorker extends EventTarget implements AbstractWorker {

  /// Declared by `dart:html`. Use `SharedWorker(String scriptURL, [ String? name ]);` on `SharedWorker`.
  SharedWorker(String scriptURL, [ String? name ]);

  /// Declared by `dart:html`. Use `static const EventStreamProvider<Event> errorEvent;` on `SharedWorker`.
  static const EventStreamProvider<Event> errorEvent;

  /// Stream of `error` events handled by this AbstractWorker.
  Stream<Event> onError;

  /// Declared by `dart:html`. Use `MessagePort? port;` on `SharedWorker`.
  MessagePort? port;

}
