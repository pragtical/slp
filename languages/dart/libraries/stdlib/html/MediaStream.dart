import 'dart:html';

/// Use `MediaStream` from `dart:html` as a class type.
class MediaStream extends EventTarget {

  /// Declared by `dart:html`. Use `MediaStream([ dynamic stream_OR_tracks ]);` on `MediaStream`.
  MediaStream([ dynamic stream_OR_tracks ]);

  /// Declared by `dart:html`. Use `bool? active;` on `MediaStream`.
  bool? active;

  /// Declared by `dart:html`. Use `void addTrack(MediaStreamTrack track);` on `MediaStream`.
  void addTrack(MediaStreamTrack track);

  /// Static factory designed to expose `addtrack` events to event handlers that are not necessarily instances of MediaStream.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<Event> addTrackEvent;

  /// Declared by `dart:html`. Use `MediaStream clone();` on `MediaStream`.
  MediaStream clone();

  /// Declared by `dart:html`. Use `List<MediaStreamTrack> getAudioTracks();` on `MediaStream`.
  List<MediaStreamTrack> getAudioTracks();

  /// Declared by `dart:html`. Use `MediaStreamTrack? getTrackById(String trackId);` on `MediaStream`.
  MediaStreamTrack? getTrackById(String trackId);

  /// Declared by `dart:html`. Use `List<MediaStreamTrack> getTracks();` on `MediaStream`.
  List<MediaStreamTrack> getTracks();

  /// Declared by `dart:html`. Use `List<MediaStreamTrack> getVideoTracks();` on `MediaStream`.
  List<MediaStreamTrack> getVideoTracks();

  /// Declared by `dart:html`. Use `String? id;` on `MediaStream`.
  String? id;

  /// Stream of `addtrack` events handled by this MediaStream.
  Stream<Event> onAddTrack;

  /// Stream of `removetrack` events handled by this MediaStream.
  Stream<Event> onRemoveTrack;

  /// Declared by `dart:html`. Use `void removeTrack(MediaStreamTrack track);` on `MediaStream`.
  void removeTrack(MediaStreamTrack track);

  /// Static factory designed to expose `removetrack` events to event handlers that are not necessarily instances of MediaStream.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<Event> removeTrackEvent;

  /// Checks if the MediaStream APIs are supported on the current platform.
  ///
  /// See also:
  bool supported;

}
