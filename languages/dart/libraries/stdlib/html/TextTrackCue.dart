import 'dart:html';

/// Use `TextTrackCue` from `dart:html` as a class type.
class TextTrackCue extends EventTarget {

  /// Declared by `dart:html`. Use `num? endTime;` on `TextTrackCue`.
  num? endTime;

  /// Static factory designed to expose `enter` events to event handlers that are not necessarily instances of TextTrackCue.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<Event> enterEvent;

  /// Static factory designed to expose `exit` events to event handlers that are not necessarily instances of TextTrackCue.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<Event> exitEvent;

  /// Declared by `dart:html`. Use `String? id;` on `TextTrackCue`.
  String? id;

  /// Stream of `enter` events handled by this TextTrackCue.
  Stream<Event> onEnter;

  /// Stream of `exit` events handled by this TextTrackCue.
  Stream<Event> onExit;

  /// Declared by `dart:html`. Use `bool? pauseOnExit;` on `TextTrackCue`.
  bool? pauseOnExit;

  /// Declared by `dart:html`. Use `num? startTime;` on `TextTrackCue`.
  num? startTime;

  /// Declared by `dart:html`. Use `TextTrack? track;` on `TextTrackCue`.
  TextTrack? track;

}
