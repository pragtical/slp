import 'dart:html';

/// Use `MediaStreamTrackEvent` from `dart:html` as a class type.
class MediaStreamTrackEvent extends Event {

  /// Declared by `dart:html`. Use `MediaStreamTrackEvent(String type, Map eventInitDict);` on `MediaStreamTrackEvent`.
  MediaStreamTrackEvent(String type, Map eventInitDict);

  /// Checks if this type is supported on the current platform.
  bool supported;

  /// Declared by `dart:html`. Use `MediaStreamTrack? track;` on `MediaStreamTrackEvent`.
  MediaStreamTrack? track;

}
