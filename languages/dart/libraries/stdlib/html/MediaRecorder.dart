import 'dart:html';

/// Use `MediaRecorder` from `dart:html` as a class type.
class MediaRecorder extends EventTarget {

  /// Declared by `dart:html`. Use `MediaRecorder(MediaStream stream, [ Map? options ]);` on `MediaRecorder`.
  MediaRecorder(MediaStream stream, [ Map? options ]);

  /// Declared by `dart:html`. Use `int? audioBitsPerSecond;` on `MediaRecorder`.
  int? audioBitsPerSecond;

  /// Declared by `dart:html`. Use `static const EventStreamProvider<Event> errorEvent;` on `MediaRecorder`.
  static const EventStreamProvider<Event> errorEvent;

  /// Declared by `dart:html`. Use `static bool isTypeSupported(String type);` on `MediaRecorder`.
  static bool isTypeSupported(String type);

  /// Declared by `dart:html`. Use `String? mimeType;` on `MediaRecorder`.
  String? mimeType;

  /// Declared by `dart:html`. Use `Stream<Event> onError;` on `MediaRecorder`.
  Stream<Event> onError;

  /// Declared by `dart:html`. Use `Stream<Event> onPause;` on `MediaRecorder`.
  Stream<Event> onPause;

  /// Declared by `dart:html`. Use `void pause();` on `MediaRecorder`.
  void pause();

  /// Declared by `dart:html`. Use `static const EventStreamProvider<Event> pauseEvent;` on `MediaRecorder`.
  static const EventStreamProvider<Event> pauseEvent;

  /// Declared by `dart:html`. Use `void requestData();` on `MediaRecorder`.
  void requestData();

  /// Declared by `dart:html`. Use `void resume();` on `MediaRecorder`.
  void resume();

  /// Declared by `dart:html`. Use `void start([ int? timeslice ]);` on `MediaRecorder`.
  void start([ int? timeslice ]);

  /// Declared by `dart:html`. Use `String? state;` on `MediaRecorder`.
  String? state;

  /// Declared by `dart:html`. Use `void stop();` on `MediaRecorder`.
  void stop();

  /// Declared by `dart:html`. Use `MediaStream? stream;` on `MediaRecorder`.
  MediaStream? stream;

  /// Declared by `dart:html`. Use `int? videoBitsPerSecond;` on `MediaRecorder`.
  int? videoBitsPerSecond;

}
