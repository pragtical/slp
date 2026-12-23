import 'dart:html';

/// ApplicationCache is accessed via Window.applicationCache.
class ApplicationCache extends EventTarget {

  /// Declared by `dart:html`. Use `static const int CHECKING;` on `ApplicationCache`.
  static const int CHECKING;

  /// Declared by `dart:html`. Use `static const int DOWNLOADING;` on `ApplicationCache`.
  static const int DOWNLOADING;

  /// Declared by `dart:html`. Use `static const int IDLE;` on `ApplicationCache`.
  static const int IDLE;

  /// Declared by `dart:html`. Use `static const int OBSOLETE;` on `ApplicationCache`.
  static const int OBSOLETE;

  /// Declared by `dart:html`. Use `static const int UNCACHED;` on `ApplicationCache`.
  static const int UNCACHED;

  /// Declared by `dart:html`. Use `static const int UPDATEREADY;` on `ApplicationCache`.
  static const int UPDATEREADY;

  /// Declared by `dart:html`. Use `void abort();` on `ApplicationCache`.
  void abort();

  /// Static factory designed to expose `cached` events to event handlers that are not necessarily instances of ApplicationCache.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<Event> cachedEvent;

  /// Static factory designed to expose `checking` events to event handlers that are not necessarily instances of ApplicationCache.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<Event> checkingEvent;

  /// Static factory designed to expose `downloading` events to event handlers that are not necessarily instances of ApplicationCache.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<Event> downloadingEvent;

  /// Static factory designed to expose `error` events to event handlers that are not necessarily instances of ApplicationCache.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<Event> errorEvent;

  /// Static factory designed to expose `noupdate` events to event handlers that are not necessarily instances of ApplicationCache.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<Event> noUpdateEvent;

  /// Static factory designed to expose `obsolete` events to event handlers that are not necessarily instances of ApplicationCache.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<Event> obsoleteEvent;

  /// Stream of `cached` events handled by this ApplicationCache.
  Stream<Event> onCached;

  /// Stream of `checking` events handled by this ApplicationCache.
  Stream<Event> onChecking;

  /// Stream of `downloading` events handled by this ApplicationCache.
  Stream<Event> onDownloading;

  /// Stream of `error` events handled by this ApplicationCache.
  Stream<Event> onError;

  /// Stream of `noupdate` events handled by this ApplicationCache.
  Stream<Event> onNoUpdate;

  /// Stream of `obsolete` events handled by this ApplicationCache.
  Stream<Event> onObsolete;

  /// Stream of `progress` events handled by this ApplicationCache.
  Stream<ProgressEvent> onProgress;

  /// Stream of `updateready` events handled by this ApplicationCache.
  Stream<Event> onUpdateReady;

  /// Static factory designed to expose `progress` events to event handlers that are not necessarily instances of ApplicationCache.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<ProgressEvent> progressEvent;

  /// Declared by `dart:html`. Use `int? status;` on `ApplicationCache`.
  int? status;

  /// Checks if this type is supported on the current platform.
  bool supported;

  /// Declared by `dart:html`. Use `void swapCache();` on `ApplicationCache`.
  void swapCache();

  /// Declared by `dart:html`. Use `void update();` on `ApplicationCache`.
  void update();

  /// Static factory designed to expose `updateready` events to event handlers that are not necessarily instances of ApplicationCache.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<Event> updateReadyEvent;

}
