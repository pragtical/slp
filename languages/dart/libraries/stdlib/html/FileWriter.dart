import 'dart:html';

/// Use `FileWriter` from `dart:html` as a class type.
class FileWriter extends EventTarget {

  /// Declared by `dart:html`. Use `static const int DONE;` on `FileWriter`.
  static const int DONE;

  /// Declared by `dart:html`. Use `static const int INIT;` on `FileWriter`.
  static const int INIT;

  /// Declared by `dart:html`. Use `static const int WRITING;` on `FileWriter`.
  static const int WRITING;

  /// Declared by `dart:html`. Use `void abort();` on `FileWriter`.
  void abort();

  /// Static factory designed to expose `abort` events to event handlers that are not necessarily instances of FileWriter.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<ProgressEvent> abortEvent;

  /// Declared by `dart:html`. Use `DomException? error;` on `FileWriter`.
  DomException? error;

  /// Static factory designed to expose `error` events to event handlers that are not necessarily instances of FileWriter.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<Event> errorEvent;

  /// Declared by `dart:html`. Use `int? length;` on `FileWriter`.
  int? length;

  /// Stream of `abort` events handled by this FileWriter.
  Stream<ProgressEvent> onAbort;

  /// Stream of `error` events handled by this FileWriter.
  Stream<Event> onError;

  /// Stream of `progress` events handled by this FileWriter.
  Stream<ProgressEvent> onProgress;

  /// Stream of `write` events handled by this FileWriter.
  Stream<ProgressEvent> onWrite;

  /// Stream of `writeend` events handled by this FileWriter.
  Stream<ProgressEvent> onWriteEnd;

  /// Stream of `writestart` events handled by this FileWriter.
  Stream<ProgressEvent> onWriteStart;

  /// Declared by `dart:html`. Use `int? position;` on `FileWriter`.
  int? position;

  /// Static factory designed to expose `progress` events to event handlers that are not necessarily instances of FileWriter.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<ProgressEvent> progressEvent;

  /// Declared by `dart:html`. Use `int? readyState;` on `FileWriter`.
  int? readyState;

  /// Declared by `dart:html`. Use `void seek(int position);` on `FileWriter`.
  void seek(int position);

  /// Declared by `dart:html`. Use `void truncate(int size);` on `FileWriter`.
  void truncate(int size);

  /// Declared by `dart:html`. Use `void write(Blob data);` on `FileWriter`.
  void write(Blob data);

  /// Static factory designed to expose `writeend` events to event handlers that are not necessarily instances of FileWriter.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<ProgressEvent> writeEndEvent;

  /// Static factory designed to expose `write` events to event handlers that are not necessarily instances of FileWriter.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<ProgressEvent> writeEvent;

  /// Static factory designed to expose `writestart` events to event handlers that are not necessarily instances of FileWriter.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<ProgressEvent> writeStartEvent;

}
