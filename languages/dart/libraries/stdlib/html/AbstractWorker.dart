import 'dart:html';

/// Use `AbstractWorker` from `dart:html` as a class type.
class AbstractWorker implements EventTarget {

  /// Static factory designed to expose `error` events to event handlers that are not necessarily instances of AbstractWorker.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<Event> errorEvent;

  /// Stream of `error` events handled by this AbstractWorker.
  Stream<Event> onError;

}
