import 'dart:html';

/// Use `TextTrack` from `dart:html` as a class type.
class TextTrack extends EventTarget {

  /// Declared by `dart:html`. Use `TextTrackCueList? activeCues;` on `TextTrack`.
  TextTrackCueList? activeCues;

  /// Declared by `dart:html`. Use `void addCue(TextTrackCue cue);` on `TextTrack`.
  void addCue(TextTrackCue cue);

  /// Static factory designed to expose `cuechange` events to event handlers that are not necessarily instances of TextTrack.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<Event> cueChangeEvent;

  /// Declared by `dart:html`. Use `TextTrackCueList? cues;` on `TextTrack`.
  TextTrackCueList? cues;

  /// Declared by `dart:html`. Use `String id;` on `TextTrack`.
  String id;

  /// Declared by `dart:html`. Use `String kind;` on `TextTrack`.
  String kind;

  /// Declared by `dart:html`. Use `String label;` on `TextTrack`.
  String label;

  /// Declared by `dart:html`. Use `String language;` on `TextTrack`.
  String language;

  /// Declared by `dart:html`. Use `String? mode;` on `TextTrack`.
  String? mode;

  /// Stream of `cuechange` events handled by this TextTrack.
  Stream<Event> onCueChange;

  /// Declared by `dart:html`. Use `void removeCue(TextTrackCue cue);` on `TextTrack`.
  void removeCue(TextTrackCue cue);

}
