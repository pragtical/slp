import 'dart:web_audio';

/// Use `AudioTrackList` from `dart:web_audio` as a class type.
class AudioTrackList extends EventTarget {

  /// Declared by `dart:web_audio`. Use `static const EventStreamProvider<Event> changeEvent;` on `AudioTrackList`.
  static const EventStreamProvider<Event> changeEvent;

  /// Declared by `dart:web_audio`. Use `AudioTrack? getTrackById(String id);` on `AudioTrackList`.
  AudioTrack? getTrackById(String id);

  /// Declared by `dart:web_audio`. Use `int? length;` on `AudioTrackList`.
  int? length;

  /// Declared by `dart:web_audio`. Use `Stream<Event> onChange;` on `AudioTrackList`.
  Stream<Event> onChange;

}
