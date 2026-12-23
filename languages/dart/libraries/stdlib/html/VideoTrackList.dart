import 'dart:html';

/// Use `VideoTrackList` from `dart:html` as a class type.
class VideoTrackList extends EventTarget {

  /// Declared by `dart:html`. Use `static const EventStreamProvider<Event> changeEvent;` on `VideoTrackList`.
  static const EventStreamProvider<Event> changeEvent;

  /// Declared by `dart:html`. Use `VideoTrack? getTrackById(String id);` on `VideoTrackList`.
  VideoTrack? getTrackById(String id);

  /// Declared by `dart:html`. Use `int? length;` on `VideoTrackList`.
  int? length;

  /// Declared by `dart:html`. Use `Stream<Event> onChange;` on `VideoTrackList`.
  Stream<Event> onChange;

  /// Declared by `dart:html`. Use `int? selectedIndex;` on `VideoTrackList`.
  int? selectedIndex;

}
