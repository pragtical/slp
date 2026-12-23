import 'dart:html';

/// Use `MediaStreamTrack` from `dart:html` as a class type.
class MediaStreamTrack extends EventTarget {

  /// Declared by `dart:html`. Use `Future applyConstraints([ Map? constraints ]);` on `MediaStreamTrack`.
  Future applyConstraints([ Map? constraints ]);

  /// Declared by `dart:html`. Use `MediaStreamTrack clone();` on `MediaStreamTrack`.
  MediaStreamTrack clone();

  /// Declared by `dart:html`. Use `String? contentHint;` on `MediaStreamTrack`.
  String? contentHint;

  /// Declared by `dart:html`. Use `bool? enabled;` on `MediaStreamTrack`.
  bool? enabled;

  /// Static factory designed to expose `ended` events to event handlers that are not necessarily instances of MediaStreamTrack.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<Event> endedEvent;

  /// Declared by `dart:html`. Use `Map getCapabilities();` on `MediaStreamTrack`.
  Map getCapabilities();

  /// Declared by `dart:html`. Use `Map getConstraints();` on `MediaStreamTrack`.
  Map getConstraints();

  /// Declared by `dart:html`. Use `Map getSettings();` on `MediaStreamTrack`.
  Map getSettings();

  /// Declared by `dart:html`. Use `String? id;` on `MediaStreamTrack`.
  String? id;

  /// Declared by `dart:html`. Use `String? kind;` on `MediaStreamTrack`.
  String? kind;

  /// Declared by `dart:html`. Use `String? label;` on `MediaStreamTrack`.
  String? label;

  /// Static factory designed to expose `mute` events to event handlers that are not necessarily instances of MediaStreamTrack.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<Event> muteEvent;

  /// Declared by `dart:html`. Use `bool? muted;` on `MediaStreamTrack`.
  bool? muted;

  /// Stream of `ended` events handled by this MediaStreamTrack.
  Stream<Event> onEnded;

  /// Stream of `mute` events handled by this MediaStreamTrack.
  Stream<Event> onMute;

  /// Stream of `unmute` events handled by this MediaStreamTrack.
  Stream<Event> onUnmute;

  /// Declared by `dart:html`. Use `String? readyState;` on `MediaStreamTrack`.
  String? readyState;

  /// Declared by `dart:html`. Use `void stop();` on `MediaStreamTrack`.
  void stop();

  /// Static factory designed to expose `unmute` events to event handlers that are not necessarily instances of MediaStreamTrack.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<Event> unmuteEvent;

}
