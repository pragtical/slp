import 'dart:html';

/// Use `MediaSource` from `dart:html` as a class type.
class MediaSource extends EventTarget {

  /// Declared by `dart:html`. Use `MediaSource();` on `MediaSource`.
  MediaSource();

  /// Declared by `dart:html`. Use `SourceBufferList? activeSourceBuffers;` on `MediaSource`.
  SourceBufferList? activeSourceBuffers;

  /// Declared by `dart:html`. Use `SourceBuffer addSourceBuffer(String type);` on `MediaSource`.
  SourceBuffer addSourceBuffer(String type);

  /// Declared by `dart:html`. Use `void clearLiveSeekableRange();` on `MediaSource`.
  void clearLiveSeekableRange();

  /// Declared by `dart:html`. Use `num? duration;` on `MediaSource`.
  num? duration;

  /// Declared by `dart:html`. Use `void endOfStream([ String? error ]);` on `MediaSource`.
  void endOfStream([ String? error ]);

  /// Declared by `dart:html`. Use `static bool isTypeSupported(String type);` on `MediaSource`.
  static bool isTypeSupported(String type);

  /// Declared by `dart:html`. Use `String? readyState;` on `MediaSource`.
  String? readyState;

  /// Declared by `dart:html`. Use `void removeSourceBuffer(SourceBuffer buffer);` on `MediaSource`.
  void removeSourceBuffer(SourceBuffer buffer);

  /// Declared by `dart:html`. Use `void setLiveSeekableRange(num start, num end);` on `MediaSource`.
  void setLiveSeekableRange(num start, num end);

  /// Declared by `dart:html`. Use `SourceBufferList? sourceBuffers;` on `MediaSource`.
  SourceBufferList? sourceBuffers;

  /// Checks if this type is supported on the current platform.
  bool supported;

}
