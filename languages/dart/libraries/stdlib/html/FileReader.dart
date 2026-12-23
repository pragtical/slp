import 'dart:html';

/// Use `FileReader` from `dart:html` as a class type.
class FileReader extends EventTarget {

  /// Declared by `dart:html`. Use `static const int DONE;` on `FileReader`.
  static const int DONE;

  /// Declared by `dart:html`. Use `static const int EMPTY;` on `FileReader`.
  static const int EMPTY;

  /// Declared by `dart:html`. Use `FileReader();` on `FileReader`.
  FileReader();

  /// Declared by `dart:html`. Use `static const int LOADING;` on `FileReader`.
  static const int LOADING;

  /// Declared by `dart:html`. Use `void abort();` on `FileReader`.
  void abort();

  /// Static factory designed to expose `abort` events to event handlers that are not necessarily instances of FileReader.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<ProgressEvent> abortEvent;

  /// Declared by `dart:html`. Use `DomException? error;` on `FileReader`.
  DomException? error;

  /// Static factory designed to expose `error` events to event handlers that are not necessarily instances of FileReader.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<ProgressEvent> errorEvent;

  /// Static factory designed to expose `loadend` events to event handlers that are not necessarily instances of FileReader.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<ProgressEvent> loadEndEvent;

  /// Static factory designed to expose `load` events to event handlers that are not necessarily instances of FileReader.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<ProgressEvent> loadEvent;

  /// Static factory designed to expose `loadstart` events to event handlers that are not necessarily instances of FileReader.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<ProgressEvent> loadStartEvent;

  /// Stream of `abort` events handled by this FileReader.
  Stream<ProgressEvent> onAbort;

  /// Stream of `error` events handled by this FileReader.
  Stream<ProgressEvent> onError;

  /// Stream of `load` events handled by this FileReader.
  Stream<ProgressEvent> onLoad;

  /// Stream of `loadend` events handled by this FileReader.
  Stream<ProgressEvent> onLoadEnd;

  /// Stream of `loadstart` events handled by this FileReader.
  Stream<ProgressEvent> onLoadStart;

  /// Stream of `progress` events handled by this FileReader.
  Stream<ProgressEvent> onProgress;

  /// Static factory designed to expose `progress` events to event handlers that are not necessarily instances of FileReader.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<ProgressEvent> progressEvent;

  /// Declared by `dart:html`. Use `void readAsArrayBuffer(Blob blob);` on `FileReader`.
  void readAsArrayBuffer(Blob blob);

  /// Declared by `dart:html`. Use `void readAsDataUrl(Blob blob);` on `FileReader`.
  void readAsDataUrl(Blob blob);

  /// Declared by `dart:html`. Use `void readAsText(Blob blob, [ String? label ]);` on `FileReader`.
  void readAsText(Blob blob, [ String? label ]);

  /// Declared by `dart:html`. Use `int readyState;` on `FileReader`.
  int readyState;

  /// Declared by `dart:html`. Use `Object? result;` on `FileReader`.
  Object? result;

}
