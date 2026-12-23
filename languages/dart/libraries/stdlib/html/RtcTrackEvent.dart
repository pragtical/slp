import 'dart:html';

/// Use `RtcTrackEvent` from `dart:html` as a class type.
class RtcTrackEvent extends Event {

  /// Declared by `dart:html`. Use `RtcTrackEvent(String type, Map eventInitDict);` on `RtcTrackEvent`.
  RtcTrackEvent(String type, Map eventInitDict);

  /// Declared by `dart:html`. Use `RtcRtpReceiver? receiver;` on `RtcTrackEvent`.
  RtcRtpReceiver? receiver;

  /// Declared by `dart:html`. Use `List<MediaStream>? streams;` on `RtcTrackEvent`.
  List<MediaStream>? streams;

  /// Declared by `dart:html`. Use `MediaStreamTrack? track;` on `RtcTrackEvent`.
  MediaStreamTrack? track;

}
