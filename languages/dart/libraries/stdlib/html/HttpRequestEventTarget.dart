import 'dart:html';

/// Use `HttpRequestEventTarget` from `dart:html` as a class type.
class HttpRequestEventTarget extends EventTarget {

  /// Static factory designed to expose `abort` events to event handlers that are not necessarily instances of HttpRequestEventTarget.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<ProgressEvent> abortEvent;

  /// Static factory designed to expose `error` events to event handlers that are not necessarily instances of HttpRequestEventTarget.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<ProgressEvent> errorEvent;

  /// Static factory designed to expose `loadend` events to event handlers that are not necessarily instances of HttpRequestEventTarget.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<ProgressEvent> loadEndEvent;

  /// Static factory designed to expose `load` events to event handlers that are not necessarily instances of HttpRequestEventTarget.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<ProgressEvent> loadEvent;

  /// Static factory designed to expose `loadstart` events to event handlers that are not necessarily instances of HttpRequestEventTarget.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<ProgressEvent> loadStartEvent;

  /// Stream of `abort` events handled by this HttpRequestEventTarget.
  Stream<ProgressEvent> onAbort;

  /// Stream of `error` events handled by this HttpRequestEventTarget.
  Stream<ProgressEvent> onError;

  /// Stream of `load` events handled by this HttpRequestEventTarget.
  Stream<ProgressEvent> onLoad;

  /// Stream of `loadend` events handled by this HttpRequestEventTarget.
  Stream<ProgressEvent> onLoadEnd;

  /// Stream of `loadstart` events handled by this HttpRequestEventTarget.
  Stream<ProgressEvent> onLoadStart;

  /// Stream of `progress` events handled by this HttpRequestEventTarget.
  Stream<ProgressEvent> onProgress;

  /// Stream of `timeout` events handled by this HttpRequestEventTarget.
  Stream<ProgressEvent> onTimeout;

  /// Static factory designed to expose `progress` events to event handlers that are not necessarily instances of HttpRequestEventTarget.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<ProgressEvent> progressEvent;

  /// Static factory designed to expose `timeout` events to event handlers that are not necessarily instances of HttpRequestEventTarget.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<ProgressEvent> timeoutEvent;

}
