import 'dart:html';

/// Use `SourceBuffer` from `dart:html` as a class type.
class SourceBuffer extends EventTarget {

  /// Declared by `dart:html`. Use `void abort();` on `SourceBuffer`.
  void abort();

  /// Declared by `dart:html`. Use `static const EventStreamProvider<Event> abortEvent;` on `SourceBuffer`.
  static const EventStreamProvider<Event> abortEvent;

  /// Declared by `dart:html`. Use `void appendBuffer(ByteBuffer data);` on `SourceBuffer`.
  void appendBuffer(ByteBuffer data);

  /// Declared by `dart:html`. Use `void appendTypedData(TypedData data);` on `SourceBuffer`.
  void appendTypedData(TypedData data);

  /// Declared by `dart:html`. Use `num? appendWindowEnd;` on `SourceBuffer`.
  num? appendWindowEnd;

  /// Declared by `dart:html`. Use `num? appendWindowStart;` on `SourceBuffer`.
  num? appendWindowStart;

  /// Declared by `dart:html`. Use `AudioTrackList? audioTracks;` on `SourceBuffer`.
  AudioTrackList? audioTracks;

  /// Declared by `dart:html`. Use `TimeRanges? buffered;` on `SourceBuffer`.
  TimeRanges? buffered;

  /// Declared by `dart:html`. Use `static const EventStreamProvider<Event> errorEvent;` on `SourceBuffer`.
  static const EventStreamProvider<Event> errorEvent;

  /// Declared by `dart:html`. Use `String? mode;` on `SourceBuffer`.
  String? mode;

  /// Declared by `dart:html`. Use `Stream<Event> onAbort;` on `SourceBuffer`.
  Stream<Event> onAbort;

  /// Declared by `dart:html`. Use `Stream<Event> onError;` on `SourceBuffer`.
  Stream<Event> onError;

  /// Declared by `dart:html`. Use `void remove(num start, num end);` on `SourceBuffer`.
  void remove(num start, num end);

  /// Declared by `dart:html`. Use `num? timestampOffset;` on `SourceBuffer`.
  num? timestampOffset;

  /// Declared by `dart:html`. Use `TrackDefaultList? trackDefaults;` on `SourceBuffer`.
  TrackDefaultList? trackDefaults;

  /// Declared by `dart:html`. Use `bool? updating;` on `SourceBuffer`.
  bool? updating;

  /// Declared by `dart:html`. Use `VideoTrackList? videoTracks;` on `SourceBuffer`.
  VideoTrackList? videoTracks;

}
